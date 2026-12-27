package com.sonymobile.album.cinema.service;

import android.app.PendingIntent;
import android.app.Service;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.media.MediaCodec;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.media.MediaMetadataRetriever;
import android.media.MediaMuxer;
import android.net.Uri;
import android.os.Bundle;
import android.os.IBinder;
import android.os.OperationCanceledException;
import android.os.ParcelFileDescriptor;
import android.os.RemoteException;
import android.os.StatFs;
import android.os.SystemClock;
import android.provider.MediaStore;
import androidx.core.content.MimeTypeFilter;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.common.app.ServiceCommandManager;
import com.sonymobile.album.cinema.common.idd.IddManager;
import com.sonymobile.album.cinema.debug.LogTag;
import com.sonymobile.album.cinema.idd.event.IddCombineActionEvent;
import com.sonymobile.album.cinema.util.NotificationUtils;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.common.util.idd.value.IddCombineEventType;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.providers.media.ExtensionApi;
import com.sonymobile.providers.media.ExtensionColumns;
import com.sonymobile.providers.media.SpecialType;
import java.io.FileDescriptor;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class VideoCombineService extends Service {
    private static final String ACTION_COMBINE_FILES = "com.sonymobile.album.cinema.intent.action.COMBINE_FILES";
    private static final int BUFFER_SIZE = 4194304;
    public static final int ERROR = -1;
    public static final int ERROR_STORAGE_FULL = -2;
    private static final String EXTRA_CONTENT_INTENT = "com.sonymobile.album.cinema.intent.extra.CONTENT_INTENT";
    private static final String EXTRA_INPUT_FILES_URI = "com.sonymobile.album.cinema.intent.extra.INPUT_FILES";
    private static final String EXTRA_INPUT_FORMAT = "com.sonymobile.album.cinema.intent.extra.FORMAT";
    public static final String EXTRA_STORAGE_TYPE = "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE";
    private static final String EXTRA_TASK_TAG = "com.sonymobile.album.cinema.intent.extra.TASK_TAG";
    public static final int MAX_PERCENT = 100;
    private static final int MIN_REQUIRED_USABLE_SPACE = 5242880;
    private static final int NOTIFICATION_REPOST_SIZE = 104857600;
    private static final String THREAD_GET_STAT_FS = "GetStatFs";
    public static final int TIMEOUT_GET_STATFS = 3500;
    private ExecutorService mExecutor;
    private int mProgress;
    private ServiceCommandManager mServiceCommandManager;
    private String mTag;
    private int mTotal;
    private long mTotalFileSize;
    private long mTotalWrittenSize;
    private final List<VideoCombineChangeListener> mListener = new CopyOnWriteArrayList();
    private final Set<String> mTaskTags = Collections.newSetFromMap(new ConcurrentHashMap());
    private final AtomicBoolean mCancelled = new AtomicBoolean();
    private final IVideoCombineService.Stub mBinder = new IVideoCombineService.Stub() { // from class: com.sonymobile.album.cinema.service.VideoCombineService.1
        @Override // com.sonymobile.album.cinema.service.IVideoCombineService
        public void addListener(VideoCombineChangeListener videoCombineChangeListener) {
            if (!VideoCombineService.this.mListener.contains(videoCombineChangeListener)) {
                VideoCombineService.this.mListener.add(videoCombineChangeListener);
            }
            VideoCombineService videoCombineService = VideoCombineService.this;
            videoCombineService.notifyProgress(videoCombineService.mTag, VideoCombineService.this.mProgress, VideoCombineService.this.mTotal);
        }

        @Override // com.sonymobile.album.cinema.service.IVideoCombineService
        public void removeListener(VideoCombineChangeListener videoCombineChangeListener) {
            VideoCombineService.this.mListener.remove(videoCombineChangeListener);
        }

        @Override // com.sonymobile.album.cinema.service.IVideoCombineService
        public void cancel() {
            VideoCombineService.this.mCancelled.set(true);
        }

        @Override // com.sonymobile.album.cinema.service.IVideoCombineService
        public boolean isCombining() {
            return !VideoCombineService.this.mTaskTags.isEmpty();
        }
    };

    public static void start(Context context, String str, Bundle bundle, Uri uri, ArrayList<Uri> arrayList, PendingIntent pendingIntent, StorageType storageType) {
        Intent intent = new Intent(context, (Class<?>) VideoCombineService.class);
        intent.setAction(ACTION_COMBINE_FILES);
        intent.setData(uri);
        intent.putExtra(EXTRA_TASK_TAG, str);
        intent.putExtra("com.sonymobile.album.cinema.intent.extra.FORMAT", bundle);
        intent.putParcelableArrayListExtra(EXTRA_INPUT_FILES_URI, arrayList);
        intent.putExtra(EXTRA_CONTENT_INTENT, pendingIntent);
        intent.putExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", storageType);
        context.startService(intent);
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        IddManager.init(getApplicationContext(), LogTag.IDD, false);
        this.mServiceCommandManager = new ServiceCommandManager(this);
        this.mExecutor = Executors.newSingleThreadExecutor();
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return this.mBinder;
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        String action = intent != null ? intent.getAction() : null;
        if (action == null) {
            action = "";
        }
        action.hashCode();
        if (action.equals(ACTION_COMBINE_FILES)) {
            final ServiceCommandManager.Command commandNewCommand = this.mServiceCommandManager.newCommand(intent, i, i2);
            final String stringExtra = intent.getStringExtra(EXTRA_TASK_TAG);
            final Bundle bundleExtra = intent.getBundleExtra("com.sonymobile.album.cinema.intent.extra.FORMAT");
            final Uri data = intent.getData();
            final ArrayList parcelableArrayListExtra = intent.getParcelableArrayListExtra(EXTRA_INPUT_FILES_URI, Uri.class);
            final PendingIntent pendingIntent = (PendingIntent) intent.getParcelableExtra(EXTRA_CONTENT_INTENT, PendingIntent.class);
            final StorageType storageType = (StorageType) intent.getSerializableExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", StorageType.class);
            this.mTaskTags.add(stringExtra);
            this.mExecutor.submit(new Runnable() { // from class: com.sonymobile.album.cinema.service.VideoCombineService.2
                @Override // java.lang.Runnable
                public void run() {
                    VideoCombineService.this.startForeground(pendingIntent);
                    VideoCombineService.this.mCancelled.set(false);
                    VideoCombineService.this.doCombineVideos(stringExtra, bundleExtra, data, parcelableArrayListExtra, pendingIntent, storageType);
                    VideoCombineService.this.mCancelled.set(false);
                    VideoCombineService.this.stopForeground(1);
                    VideoCombineService.this.mTaskTags.remove(stringExtra);
                    commandNewCommand.done();
                }
            });
        } else {
            this.mServiceCommandManager.newCommand(intent, i, i2).done();
        }
        return super.onStartCommand(intent, i, i2);
    }

    @Override // android.app.Service
    public void onDestroy() {
        this.mServiceCommandManager.destroy();
        this.mExecutor.shutdownNow();
        this.mListener.clear();
        stopForeground(1);
        super.onDestroy();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startForeground(PendingIntent pendingIntent) {
        startForeground(13, NotificationUtils.create(getApplicationContext(), NotificationUtils.CHANNEL_ID_CINEMA_CLIP_COMBINE, C0877R.drawable.cine_arch_notification_icn, getString(C0877R.string.cine_arch_notification_create_txt), getString(C0877R.string.cinema_arch_rec_notification_text_creating_in_progress_txt), pendingIntent), 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doCombineVideos(String str, Bundle bundle, Uri uri, ArrayList<Uri> arrayList, PendingIntent pendingIntent, StorageType storageType) {
        if (arrayList == null || arrayList.size() <= 0) {
            notifyError(str, -1);
            new IddCombineActionEvent(IddCombineEventType.START, 0).send();
            new IddCombineActionEvent(IddCombineEventType.ERROR, 0).send();
            return;
        }
        new IddCombineActionEvent(IddCombineEventType.START, arrayList.size()).send();
        this.mTotalFileSize = 0L;
        this.mTotalWrittenSize = 0L;
        notifyProgress(str, 0, 100);
        Iterator<Uri> it = arrayList.iterator();
        while (it.hasNext()) {
            this.mTotalFileSize += MediaUtils.getSizeMediaItem(getApplication(), it.next());
        }
        long j = this.mTotalFileSize + 5242880;
        StatFs statFs = getStatFs(StorageUtil.getPathFromType(this, storageType));
        if (statFs == null || statFs.getAvailableBytes() < j) {
            notifyError(str, -2);
            new IddCombineActionEvent(IddCombineEventType.ERROR, arrayList.size()).send();
            return;
        }
        try {
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            Uri uriCombineVideos = combineVideos(str, bundle, uri, arrayList, pendingIntent);
            notifyProgress(str, 100, 100);
            updateSpecialType(uriCombineVideos);
            sleepUntilMinTime(jElapsedRealtime);
            notifyCompleted(str, uriCombineVideos);
            new IddCombineActionEvent(IddCombineEventType.FINISH, arrayList.size()).send();
        } catch (OperationCanceledException unused) {
            notifyCompleted(str, null);
            new IddCombineActionEvent(IddCombineEventType.CANCEL, arrayList.size()).send();
        } catch (Exception unused2) {
            if (statFs.getAvailableBytes() < j) {
                notifyError(str, -2);
            } else {
                notifyError(str, -1);
            }
            new IddCombineActionEvent(IddCombineEventType.ERROR, arrayList.size()).send();
        }
    }

    private Uri combineVideos(String str, Bundle bundle, Uri uri, ArrayList<Uri> arrayList, PendingIntent pendingIntent) throws Exception {
        try {
            combineVideosImpl(str, bundle, uri, arrayList, pendingIntent);
            return uri;
        } catch (Exception e) {
            MediaUtils.deleteVideoFile(this, uri);
            throw e;
        }
    }

    /* JADX WARN: Bottom block not found for handler: all -> 0x00d7 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void combineVideosImpl(String str, Bundle bundle, Uri uri, ArrayList<Uri> arrayList, PendingIntent pendingIntent) throws Throwable {
        Throwable th;
        int i = 0;
        MediaMuxer mediaMuxer = null;
        ParcelFileDescriptor parcelFileDescriptorOpenFileDescriptor = getContentResolver().openFileDescriptor(uri, "rw");
        try {
            if (parcelFileDescriptorOpenFileDescriptor == null) {
                throw new IOException("Failed open output file descriptor.");
            }
            FileDescriptor fileDescriptor = parcelFileDescriptorOpenFileDescriptor.getFileDescriptor();
            if (fileDescriptor == null) {
                throw new IOException("Invalid output file.");
            }
            MediaMuxer mediaMuxer2 = new MediaMuxer(fileDescriptor, 0);
            try {
                HashMap map = new HashMap();
                MediaCodec.BufferInfo bufferInfo = new MediaCodec.BufferInfo();
                ByteBuffer byteBufferAllocate = ByteBuffer.allocate(4194304);
                long jOutputVideoFile = 0;
                int i2 = 0;
                while (i < arrayList.size()) {
                    try {
                        throwIfCancelled();
                        ParcelFileDescriptor parcelFileDescriptorOpenFileDescriptor2 = getContentResolver().openFileDescriptor(arrayList.get(i), "r");
                        if (parcelFileDescriptorOpenFileDescriptor2 != null) {
                            FileDescriptor fileDescriptor2 = parcelFileDescriptorOpenFileDescriptor2.getFileDescriptor();
                            if (fileDescriptor2 == null || (bundle != null && !verifyMetadata(fileDescriptor2, bundle))) {
                                parcelFileDescriptorOpenFileDescriptor2.close();
                            } else {
                                if (i2 == 0) {
                                    map.putAll(initMuxer(mediaMuxer2, fileDescriptor2));
                                    mediaMuxer2.start();
                                    i2 = 1;
                                }
                                int i3 = i2;
                                try {
                                    jOutputVideoFile = outputVideoFile(str, mediaMuxer2, map, bufferInfo, byteBufferAllocate, fileDescriptor2, jOutputVideoFile, pendingIntent);
                                    parcelFileDescriptorOpenFileDescriptor2.close();
                                    i2 = i3;
                                } catch (Throwable th2) {
                                    th = th2;
                                    mediaMuxer = mediaMuxer2;
                                    i = i3;
                                }
                            }
                        }
                        i++;
                    } catch (Throwable th3) {
                        th = th3;
                        i = i2;
                        mediaMuxer = mediaMuxer2;
                    }
                }
                if (i2 == 0) {
                    throw new IOException("Invalid input file.");
                }
                if (parcelFileDescriptorOpenFileDescriptor != null) {
                    try {
                        parcelFileDescriptorOpenFileDescriptor.close();
                    } catch (Throwable th4) {
                        th = th4;
                        i = i2;
                        mediaMuxer = mediaMuxer2;
                        if (mediaMuxer != null) {
                            if (i != 0) {
                                try {
                                    mediaMuxer.stop();
                                } catch (Exception unused) {
                                }
                            }
                            try {
                                mediaMuxer.release();
                            } catch (Exception unused2) {
                            }
                        }
                        throw th;
                    }
                }
                if (i2 != 0) {
                    try {
                        mediaMuxer2.stop();
                    } catch (Exception unused3) {
                    }
                }
                try {
                    mediaMuxer2.release();
                    return;
                } catch (Exception unused4) {
                    return;
                }
            } catch (Throwable th5) {
                th = th5;
            }
            if (parcelFileDescriptorOpenFileDescriptor == null) {
                throw th;
            }
            try {
                parcelFileDescriptorOpenFileDescriptor.close();
                throw th;
            } catch (Throwable th6) {
                th.addSuppressed(th6);
                throw th;
            }
        } catch (Throwable th7) {
            th = th7;
        }
    }

    private void updateSpecialType(Uri uri) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(ExtensionColumns.SPECIAL_TYPE, Integer.valueOf(SpecialType.CINEMA_PRO.getSpecialTypeId()));
        new ExtensionApi(getApplicationContext()).update(Uri.withAppendedPath(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, uri.getLastPathSegment()), contentValues, null, null);
    }

    public static boolean verifyMetadata(FileDescriptor fileDescriptor, Bundle bundle) {
        MediaMetadataRetriever mediaMetadataRetriever = new MediaMetadataRetriever();
        try {
            try {
                mediaMetadataRetriever.setDataSource(fileDescriptor);
                String strExtractMetadata = mediaMetadataRetriever.extractMetadata(12);
                String string = Objects.toString(bundle.get(VideoCombineFormat.KEY_MIME), null);
                if (string != null && !Objects.equals(strExtractMetadata, string)) {
                    try {
                        mediaMetadataRetriever.release();
                    } catch (IOException unused) {
                    }
                    return false;
                }
                String strExtractMetadata2 = mediaMetadataRetriever.extractMetadata(18);
                String string2 = Objects.toString(bundle.get("width"), null);
                if (string2 != null && !Objects.equals(strExtractMetadata2, string2)) {
                    try {
                        mediaMetadataRetriever.release();
                    } catch (IOException unused2) {
                    }
                    return false;
                }
                String strExtractMetadata3 = mediaMetadataRetriever.extractMetadata(19);
                String string3 = Objects.toString(bundle.get("height"), null);
                if (string3 != null && !Objects.equals(strExtractMetadata3, string3)) {
                    try {
                        mediaMetadataRetriever.release();
                    } catch (IOException unused3) {
                    }
                    return false;
                }
                try {
                    mediaMetadataRetriever.release();
                    return true;
                } catch (IOException unused4) {
                    return true;
                }
            } catch (IOException unused5) {
            }
        } catch (IllegalArgumentException unused6) {
            mediaMetadataRetriever.release();
            return false;
        } catch (Throwable th) {
            try {
                mediaMetadataRetriever.release();
            } catch (IOException unused7) {
            }
            throw th;
        }
        return false;
    }

    private Map<String, Integer> initMuxer(MediaMuxer mediaMuxer, FileDescriptor fileDescriptor) throws IOException {
        HashMap map = new HashMap();
        MediaExtractor mediaExtractor = new MediaExtractor();
        try {
            mediaExtractor.setDataSource(fileDescriptor);
            int trackCount = mediaExtractor.getTrackCount();
            for (int i = 0; i < trackCount; i++) {
                MediaFormat trackFormat = mediaExtractor.getTrackFormat(i);
                mediaMuxer.addTrack(trackFormat);
                map.put(trackFormat.getString(VideoCombineFormat.KEY_MIME), Integer.valueOf(i));
                if (MimeTypeFilter.matches(trackFormat.getString(VideoCombineFormat.KEY_MIME), Constants.MIME_TYPE_VIDEOS) && trackFormat.containsKey("rotation-degrees")) {
                    mediaMuxer.setOrientationHint(trackFormat.getInteger("rotation-degrees"));
                }
            }
            mediaExtractor.release();
            return map;
        } catch (Throwable th) {
            mediaExtractor.release();
            throw th;
        }
    }

    private long outputVideoFile(String str, MediaMuxer mediaMuxer, Map<String, Integer> map, MediaCodec.BufferInfo bufferInfo, ByteBuffer byteBuffer, FileDescriptor fileDescriptor, long j, PendingIntent pendingIntent) throws OperationCanceledException, IOException {
        long j2;
        MediaExtractor mediaExtractor = new MediaExtractor();
        try {
            HashMap map2 = new HashMap();
            mediaExtractor.setDataSource(fileDescriptor);
            int trackCount = mediaExtractor.getTrackCount();
            long jMin = Long.MAX_VALUE;
            long jMax = 0;
            for (int i = 0; i < trackCount; i++) {
                MediaFormat trackFormat = mediaExtractor.getTrackFormat(i);
                String string = trackFormat.getString(VideoCombineFormat.KEY_MIME);
                if (map.containsKey(string)) {
                    mediaExtractor.selectTrack(i);
                    map2.put(Integer.valueOf(i), string);
                    jMin = Math.min(trackFormat.getLong("durationUs"), jMin);
                    jMax = Math.max(trackFormat.getLong("durationUs"), jMax);
                }
            }
            if (map2.isEmpty()) {
                return j;
            }
            long j3 = 0;
            int i2 = 0;
            while (true) {
                throwIfCancelled();
                bufferInfo.size = mediaExtractor.readSampleData(byteBuffer, 0);
                if (bufferInfo.size <= 0) {
                    j2 = j + jMax + 1;
                    break;
                }
                if (j3 == 0 || j3 > 104857600) {
                    NotificationUtils.notify(this, NotificationUtils.CHANNEL_ID_CINEMA_CLIP_COMBINE, 13, C0877R.drawable.cine_arch_notification_icn, getString(C0877R.string.cine_arch_notification_create_txt), getString(C0877R.string.cinema_arch_rec_notification_text_creating_in_progress_txt), pendingIntent);
                    j3 = 0;
                }
                j3 += (long) bufferInfo.size;
                this.mTotalWrittenSize += (long) bufferInfo.size;
                long sampleTime = mediaExtractor.getSampleTime();
                if (jMin < sampleTime) {
                    j2 = j + sampleTime;
                    break;
                }
                Integer num = map.get(map2.get(Integer.valueOf(mediaExtractor.getSampleTrackIndex())));
                if (num != null) {
                    bufferInfo.presentationTimeUs = j + sampleTime;
                    bufferInfo.flags = mediaExtractor.getSampleFlags();
                    byteBuffer.flip();
                    mediaMuxer.writeSampleData(num.intValue(), byteBuffer, bufferInfo);
                }
                int iFloor = (int) Math.floor((this.mTotalWrittenSize / this.mTotalFileSize) * 100.0d);
                if (i2 != iFloor) {
                    notifyProgress(str, iFloor, 100);
                    i2 = iFloor;
                }
                mediaExtractor.advance();
                jMin = jMin;
                jMax = jMax;
            }
            return j2;
        } finally {
            mediaExtractor.release();
        }
    }

    private void notifyCompleted(String str, Uri uri) {
        Iterator<VideoCombineChangeListener> it = this.mListener.iterator();
        while (it.hasNext()) {
            try {
                it.next().onCompleted(str, uri);
            } catch (RemoteException unused) {
            }
        }
    }

    private void notifyError(String str, int i) {
        postErrorNotification(i);
        Iterator<VideoCombineChangeListener> it = this.mListener.iterator();
        while (it.hasNext()) {
            try {
                it.next().onError(str, i);
            } catch (RemoteException unused) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyProgress(String str, int i, int i2) {
        this.mTag = str;
        this.mProgress = i;
        this.mTotal = i2;
        Iterator<VideoCombineChangeListener> it = this.mListener.iterator();
        while (it.hasNext()) {
            try {
                it.next().onProgress(str, i, i2);
            } catch (RemoteException unused) {
            }
        }
    }

    private void postErrorNotification(int i) {
        String string;
        if (i == -2) {
            string = getString(C0877R.string.cine_arch_notification_memory_full_txt);
        } else {
            string = getString(C0877R.string.cine_arch_notification_creation_error_txt);
        }
        NotificationUtils.notify(this, NotificationUtils.CHANNEL_ID_CINEMA_CLIP_COMBINE, 1, C0877R.drawable.cine_arch_notification_icn, string, null, null);
    }

    private void throwIfCancelled() {
        if (this.mCancelled.get()) {
            throw new OperationCanceledException();
        }
    }

    private void sleepUntilMinTime(long j) {
        long jElapsedRealtime = SystemClock.elapsedRealtime() - j;
        if (jElapsedRealtime < 1000) {
            try {
                Thread.sleep(1000 - jElapsedRealtime);
            } catch (InterruptedException unused) {
            }
        }
    }

    private StatFs getStatFs(String str) {
        ExecutorService executorServiceBuildExecutor = ThreadUtil.buildExecutor(getApplicationContext(), THREAD_GET_STAT_FS);
        Future futureSubmit = executorServiceBuildExecutor.submit(new StorageUtil.GetStatFsTask(str));
        try {
            try {
                try {
                    StatFs statFs = (StatFs) futureSubmit.get(3500L, TimeUnit.MILLISECONDS);
                    futureSubmit.cancel(true);
                    executorServiceBuildExecutor.shutdown();
                    return statFs;
                } catch (ExecutionException | TimeoutException e) {
                    CamLog.m78e("GetStatFsTask failed.", e);
                    futureSubmit.cancel(true);
                    executorServiceBuildExecutor.shutdown();
                    return null;
                }
            } catch (InterruptedException e2) {
                CamLog.m78e("GetStatFsTask has been interrupted.", e2);
                futureSubmit.cancel(true);
                executorServiceBuildExecutor.shutdown();
                return null;
            }
        } catch (Throwable th) {
            futureSubmit.cancel(true);
            executorServiceBuildExecutor.shutdown();
            throw th;
        }
    }
}

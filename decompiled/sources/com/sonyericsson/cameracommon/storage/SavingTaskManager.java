package com.sonyericsson.cameracommon.storage;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.graphics.Bitmap;
import android.icu.text.SimpleDateFormat;
import android.net.Uri;
import android.os.Debug;
import android.os.Environment;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.ParcelFileDescriptor;
import android.provider.MediaStore;
import android.system.Os;
import android.system.OsConstants;
import androidx.exifinterface.media.ExifInterface;
import com.sonyericsson.cameracommon.mediasaving.MediaSavingConstants;
import com.sonyericsson.cameracommon.mediasaving.MediaSavingResult;
import com.sonyericsson.cameracommon.mediasaving.StoreDataResult;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.providers.media.ExtensionApi;
import com.sonymobile.providers.media.ExtensionColumns;
import com.sonymobile.providers.media.SpecialType;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.Calendar;
import java.util.Collection;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.Locale;
import java.util.Map;
import java.util.Queue;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Semaphore;

/* JADX INFO: loaded from: classes.dex */
public class SavingTaskManager {
    private static final String CAN_PUSH_STORE_TASK_HPROF_FILE_NAME = "can_push_store_task.hprof";
    private static final String SUFFIX_TEMP_FILE = ".rewrite-exif";
    public static final String TAG = "SavingTaskManager";
    private static final String THREAD_NAME = "SavingTask";
    private static final ExecutorService mExecutor = ThreadUtil.buildExecutor(CinemaProApplication.getContext(), THREAD_NAME);
    Context mContext;
    private Handler mHandler;
    private final Map<StorageType, Queue<PhotoSavingTask>> mSavingTaskQueueMap;
    private Map<StorageType, Semaphore> mStorageAccessSemaphoreMap;
    private CameraStorageManager mStorageManager;
    private Handler mStoreDataHandler;
    private Thread mStoreVideoThread = null;
    private SavingTaskInquiry mInquiry = new SavingTaskInquiry() { // from class: com.sonyericsson.cameracommon.storage.SavingTaskManager.1
        @Override // com.sonyericsson.cameracommon.storage.SavingTaskInquiry
        public long getReservedSize(StorageType storageType) {
            long expectedFileSize = 0;
            if (SavingTaskManager.this.mSavingTaskQueueMap.containsKey(storageType)) {
                Iterator it = new LinkedList((Collection) SavingTaskManager.this.mSavingTaskQueueMap.get(storageType)).iterator();
                while (it.hasNext()) {
                    expectedFileSize += (long) ((PhotoSavingTask) it.next()).getExpectedFileSize();
                }
            }
            return expectedFileSize;
        }
    };

    public enum GeoMode {
        GEO_ON,
        GEO_OFF,
        GEO_RESHOW
    }

    public enum SavedFileType {
        PHOTO,
        PHOTO_DURING_REC,
        VIDEO,
        TIME_SHIFT
    }

    public class PhotoSavingTask implements Runnable {
        private volatile boolean mIsCanceled = false;
        private volatile boolean mIsRunning = false;
        private final PhotoSavingRequest mRequest;

        public PhotoSavingTask(PhotoSavingRequest photoSavingRequest) {
            this.mRequest = photoSavingRequest;
        }

        private Uri writeToStorage(PhotoSavingRequest photoSavingRequest) {
            try {
                return SavingTaskManager.this.new ImageToFile(photoSavingRequest).storeData(null);
            } catch (IllegalStateException e) {
                CamLog.m79e("Failed to store image. : " + e);
                return null;
            }
        }

        @Override // java.lang.Runnable
        public final void run() {
            if (this.mIsCanceled) {
                return;
            }
            this.mIsRunning = true;
            final StorageType storageType = this.mRequest.getStorageType();
            Semaphore semaphore = (Semaphore) SavingTaskManager.this.mStorageAccessSemaphoreMap.get(storageType);
            try {
                semaphore.acquire();
                if (CamLog.DEBUG) {
                    CamLog.m77d("PhotoSavingTask[" + storageType + "]: E");
                }
                if (this.mRequest.getRelativeFilePath() != null && this.mRequest.getStorageType() != null) {
                    store();
                    SavingTaskManager.this.popPhotoSavingTask(this);
                    SavingTaskManager.this.mStorageManager.updateStorageState(storageType, CameraStorageManager.UpdateRequestReason.PHOTO_STORING_COMPLETED);
                    SavingTaskManager.this.mStorageManager.checkAndNotifyStateChanged(storageType);
                } else {
                    if (CamLog.VERBOSE) {
                        CamLog.m77d("assignOutput() is null");
                    }
                    SavingTaskManager.this.popPhotoSavingTask(this);
                    SavingTaskManager.this.mStorageManager.updateStorageState(storageType, CameraStorageManager.UpdateRequestReason.PHOTO_STORING_COMPLETED);
                    SavingTaskManager.this.runOnUiThread(new Runnable() { // from class: com.sonyericsson.cameracommon.storage.SavingTaskManager.PhotoSavingTask.1
                        @Override // java.lang.Runnable
                        public void run() {
                            SavingTaskManager.this.mStorageManager.checkRemain(true, storageType);
                        }
                    });
                    SavingTaskManager.this.notifyStoreComplete(MediaSavingResult.FAIL, Uri.EMPTY, this.mRequest);
                }
                semaphore.release();
                if (CamLog.DEBUG) {
                    CamLog.m77d("PhotoSavingTask[" + storageType + "]: X");
                }
            } catch (InterruptedException unused) {
                CamLog.m79e("Failed to acquire of storage access permit.");
            }
        }

        public void cancel() {
            this.mIsCanceled = true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public int getExpectedFileSize() {
            if (this.mIsRunning) {
                return 0;
            }
            return this.mRequest.getCalculatedFileSize();
        }

        private void store() {
            if (CamLog.VERBOSE) {
                CamLog.m77d("storeContent E: relative path = " + this.mRequest.getRelativeFilePath() + ", storage = " + this.mRequest.getStorageType());
            }
            CamLog.m77d("[datetaken:" + this.mRequest.getDateTaken() + "]start saving");
            Uri uriWriteToStorage = writeToStorage(this.mRequest);
            if (uriWriteToStorage == null) {
                SavingTaskManager.this.notifyStoreComplete(MediaSavingResult.FAIL, Uri.EMPTY, this.mRequest);
                return;
            }
            CamLog.m77d("[datetaken:" + this.mRequest.getDateTaken() + "]store is success");
            SavingTaskManager.this.notifyStoreComplete(MediaSavingResult.SUCCESS, uriWriteToStorage, this.mRequest);
            CamLog.m77d("store() X");
        }
    }

    private class ImageToFile {
        private Bitmap mBitmap;
        private final PhotoSavingRequest mRequest;

        public ImageToFile(PhotoSavingRequest photoSavingRequest) {
            this.mBitmap = photoSavingRequest.getImageData();
            this.mRequest = photoSavingRequest;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r16v0, types: [com.sonyericsson.cameracommon.storage.SavingTaskManager$ImageToFile] */
        /* JADX WARN: Type inference failed for: r4v2 */
        /* JADX WARN: Type inference failed for: r7v12 */
        /* JADX WARN: Type inference failed for: r7v3, types: [android.content.ContentResolver] */
        /* JADX WARN: Type inference failed for: r7v4 */
        /* JADX WARN: Type inference failed for: r7v8, types: [java.io.OutputStream] */
        public Uri storeData(Exception exc) throws Throwable {
            Uri uriInsertPhotoMedia;
            ParcelFileDescriptor.AutoCloseOutputStream autoCloseOutputStream;
            if (this.mBitmap == null) {
                return null;
            }
            ?? contentResolver = SavingTaskManager.this.mContext.getContentResolver();
            try {
                try {
                    if (CamLog.VERBOSE) {
                        CamLog.m77d("Store create file:" + this.mRequest.getRelativeFilePath());
                    }
                    if (exc != null) {
                        throw exc;
                    }
                    uriInsertPhotoMedia = insertPhotoMedia(contentResolver);
                    try {
                        ParcelFileDescriptor parcelFileDescriptorOpenFileDescriptor = contentResolver.openFileDescriptor(uriInsertPhotoMedia, "rw", null);
                        autoCloseOutputStream = new ParcelFileDescriptor.AutoCloseOutputStream(parcelFileDescriptorOpenFileDescriptor);
                        try {
                            this.mBitmap.compress(Bitmap.CompressFormat.JPEG, 100, autoCloseOutputStream);
                            autoCloseOutputStream.flush();
                            if (Os.lseek(parcelFileDescriptorOpenFileDescriptor.getFileDescriptor(), 0L, OsConstants.SEEK_SET) >= 0) {
                                ExifInterface exifInterface = new ExifInterface(parcelFileDescriptorOpenFileDescriptor.getFileDescriptor());
                                SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy:MM:dd HH:mm:ss");
                                Date time = Calendar.getInstance().getTime();
                                exifInterface.setAttribute(ExifInterface.TAG_DATETIME_ORIGINAL, simpleDateFormat.format(time));
                                exifInterface.setAttribute(ExifInterface.TAG_OFFSET_TIME_ORIGINAL, new SimpleDateFormat("ZZZZZ", Locale.US).format(time));
                                exifInterface.saveAttributes();
                            } else {
                                CamLog.m79e("Output file uri is null");
                            }
                            try {
                                try {
                                    autoCloseOutputStream.getFD().sync();
                                } catch (IOException unused) {
                                    CamLog.m81i("IOException by sync is caught.");
                                }
                                autoCloseOutputStream.close();
                            } catch (IOException unused2) {
                                CamLog.m81i("IOException occurred when closing.");
                            }
                            MediaUtils.releasePending(SavingTaskManager.this.mContext, uriInsertPhotoMedia);
                            this.mBitmap = null;
                            return uriInsertPhotoMedia;
                        } catch (FileNotFoundException e) {
                            e = e;
                            CamLog.m79e("Store fail file not found:" + e.getMessage());
                            requestCheckStorage(this.mRequest.getStorageType());
                            try {
                                if (autoCloseOutputStream != null) {
                                    try {
                                        autoCloseOutputStream.getFD().sync();
                                    } catch (IOException unused3) {
                                        CamLog.m81i("IOException by sync is caught.");
                                    }
                                    autoCloseOutputStream.close();
                                }
                            } catch (IOException unused4) {
                                CamLog.m81i("IOException occurred when closing.");
                            }
                            MediaUtils.releasePending(SavingTaskManager.this.mContext, uriInsertPhotoMedia);
                            this.mBitmap = null;
                            return null;
                        } catch (IOException unused5) {
                            CamLog.m79e("Store fail I/O Exception:" + this.mRequest.getStorageType() + " : " + this.mRequest.getRelativeFilePath());
                            requestCheckStorage(this.mRequest.getStorageType());
                            if (autoCloseOutputStream != null) {
                                try {
                                    try {
                                        autoCloseOutputStream.getFD().sync();
                                    } catch (IOException unused6) {
                                        CamLog.m81i("IOException by sync is caught.");
                                    }
                                    autoCloseOutputStream.close();
                                } catch (IOException unused7) {
                                    CamLog.m81i("IOException occurred when closing.");
                                    MediaUtils.releasePending(SavingTaskManager.this.mContext, uriInsertPhotoMedia);
                                    this.mBitmap = null;
                                    return null;
                                }
                            }
                            MediaUtils.releasePending(SavingTaskManager.this.mContext, uriInsertPhotoMedia);
                            this.mBitmap = null;
                            return null;
                        } catch (Exception e2) {
                            e = e2;
                            CamLog.m79e("Occurred other exception:" + e.toString());
                            requestCheckStorage(this.mRequest.getStorageType());
                            if (autoCloseOutputStream != null) {
                                try {
                                    try {
                                        autoCloseOutputStream.getFD().sync();
                                    } catch (IOException unused8) {
                                        CamLog.m81i("IOException by sync is caught.");
                                    }
                                    autoCloseOutputStream.close();
                                } catch (IOException unused9) {
                                    CamLog.m81i("IOException occurred when closing.");
                                    MediaUtils.releasePending(SavingTaskManager.this.mContext, uriInsertPhotoMedia);
                                    this.mBitmap = null;
                                    return null;
                                }
                            }
                            MediaUtils.releasePending(SavingTaskManager.this.mContext, uriInsertPhotoMedia);
                            this.mBitmap = null;
                            return null;
                        }
                    } catch (FileNotFoundException e3) {
                        e = e3;
                        autoCloseOutputStream = null;
                    } catch (IOException unused10) {
                        autoCloseOutputStream = null;
                    } catch (Exception e4) {
                        e = e4;
                        autoCloseOutputStream = null;
                    } catch (Throwable th) {
                        th = th;
                        contentResolver = 0;
                        try {
                            if (contentResolver != 0) {
                                try {
                                    ((FileOutputStream) contentResolver).getFD().sync();
                                } catch (IOException unused11) {
                                    CamLog.m81i("IOException by sync is caught.");
                                }
                                contentResolver.close();
                            }
                        } catch (IOException unused12) {
                            CamLog.m81i("IOException occurred when closing.");
                        }
                        MediaUtils.releasePending(SavingTaskManager.this.mContext, uriInsertPhotoMedia);
                        this.mBitmap = null;
                        throw th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                }
            } catch (FileNotFoundException e5) {
                e = e5;
                autoCloseOutputStream = null;
                uriInsertPhotoMedia = null;
            } catch (IOException unused13) {
                autoCloseOutputStream = null;
                uriInsertPhotoMedia = null;
            } catch (Exception e6) {
                e = e6;
                autoCloseOutputStream = null;
                uriInsertPhotoMedia = null;
            } catch (Throwable th3) {
                th = th3;
                contentResolver = 0;
                uriInsertPhotoMedia = null;
            }
        }

        private Uri insertPhotoMedia(ContentResolver contentResolver) {
            String volume = StorageUtil.getVolume(this.mRequest.getStorageType(), SavingTaskManager.this.mContext);
            if (volume == null) {
                return null;
            }
            ContentValues contentValues = new ContentValues();
            String relativeFilePath = this.mRequest.getRelativeFilePath();
            String strSubstring = relativeFilePath.substring(relativeFilePath.indexOf(Environment.DIRECTORY_DCIM), relativeFilePath.lastIndexOf(File.separator) + 1);
            contentValues.put(ExtensionColumns.DISPLAY_NAME, relativeFilePath.substring(relativeFilePath.lastIndexOf(File.separator) + 1));
            contentValues.put(ExtensionColumns.MIME_TYPE, this.mRequest.common.mimeType);
            contentValues.put(ExtensionColumns.RELATIVE_PATH, strSubstring);
            contentValues.put("is_pending", (Integer) 1);
            return contentResolver.insert(MediaStore.Images.Media.getContentUri(volume), contentValues);
        }

        private void requestCheckStorage(final StorageType storageType) {
            if (storageType != StorageType.UNKNOWN) {
                SavingTaskManager.this.mStorageManager.updateStorageState(storageType, CameraStorageManager.UpdateRequestReason.STORING_FAILED);
            }
            SavingTaskManager.this.runOnUiThread(new Runnable() { // from class: com.sonyericsson.cameracommon.storage.SavingTaskManager.ImageToFile.1
                @Override // java.lang.Runnable
                public void run() {
                    SavingTaskManager.this.mStorageManager.checkRemain(true, storageType);
                }
            });
        }
    }

    public SavingTaskManager(Context context, CameraStorageManager cameraStorageManager, Map<StorageType, Semaphore> map) {
        this.mContext = null;
        this.mStorageManager = null;
        this.mStoreDataHandler = null;
        this.mContext = context;
        this.mStorageAccessSemaphoreMap = map;
        this.mStorageManager = cameraStorageManager;
        HandlerThread handlerThread = new HandlerThread(TAG);
        handlerThread.start();
        this.mStoreDataHandler = new Handler(handlerThread.getLooper());
        this.mHandler = new Handler(Looper.getMainLooper());
        this.mSavingTaskQueueMap = new HashMap();
        Iterator<StorageType> it = StorageUtil.getMountableStorageTypes().iterator();
        while (it.hasNext()) {
            this.mSavingTaskQueueMap.put(it.next(), new ConcurrentLinkedQueue());
        }
    }

    public void storePicture(final PhotoSavingRequest photoSavingRequest) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("### storePicture() is called.");
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("PhotoSavingRequest: at storePicture.");
        }
        photoSavingRequest.log();
        if (photoSavingRequest.hasImageSource()) {
            pushPhotoSavingTask(photoSavingRequest);
            return;
        }
        CamLog.m79e("### can't store a specified image file.");
        CamLog.m79e("### so, notify a failure of storing the specified image file.");
        Iterator<PhotoSavingTask> it = this.mSavingTaskQueueMap.get(photoSavingRequest.getStorageType()).iterator();
        while (it.hasNext()) {
            it.next().cancel();
        }
        this.mStorageManager.requestVolumeCheck(photoSavingRequest.getStorageType(), CameraStorageManager.UpdateInterval.IMMEDIATE, CameraStorageManager.UpdateRequestReason.STORING_FAILED);
        this.mStorageManager.requestWriteCheck(photoSavingRequest.getStorageType(), CameraStorageManager.UpdateRequestReason.STORING_FAILED);
        runOnUiThread(new Runnable() { // from class: com.sonyericsson.cameracommon.storage.SavingTaskManager.2
            @Override // java.lang.Runnable
            public void run() {
                photoSavingRequest.notifyStoreFailed(MediaSavingResult.FAIL);
                SavingTaskManager.this.mStorageManager.checkRemain(true, photoSavingRequest.getStorageType());
            }
        });
    }

    private void pushPhotoSavingTask(PhotoSavingRequest photoSavingRequest) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("### pushPhotoSavingTask : " + photoSavingRequest.getRequestId());
        }
        PhotoSavingTask photoSavingTask = new PhotoSavingTask(photoSavingRequest);
        this.mSavingTaskQueueMap.get(photoSavingRequest.getStorageType()).add(photoSavingTask);
        mExecutor.execute(photoSavingTask);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void popPhotoSavingTask(PhotoSavingTask photoSavingTask) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("### popPhotoSavingTask");
        }
        Iterator<StorageType> it = StorageUtil.getMountableStorageTypes().iterator();
        while (it.hasNext()) {
            this.mSavingTaskQueueMap.get(it.next()).remove(photoSavingTask);
        }
    }

    public SavingTaskInquiry getInquiry() {
        return this.mInquiry;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyStoreComplete(MediaSavingResult mediaSavingResult, Uri uri, SavingRequest savingRequest) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("onNotifyStoreComplete");
        }
        Handler handler = this.mStoreDataHandler;
        if (handler != null) {
            handler.post(new NotifyStoreCompletedTask(new StoreDataResult(mediaSavingResult, uri, savingRequest)));
        } else if (CamLog.VERBOSE) {
            CamLog.m77d("Maybe Main activity has gone. So cannot send complete message");
        }
    }

    private static class NotifyStoreCompletedTask implements Runnable {
        private final StoreDataResult mResult;

        private NotifyStoreCompletedTask(StoreDataResult storeDataResult) {
            this.mResult = storeDataResult;
        }

        @Override // java.lang.Runnable
        public void run() {
            StoreDataResult storeDataResult = this.mResult;
            if (storeDataResult != null && storeDataResult.savingRequest != null) {
                this.mResult.savingRequest.notifyStoreResult(this.mResult);
                if (CamLog.VERBOSE) {
                    CamLog.m77d(getClass().getName(), "mStatus.notifyStoreResult() is called.");
                    return;
                }
                return;
            }
            if (CamLog.VERBOSE) {
                CamLog.m77d(getClass().getName(), "StoreDataResult or SavingRequest is null.");
            }
        }
    }

    public void storeVideo(VideoSavingRequest videoSavingRequest) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("VideoSavingRequest: at storeVideo.");
        }
        videoSavingRequest.log();
        if (CamLog.VERBOSE) {
            CamLog.m77d("storeVideo: " + videoSavingRequest.getStorageType() + StorageUtil.COLON_CHAR + videoSavingRequest.getRelativeFilePath());
        }
        if (this.mStoreVideoThread != null) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("Another thread has already started.");
            }
            try {
                try {
                    if (CamLog.VERBOSE) {
                        CamLog.m77d("wait for thread.");
                    }
                    this.mStoreVideoThread.join(3000L);
                    if (this.mStoreVideoThread != null) {
                        CamLog.m79e("storeVideo: mStoreVideoThread timeout.");
                        StorageType storageType = videoSavingRequest.getStorageType();
                        this.mStorageManager.requestVolumeCheck(storageType, CameraStorageManager.UpdateInterval.IMMEDIATE, CameraStorageManager.UpdateRequestReason.VIDEO_STORING_COMPLETED);
                        this.mStorageManager.requestWriteCheck(storageType, CameraStorageManager.UpdateRequestReason.VIDEO_STORING_COMPLETED);
                        this.mStorageManager.checkRemain(true, storageType);
                        this.mStoreVideoThread = null;
                        return;
                    }
                    if (CamLog.VERBOSE) {
                        CamLog.m77d("wait end.");
                    }
                    this.mStoreVideoThread = null;
                } catch (InterruptedException unused) {
                    if (CamLog.VERBOSE) {
                        CamLog.m77d("Interrupted.");
                    }
                }
            } catch (Throwable th) {
                this.mStoreVideoThread = null;
                throw th;
            }
        }
        Thread thread = new Thread(new SavingVideoTask(videoSavingRequest), MediaSavingConstants.THREAD_STORE_VIDEO);
        this.mStoreVideoThread = thread;
        thread.setPriority(1);
        this.mStoreVideoThread.start();
    }

    class SavingVideoTask implements Runnable {
        final VideoSavingRequest mRequest;

        SavingVideoTask(VideoSavingRequest videoSavingRequest) {
            this.mRequest = videoSavingRequest;
        }

        @Override // java.lang.Runnable
        public void run() {
            MediaSavingResult mediaSavingResult = MediaSavingResult.FAIL;
            StorageType storageType = this.mRequest.getStorageType();
            if (CamLog.VERBOSE) {
                CamLog.m77d("Saving video started: ID: " + this.mRequest.getRequestId());
            }
            Semaphore semaphore = (Semaphore) SavingTaskManager.this.mStorageAccessSemaphoreMap.get(storageType);
            try {
                semaphore.acquire();
                if (CamLog.DEBUG) {
                    CamLog.m77d("SavingVideoTask[" + storageType + "]: E");
                }
                String relativeFilePath = this.mRequest.getRelativeFilePath();
                String strSubstring = relativeFilePath.substring(relativeFilePath.indexOf(Environment.DIRECTORY_DCIM), relativeFilePath.lastIndexOf(File.separator) + 1);
                String strSubstring2 = relativeFilePath.substring(relativeFilePath.lastIndexOf(File.separator) + 1);
                Uri documentUri = FileUtils.getDocumentUri(SavingTaskManager.this.mContext, this.mRequest.getStorageType(), this.mRequest.getRelativeFilePath());
                Uri mediaItemContentUri = (documentUri != null && FileUtils.exists(SavingTaskManager.this.mContext, documentUri) && FileUtils.canRead(SavingTaskManager.this.mContext, documentUri)) ? MediaUtils.getMediaItemContentUri(SavingTaskManager.this.mContext, this.mRequest.getStorageType(), strSubstring, strSubstring2) : null;
                MediaSavingResult mediaSavingResult2 = mediaItemContentUri != null ? MediaSavingResult.SUCCESS : MediaSavingResult.FAIL;
                if (CamLog.VERBOSE) {
                    CamLog.m77d("Saving video finished: ID: " + this.mRequest.getRequestId());
                }
                SavingTaskManager.this.mStorageManager.updateStorageState(storageType, CameraStorageManager.UpdateRequestReason.VIDEO_STORING_COMPLETED);
                semaphore.release();
                if (mediaItemContentUri != null) {
                    SavingTaskManager.this.updateSpecialType(mediaItemContentUri);
                }
                if (CamLog.DEBUG) {
                    CamLog.m77d("SavingVideoTask[" + storageType + "]: X");
                }
                SavingTaskManager.this.notifyStoreComplete(mediaSavingResult2, mediaItemContentUri, this.mRequest);
                SavingTaskManager.this.mStoreVideoThread = null;
            } catch (InterruptedException unused) {
                CamLog.m79e("Failed to acquire of storage access permit.");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateSpecialType(Uri uri) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(ExtensionColumns.SPECIAL_TYPE, Integer.valueOf(SpecialType.CINEMA_PRO.getSpecialTypeId()));
        new ExtensionApi(this.mContext).update(Uri.withAppendedPath(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, uri.getLastPathSegment()), contentValues, null, null);
    }

    public boolean canPushStoreTask(StorageType storageType) {
        if (isEnoughMemory(getUsedMemory())) {
            return true;
        }
        Runtime.getRuntime().gc();
        if (isEnoughMemory(getUsedMemory())) {
            return true;
        }
        CamLog.m79e("Temporarily reject capture request since app is low on memory:");
        CamLog.m79e("\t saving: " + getRemainQueueSize(storageType));
        CamLog.m79e("\tusedMemory: " + getUsedMemory() + "byte");
        CamLog.m79e("\t maxMemory: " + Runtime.getRuntime().maxMemory() + "byte");
        if (!CamLog.DEBUG || getRemainQueueSize(storageType) != 0) {
            return false;
        }
        try {
            Debug.dumpHprofData(this.mContext.getExternalFilesDir(null) + File.separator + CAN_PUSH_STORE_TASK_HPROF_FILE_NAME);
            return false;
        } catch (IOException unused) {
            CamLog.m79e("canPushStoreTask() fail to dump hprof");
            return false;
        }
    }

    private static long getUsedMemory() {
        return Runtime.getRuntime().totalMemory() - Runtime.getRuntime().freeMemory();
    }

    private static boolean isEnoughMemory(long j) {
        return j < (Runtime.getRuntime().maxMemory() * 7) / 10;
    }

    public void release() {
        Handler handler = this.mStoreDataHandler;
        if (handler != null && handler.getLooper().getThread() != Looper.getMainLooper().getThread()) {
            this.mStoreDataHandler.getLooper().quitSafely();
        }
        this.mStoreDataHandler = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void runOnUiThread(Runnable runnable) {
        this.mHandler.post(runnable);
    }

    public int getRemainQueueSize(StorageType storageType) {
        return this.mSavingTaskQueueMap.get(storageType).size();
    }
}

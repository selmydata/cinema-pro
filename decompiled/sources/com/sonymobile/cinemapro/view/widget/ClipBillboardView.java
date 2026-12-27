package com.sonymobile.cinemapro.view.widget;

import android.content.ContentUris;
import android.content.Context;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.net.Uri;
import android.provider.MediaStore;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.LruCache;
import android.util.Size;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.sonyericsson.cameracommon.utility.PermissionsUtil;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.CinemaProject;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.providers.media.ExtensionColumns;
import java.io.IOException;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes.dex */
public class ClipBillboardView extends LinearLayout {
    private static final String IMAGE_SELECTION = "(mime_type='image/jpeg' AND media_type=1 AND volume_name=? AND relative_path=? AND _display_name REGEXP ? )";
    private static final int MAX_NUMBER_OF_VIEWS = 5;
    public static final String ORDER = "IFNULL(datetaken,date_modified*1000) DESC ";
    private static final String SELECTION = "(mime_type='video/mp4' AND media_type=3 AND volume_name=? AND relative_path=? AND _display_name REGEXP ? ) OR (mime_type='image/jpeg' AND media_type=1 AND volume_name=? AND relative_path=? AND _display_name REGEXP ? )";
    private static final String VIDEO_SELECTION = "(mime_type='video/mp4' AND media_type=3 AND volume_name=? AND relative_path=? AND _display_name REGEXP ? )";
    private final String[] MANDATORY_PERMISSIONS;
    private TextView mAllClips;
    private BillboardClickListener mBillboardClickListener;
    private ExecutorService mBillboardLoadExecutor;
    private ExecutorService mContentMetadataLoadExecutor;
    private String mProjectName;
    private StorageType mStorageType;
    private LinearLayout mThumbnailContainer;
    private final LruCache<String, Bitmap> mThumbnails;
    private final List<UriData> mUriDataList;
    private static final Uri URI = MediaStore.Files.getContentUri("external");
    private static final String[] PROJECTION = {ExtensionColumns._ID, "media_type", ExtensionColumns.MIME_TYPE, ExtensionColumns.RELATIVE_PATH, ExtensionColumns.DISPLAY_NAME, "orientation"};

    public interface BillboardClickListener {
        void onAllClipsClick(String str, StorageType storageType);

        void onClipClick(Uri uri, ArrayList<Uri> arrayList, String str, StorageType storageType, String str2);
    }

    public ClipBillboardView(Context context) {
        this(context, null);
    }

    public ClipBillboardView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ClipBillboardView(Context context, AttributeSet attributeSet, int i) {
        this(context, attributeSet, i, 0);
    }

    public ClipBillboardView(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
        this.MANDATORY_PERMISSIONS = getStartupPermissions();
        this.mUriDataList = new ArrayList();
        this.mThumbnails = new LruCache<>(5);
        initView(context);
    }

    @Override // android.view.View
    public void setClickable(boolean z) {
        for (int i = 0; i < this.mThumbnailContainer.getChildCount(); i++) {
            this.mThumbnailContainer.getChildAt(i).setClickable(z);
        }
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        initialize();
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        initialize();
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        release();
    }

    public void load(StorageType storageType, String str) {
        if (PermissionsUtil.arePermissionsGranted(getContext(), this.MANDATORY_PERMISSIONS)) {
            if (!StorageUtil.isStorageMounted(getContext(), storageType)) {
                clear();
                return;
            }
            String str2 = this.mProjectName;
            if (str2 != null && !TextUtils.equals(str2, str) && this.mStorageType != storageType) {
                clear();
            }
            this.mProjectName = str;
            this.mStorageType = storageType;
            ExecutorService executorService = this.mBillboardLoadExecutor;
            if (executorService != null) {
                executorService.execute(new LatestClipLoadTask(getContext(), this, storageType, str));
            }
        }
    }

    public void setOnClickListener(BillboardClickListener billboardClickListener) {
        this.mBillboardClickListener = billboardClickListener;
    }

    public ArrayList<Uri> createPlayUriList(String str) {
        ArrayList<Uri> arrayList = new ArrayList<>();
        for (UriData uriData : this.mUriDataList) {
            if (uriData.mMimeType.equals(str)) {
                arrayList.add(uriData.mUri);
            }
        }
        return arrayList;
    }

    public void reset() {
        clear();
        this.mProjectName = null;
        this.mStorageType = null;
    }

    private void initView(Context context) {
        View viewInflate = LayoutInflater.from(context).inflate(C1007R.layout.view_clip_billbord, (ViewGroup) this, true);
        this.mThumbnailContainer = (LinearLayout) viewInflate.findViewById(C1007R.id.thumbnail_container);
        TextView textView = (TextView) viewInflate.findViewById(C1007R.id.all_clips);
        this.mAllClips = textView;
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.widget.ClipBillboardView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (ClipBillboardView.this.mBillboardClickListener != null) {
                    ClipBillboardView.this.mBillboardClickListener.onAllClipsClick(ClipBillboardView.this.mProjectName, ClipBillboardView.this.mStorageType);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void putAll(Collection<? extends UriData> collection, StorageType storageType, String str) {
        this.mAllClips.setEnabled(!collection.isEmpty());
        for (UriData uriData : collection) {
            if (containsUriData(uriData.mUri)) {
                return;
            }
            this.mUriDataList.add(0, uriData);
            if (this.mUriDataList.size() > collection.size() - 5) {
                prepareView(uriData, storageType, str);
            }
        }
    }

    private void prepareView(UriData uriData, StorageType storageType, final String str) {
        final Uri uri = uriData.mUri;
        final String str2 = uriData.mMimeType;
        View viewInflate = LayoutInflater.from(getContext()).inflate(C1007R.layout.view_clip_billboard_item, (ViewGroup) this, false);
        viewInflate.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.widget.ClipBillboardView.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (ClipBillboardView.this.mBillboardClickListener != null) {
                    ClipBillboardView.this.mBillboardClickListener.onClipClick(uri, ClipBillboardView.this.createPlayUriList(str2), str, ClipBillboardView.this.mStorageType, str2);
                }
            }
        });
        this.mThumbnailContainer.addView(viewInflate, 0);
        Bitmap bitmap = this.mThumbnails.get(uriData.getThumbnailKey());
        if (bitmap != null) {
            bindItemView(viewInflate, uriData, bitmap, storageType, str);
        } else if (this.mBillboardLoadExecutor != null) {
            viewInflate.findViewById(C1007R.id.progress).setVisibility(0);
            this.mBillboardLoadExecutor.execute(new ThumbnailLoaderTask(this, viewInflate, uriData, storageType, str));
        }
    }

    private boolean containsUriData(Uri uri) {
        Iterator<UriData> it = this.mUriDataList.iterator();
        while (it.hasNext()) {
            if (it.next().mUri.equals(uri)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void bindItemView(View view, UriData uriData, Bitmap bitmap, StorageType storageType, String str) {
        view.findViewById(C1007R.id.progress).setVisibility(4);
        ImageView imageView = (ImageView) view.findViewById(C1007R.id.thumbnail);
        if (bitmap == null) {
            imageView.setImageResource(C1007R.drawable.cine_rec_thumb_corrupted_icn);
        } else {
            imageView.setImageBitmap(bitmap);
            if (uriData.mMediaType == 1) {
                view.findViewById(C1007R.id.screen_grab_icon).setVisibility(0);
            }
        }
        ExecutorService executorService = this.mContentMetadataLoadExecutor;
        if (executorService != null) {
            executorService.execute(new ContentMetadataLoaderTask(view, uriData, storageType, str));
        }
    }

    private void removeClips() {
        this.mThumbnailContainer.removeAllViews();
        this.mAllClips.setEnabled(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void clear() {
        removeClips();
        this.mUriDataList.clear();
    }

    private void initialize() {
        if (this.mBillboardLoadExecutor == null) {
            this.mBillboardLoadExecutor = Executors.newSingleThreadExecutor();
        }
        if (this.mContentMetadataLoadExecutor == null) {
            this.mContentMetadataLoadExecutor = Executors.newSingleThreadExecutor();
        }
    }

    private void release() {
        ExecutorService executorService = this.mBillboardLoadExecutor;
        if (executorService != null) {
            executorService.shutdownNow();
            this.mBillboardLoadExecutor = null;
        }
        ExecutorService executorService2 = this.mContentMetadataLoadExecutor;
        if (executorService2 != null) {
            executorService2.shutdownNow();
            this.mContentMetadataLoadExecutor = null;
        }
    }

    private static class UriData {
        private final String mDisplayName;
        private final long mId;
        private final int mMediaType;
        private final String mMimeType;
        private final int mOrientation;
        private final Uri mUri;

        UriData(Uri uri, long j, int i, String str, String str2, int i2) {
            this.mUri = uri;
            this.mId = j;
            this.mMediaType = i;
            this.mMimeType = str;
            this.mDisplayName = str2;
            this.mOrientation = i2;
        }

        String getThumbnailKey() {
            return this.mDisplayName + StorageUtil.COLON_CHAR + this.mOrientation;
        }
    }

    private static class LatestClipLoadTask implements Runnable {
        private final WeakReference<ClipBillboardView> mClipBillboardViewRef;
        private final WeakReference<Context> mContextRef;
        private final String mProjectName;
        private final StorageType mStorageType;

        LatestClipLoadTask(Context context, ClipBillboardView clipBillboardView, StorageType storageType, String str) {
            this.mContextRef = new WeakReference<>(context);
            this.mClipBillboardViewRef = new WeakReference<>(clipBillboardView);
            this.mStorageType = storageType;
            this.mProjectName = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            final List<UriData> uriDataList = getUriDataList();
            CinemaProApplication.getUiThreadHandler().post(new Runnable() { // from class: com.sonymobile.cinemapro.view.widget.ClipBillboardView.LatestClipLoadTask.1
                @Override // java.lang.Runnable
                public void run() {
                    ClipBillboardView clipBillboardView = (ClipBillboardView) LatestClipLoadTask.this.mClipBillboardViewRef.get();
                    if (uriDataList == null || clipBillboardView == null) {
                        return;
                    }
                    clipBillboardView.clear();
                    clipBillboardView.putAll(uriDataList, LatestClipLoadTask.this.mStorageType, LatestClipLoadTask.this.mProjectName);
                }
            });
        }

        private List<UriData> getUriDataList() {
            Context context = this.mContextRef.get();
            ClipBillboardView clipBillboardView = this.mClipBillboardViewRef.get();
            if (context == null || clipBillboardView == null) {
                return null;
            }
            String volume = StorageUtil.getVolume(this.mStorageType, context);
            ArrayList arrayList = new ArrayList();
            Cursor cursorQuery = context.getContentResolver().query(ClipBillboardView.URI, ClipBillboardView.PROJECTION, ClipBillboardView.SELECTION, new String[]{volume, ProjectPathUtils.getProjectRelativePath(this.mProjectName), CinemaProject.VIDEO_FILE_NAME_PATTERN, volume, ProjectPathUtils.getScreenGrabsRelativePath(this.mProjectName), CinemaProject.IMAGE_FILE_NAME_PATTERN}, ClipBillboardView.ORDER);
            if (cursorQuery != null) {
                try {
                    if (cursorQuery.getCount() > 0) {
                        int columnIndex = cursorQuery.getColumnIndex(ExtensionColumns._ID);
                        int columnIndex2 = cursorQuery.getColumnIndex(ExtensionColumns.DISPLAY_NAME);
                        int columnIndex3 = cursorQuery.getColumnIndex("media_type");
                        int columnIndex4 = cursorQuery.getColumnIndex(ExtensionColumns.MIME_TYPE);
                        int columnIndex5 = cursorQuery.getColumnIndex("orientation");
                        while (cursorQuery.moveToNext()) {
                            int i = cursorQuery.getInt(columnIndex3);
                            String string = cursorQuery.getString(columnIndex4);
                            long j = cursorQuery.getLong(columnIndex);
                            String string2 = cursorQuery.getString(columnIndex2);
                            if (i == 1) {
                                string2 = "SCREEN_GRABS/" + string2;
                            }
                            arrayList.add(new UriData(ContentUris.withAppendedId(MediaUtils.getMediaUri(i), j), j, i, string, string2, cursorQuery.getInt(columnIndex5)));
                        }
                        if (cursorQuery != null) {
                            cursorQuery.close();
                        }
                        Collections.reverse(arrayList);
                        return arrayList;
                    }
                } catch (Throwable th) {
                    if (cursorQuery != null) {
                        try {
                            cursorQuery.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            }
            if (cursorQuery != null) {
                cursorQuery.close();
            }
            return arrayList;
        }
    }

    private static class ThumbnailLoaderTask implements Runnable {
        private final WeakReference<ClipBillboardView> mClipBillboardViewRef;
        private final WeakReference<View> mItemViewRef;
        private final String mProjectName;
        private final StorageType mStorageType;
        private final UriData mUriData;

        ThumbnailLoaderTask(ClipBillboardView clipBillboardView, View view, UriData uriData, StorageType storageType, String str) {
            this.mClipBillboardViewRef = new WeakReference<>(clipBillboardView);
            this.mItemViewRef = new WeakReference<>(view);
            this.mUriData = uriData;
            this.mStorageType = storageType;
            this.mProjectName = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            Context context;
            ClipBillboardView clipBillboardView = this.mClipBillboardViewRef.get();
            if (clipBillboardView == null || (context = clipBillboardView.getContext()) == null) {
                return;
            }
            try {
                final Bitmap thumbnail = getThumbnail(context, this.mUriData.mUri);
                CinemaProApplication.getUiThreadHandler().post(new Runnable() { // from class: com.sonymobile.cinemapro.view.widget.ClipBillboardView.ThumbnailLoaderTask.1
                    @Override // java.lang.Runnable
                    public void run() {
                        ClipBillboardView clipBillboardView2 = (ClipBillboardView) ThumbnailLoaderTask.this.mClipBillboardViewRef.get();
                        if (clipBillboardView2 == null) {
                            return;
                        }
                        if (thumbnail != null) {
                            clipBillboardView2.mThumbnails.put(ThumbnailLoaderTask.this.mUriData.getThumbnailKey(), thumbnail);
                        }
                        View view = (View) ThumbnailLoaderTask.this.mItemViewRef.get();
                        if (view != null) {
                            clipBillboardView2.bindItemView(view, ThumbnailLoaderTask.this.mUriData, thumbnail, ThumbnailLoaderTask.this.mStorageType, ThumbnailLoaderTask.this.mProjectName);
                        }
                    }
                });
            } catch (Exception unused) {
                CamLog.m77d("ClipBillboardView: Couldn't decode the thumbnail: " + this.mUriData.mUri);
            }
        }

        private static Bitmap getThumbnail(Context context, Uri uri) {
            try {
                return context.getContentResolver().loadThumbnail(uri, new Size(context.getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_state_clips_width), context.getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_state_clips_height)), null);
            } catch (IOException e) {
                CamLog.m79e("ClipBillboardView: Couldn't load the thumbnail: " + e);
                return null;
            }
        }
    }

    private static class BillboardContentMetadata {
        private final boolean mIsFlagged;

        BillboardContentMetadata(boolean z) {
            this.mIsFlagged = z;
        }
    }

    private static class ContentMetadataLoaderTask implements Runnable {
        private final WeakReference<View> mItemViewRef;
        private final String mProjectName;
        private final StorageType mStorageType;
        private final UriData mUriData;

        ContentMetadataLoaderTask(View view, UriData uriData, StorageType storageType, String str) {
            this.mItemViewRef = new WeakReference<>(view);
            this.mUriData = uriData;
            this.mProjectName = str;
            this.mStorageType = storageType;
        }

        @Override // java.lang.Runnable
        public void run() {
            Context context;
            View view = this.mItemViewRef.get();
            if (view == null || (context = view.getContext()) == null) {
                return;
            }
            final BillboardContentMetadata billboardContentMetadata = new BillboardContentMetadata(ProjectDataStore.ContentMetadata.isFlagged(context, this.mStorageType, this.mProjectName, this.mUriData.mDisplayName));
            CinemaProApplication.getUiThreadHandler().post(new Runnable() { // from class: com.sonymobile.cinemapro.view.widget.ClipBillboardView.ContentMetadataLoaderTask.1
                @Override // java.lang.Runnable
                public void run() {
                    View view2 = (View) ContentMetadataLoaderTask.this.mItemViewRef.get();
                    if (view2 != null && billboardContentMetadata.mIsFlagged) {
                        view2.findViewById(C1007R.id.flag_icon).setVisibility(0);
                    }
                }
            });
        }
    }

    private String[] getStartupPermissions() {
        return new String[]{"android.permission.READ_MEDIA_IMAGES", "android.permission.READ_MEDIA_VIDEO"};
    }
}

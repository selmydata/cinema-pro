package com.sonyericsson.cameracommon.storage;

import android.graphics.Bitmap;
import com.sonyericsson.cameracommon.mediasaving.takenstatus.TakenStatusCommon;
import com.sonyericsson.cameracommon.mediasaving.takenstatus.TakenStatusVideo;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.lang.ref.WeakReference;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class RequestFactory {
    private static final String TAG = "RequestFactory";

    public static SavingRequest createSavingRequest(RequestBuilder requestBuilder) {
        SavingRequest videoSavingRequest;
        TakenStatusCommon takenStatusCommon = requestBuilder.mCommonStatus;
        if (requestBuilder instanceof VideoSavingRequestBuilder) {
            videoSavingRequest = new VideoSavingRequest(takenStatusCommon, ((VideoSavingRequestBuilder) requestBuilder).mVideoStatus);
        } else {
            PhotoSavingRequest photoSavingRequest = new PhotoSavingRequest(takenStatusCommon);
            photoSavingRequest.setImageData(((PhotoSavingRequestBuilder) requestBuilder).getImageData());
            videoSavingRequest = photoSavingRequest;
        }
        videoSavingRequest.setFinalInSavingGroup(requestBuilder.isFinalInSavingGroup());
        videoSavingRequest.setStorageType(requestBuilder.getStorageType());
        return videoSavingRequest;
    }

    public static abstract class RequestBuilder {
        public TakenStatusCommon mCommonStatus;
        private boolean mFinalRequest = true;

        public RequestBuilder(TakenStatusCommon takenStatusCommon) {
            this.mCommonStatus = takenStatusCommon;
        }

        public void setRequestId(int i) {
            this.mCommonStatus.mRequestId = i;
        }

        public int getRequestId() {
            return this.mCommonStatus.mRequestId;
        }

        public void setRelativeFilePath(String str) {
            this.mCommonStatus.mRelativeFilePath = str;
        }

        public String getRelativeFilePath() {
            return this.mCommonStatus.mRelativeFilePath;
        }

        public void setStorageType(StorageType storageType) {
            this.mCommonStatus.mStorageType = storageType;
        }

        public StorageType getStorageType() {
            return this.mCommonStatus.mStorageType;
        }

        public String getMimeType() {
            return this.mCommonStatus.mimeType;
        }

        public void setDateTaken(long j) {
            this.mCommonStatus.mDateTaken = j;
        }

        public long getDateTaken() {
            return this.mCommonStatus.mDateTaken;
        }

        public void setFinalInSavingGroup(boolean z) {
            this.mFinalRequest = z;
        }

        public boolean isFinalInSavingGroup() {
            return this.mFinalRequest;
        }

        public void addCallback(Storage.OnStoreCompletedListener onStoreCompletedListener) {
            Iterator<WeakReference<Storage.OnStoreCompletedListener>> it = this.mCommonStatus.mCallbacks.iterator();
            while (it.hasNext()) {
                if (it.next().get() == onStoreCompletedListener) {
                    return;
                }
            }
            this.mCommonStatus.mCallbacks.add(new WeakReference<>(onStoreCompletedListener));
        }
    }

    public static class VideoSavingRequestBuilder extends RequestBuilder {
        public TakenStatusVideo mVideoStatus;

        public VideoSavingRequestBuilder(TakenStatusCommon takenStatusCommon, TakenStatusVideo takenStatusVideo) {
            super(takenStatusCommon);
            this.mVideoStatus = takenStatusVideo;
        }

        public TakenStatusVideo getVideo() {
            return this.mVideoStatus;
        }

        public long getDuration() {
            return this.mVideoStatus.mDuration;
        }

        public void setDuration(long j) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("setDuration: " + j);
            }
            this.mVideoStatus.mDuration = j;
        }
    }

    public static class PhotoSavingRequestBuilder extends RequestBuilder {
        private Bitmap mBitmap;

        public PhotoSavingRequestBuilder(TakenStatusCommon takenStatusCommon) {
            super(takenStatusCommon);
        }

        public Bitmap getImageData() {
            return this.mBitmap;
        }

        public void setImageData(Bitmap bitmap) {
            this.mBitmap = bitmap;
        }
    }
}

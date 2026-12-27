package com.sonymobile.cinemapro.device;

import android.graphics.Point;
import android.graphics.Rect;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class CaptureResultNotifier {

    public interface FaceDetectionCallback {
        void onFaceDetection(FaceDetectionResult faceDetectionResult, boolean z, boolean z2, boolean z3);
    }

    public enum FaceRectType {
        HUMAN_FACE,
        HUMAN_BODY,
        ANIMAL_FACE,
        ANIMAL_BODY
    }

    public interface FocusCallback {
        void onFocusRangeChanged(FocusRangeResult focusRangeResult);
    }

    public interface HistogramResultCallback {
        void onHistogramChanged(HistogramResult histogramResult);
    }

    public interface ObjectTrackingCallback {
        void onObjectTracked(ObjectTrackingResult objectTrackingResult);
    }

    public interface PoseRotationCallback {
        void onPoseRotationChanged(PoseRotationResult poseRotationResult);
    }

    public interface ProperExposureGapChangedCallback {
        void onProperExposureGapChanged(ProperExposureGapResult properExposureGapResult);
    }

    public interface WbStateChangedCallback {
        void onStatusChanged(WbCustomStatusResult wbCustomStatusResult);
    }

    public interface ZoomRatioCallback {
        void onZoomRatioChanged(float f);
    }

    public static class ProperExposureGapResult {
        private int mProperExposureGap;

        public ProperExposureGapResult(int i) {
            this.mProperExposureGap = i;
        }

        public int getProperExposureGap() {
            return this.mProperExposureGap;
        }
    }

    public static class FocusRangeResult {
        private float mDistance;
        private boolean mIsSuccess;

        public FocusRangeResult(float f, boolean z) {
            this.mDistance = f;
            this.mIsSuccess = z;
        }

        public float getDistance() {
            return this.mDistance;
        }

        public boolean isSuccess() {
            return this.mIsSuccess;
        }
    }

    public static class PoseRotationResult {
        private float[] mPoseRotation;

        public PoseRotationResult() {
        }

        public PoseRotationResult(float[] fArr) {
            this.mPoseRotation = fArr;
        }

        public float[] getPoseRotation() {
            return this.mPoseRotation;
        }
    }

    public static class FaceDetectionResult {
        public List<ExtFace> extFaceList = new ArrayList();
        public int faceNum;
        public int indexOfSelectedFace;

        void setFrameResult(int i) {
            this.indexOfSelectedFace = i;
        }

        void addFaceResult(int i, Rect rect, Point point, int i2, int i3, FaceRectType faceRectType) {
            ExtFace extFace = new ExtFace();
            extFace.smileScore = i2;
            extFace.f267id = i;
            extFace.rect = rect;
            extFace.eyePosition = point;
            extFace.trackingId = i3;
            extFace.faceRectType = faceRectType;
            this.extFaceList.add(extFace);
        }

        public String toString() {
            StringBuilder sb = new StringBuilder("[");
            sb.append(this.faceNum);
            sb.append(',');
            sb.append(this.indexOfSelectedFace);
            sb.append(',');
            for (ExtFace extFace : this.extFaceList) {
                sb.append('[').append(extFace.f267id).append(',').append(extFace.rect.toString()).append(',');
                if (extFace.eyePosition != null) {
                    sb.append(extFace.eyePosition).append(',');
                }
                sb.append(extFace.smileScore).append(',');
                sb.append(extFace.faceRectType).append("]");
            }
            sb.append(']');
            return sb.toString();
        }
    }

    public static class ExtFace {
        public Point eyePosition;
        public FaceRectType faceRectType;
        public long frameNum;
        public Rect rect;
        public int smileScore;

        /* JADX INFO: renamed from: id */
        public int f267id = -1;
        public int trackingId = -1;

        public boolean isAnimal() {
            return this.faceRectType == FaceRectType.ANIMAL_FACE || this.faceRectType == FaceRectType.ANIMAL_BODY;
        }
    }

    public static class ObjectTrackingResult {
        public boolean mIsLost;
        public Rect mRectOfTrackedObject;

        protected ObjectTrackingResult(Rect rect, boolean z) {
            this.mRectOfTrackedObject = rect;
            this.mIsLost = z;
        }
    }

    public static class HistogramResult {
        private int[] mHistogram;
        private int mHistogramBucketCount;
        private int mMaxHistogramCount;

        public HistogramResult() {
        }

        public HistogramResult(int[] iArr, int i, int i2) {
            this.mHistogram = iArr;
            this.mHistogramBucketCount = i;
            this.mMaxHistogramCount = i2;
        }

        public int[] getHistogram() {
            return this.mHistogram;
        }

        public int getHistogramBucketCount() {
            return this.mHistogramBucketCount;
        }

        public int getMaxHistogramCount() {
            return this.mMaxHistogramCount;
        }
    }

    public static class WbCustomStatusResult {
        public float mCustomGm;
        public int[] mCustomRatio;
        public float mCustomTemperature;
        public WbCustomStatus mStatus;

        public WbCustomStatusResult(WbCustomStatus wbCustomStatus, int[] iArr, float f, float f2) {
            this.mStatus = wbCustomStatus;
            this.mCustomRatio = iArr;
            this.mCustomTemperature = f;
            this.mCustomGm = f2;
        }
    }

    public enum WbCustomStatus {
        INACTIVE(0),
        SEARCHING(1),
        CONVERGED(2),
        FAILED(3);

        public final int mStatus;

        WbCustomStatus(int i) {
            this.mStatus = i;
        }

        public int getWbCustomStatus() {
            return this.mStatus;
        }

        public static WbCustomStatus getStatus(int i) {
            WbCustomStatus[] wbCustomStatusArrValues = values();
            for (WbCustomStatus wbCustomStatus : wbCustomStatusArrValues) {
                if (wbCustomStatus.getWbCustomStatus() == i) {
                    return wbCustomStatusArrValues[i];
                }
            }
            return null;
        }
    }
}

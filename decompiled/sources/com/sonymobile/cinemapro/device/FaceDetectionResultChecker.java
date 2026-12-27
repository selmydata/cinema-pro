package com.sonymobile.cinemapro.device;

import android.graphics.Point;
import android.graphics.Rect;
import android.hardware.camera2.CaptureResult;
import android.hardware.camera2.params.Face;
import android.os.Handler;
import com.sonymobile.camera.device.SomcCaptureResultKeys;
import com.sonymobile.cinemapro.common.util.CamLog;

/* JADX INFO: loaded from: classes.dex */
public class FaceDetectionResultChecker extends CaptureResultCheckerBase {
    private static final String TAG = "FaceDetectionResultChecker";
    private final CaptureResultNotifier.FaceDetectionCallback mFaceDetectionCallback;
    private boolean mIsYuvFrameDrawSupported;
    private final Object mLastFaceDataAccessLock;
    private int[] mLastFaceSelectArea;
    private int[] mLastFaceSmileScores;
    private Face[] mLastFaces;
    private int mPreviousCountOfFacesDetected;

    public FaceDetectionResultChecker(Handler handler, CaptureResultNotifier.FaceDetectionCallback faceDetectionCallback, boolean z) {
        super(handler);
        this.mLastFaceDataAccessLock = new Object();
        this.mPreviousCountOfFacesDetected = -1;
        this.mFaceDetectionCallback = faceDetectionCallback;
        this.mIsYuvFrameDrawSupported = z;
    }

    @Override // com.sonymobile.cinemapro.device.CaptureResultCheckerBase
    public void check(CaptureResultHolder captureResultHolder) {
        checkSync(captureResultHolder.getLatest(), false);
    }

    void checkSync(CaptureResult captureResult, boolean z) {
        boolean z2;
        int i;
        int i2;
        int i3;
        Point rightEyePosition;
        int i4;
        if (captureResult == null) {
            return;
        }
        Face[] faceArr = (Face[]) captureResult.get(CaptureResult.STATISTICS_FACES);
        int[] iArr = (int[]) captureResult.get(SomcCaptureResultKeys.SONYMOBILE_STATISTICS_FACE_SMILE_SCORES);
        int[] iArr2 = (int[]) captureResult.get(SomcCaptureResultKeys.SONYMOBILE_STATISTICS_FACE_SELECT_AREA);
        final CaptureResultNotifier.FaceDetectionResult faceDetectionResult = new CaptureResultNotifier.FaceDetectionResult();
        final boolean zCheckAfState = checkAfState((Integer) captureResult.get(CaptureResult.CONTROL_AF_STATE));
        if (isValidResults(faceArr, iArr, iArr2)) {
            synchronized (this.mLastFaceDataAccessLock) {
                if (!z) {
                    if (this.mLastFaces != null && this.mLastFaceSmileScores != null && !isFaceUpdated(faceArr, iArr, iArr2)) {
                        return;
                    }
                }
                int i5 = 3;
                int i6 = 2;
                if (iArr2 != null) {
                    if (CamLog.VERBOSE) {
                        CamLog.m77d("Select area: " + iArr2[0] + ", " + iArr2[1] + ", " + iArr2[2] + ", " + iArr2[3] + ", " + iArr2[4]);
                    }
                    i = iArr2[4];
                } else {
                    i = 0;
                }
                int i7 = 0;
                int i8 = 0;
                while (i8 < faceArr.length) {
                    if (isValidFace(faceArr[i8])) {
                        Rect bounds = faceArr[i8].getBounds();
                        if (isValidEyePosition(faceArr[i8].getLeftEyePosition())) {
                            rightEyePosition = faceArr[i8].getLeftEyePosition();
                        } else {
                            rightEyePosition = isValidEyePosition(faceArr[i8].getRightEyePosition()) ? faceArr[i8].getRightEyePosition() : null;
                        }
                        Point point = rightEyePosition;
                        int i9 = iArr[i8];
                        if (CamLog.VERBOSE) {
                            CamLog.m77d("Face rectangle: " + bounds.toShortString());
                            CamLog.m77d("Smile score: " + i9);
                        }
                        CaptureResultNotifier.FaceRectType faceRectType = CaptureResultNotifier.FaceRectType.HUMAN_FACE;
                        int score = faceArr[i8].getScore();
                        if (score == 1) {
                            faceRectType = CaptureResultNotifier.FaceRectType.ANIMAL_FACE;
                        } else if (score == i6) {
                            faceRectType = CaptureResultNotifier.FaceRectType.ANIMAL_BODY;
                        } else if (score == i5) {
                            faceRectType = CaptureResultNotifier.FaceRectType.HUMAN_BODY;
                        }
                        CaptureResultNotifier.FaceRectType faceRectType2 = faceRectType;
                        int i10 = (faceRectType2 == CaptureResultNotifier.FaceRectType.ANIMAL_FACE || faceRectType2 == CaptureResultNotifier.FaceRectType.ANIMAL_BODY) ? 0 : i9;
                        int id = faceArr[i8].getId();
                        int i11 = i7;
                        int i12 = i10;
                        i2 = i6;
                        i3 = i5;
                        faceDetectionResult.addFaceResult(i7, bounds, point, i12, id, faceRectType2);
                        if (i == 0 || !bounds.contains(iArr2[0], iArr2[1], iArr2[i2], iArr2[i3])) {
                            i4 = i11;
                        } else {
                            i4 = i11;
                            faceDetectionResult.setFrameResult(i4);
                        }
                        i7 = i4 + 1;
                    } else {
                        i2 = i6;
                        i3 = i5;
                    }
                    i8++;
                    i6 = i2;
                    i5 = i3;
                }
                synchronized (this.mLastFaceDataAccessLock) {
                    this.mLastFaces = faceArr;
                    this.mLastFaceSmileScores = iArr;
                    this.mLastFaceSelectArea = iArr2;
                }
            }
        }
        if (faceDetectionResult.extFaceList.size() == 0) {
            int i13 = this.mPreviousCountOfFacesDetected;
            if (i13 > 0) {
                if (CamLog.VERBOSE) {
                    CamLog.m77d("Faces are lost.");
                }
            } else if (i13 == 0) {
                return;
            }
            z2 = false;
            this.mPreviousCountOfFacesDetected = 0;
        } else {
            z2 = false;
            this.mPreviousCountOfFacesDetected = faceDetectionResult.extFaceList.size();
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("Detected Faces: " + faceDetectionResult);
        }
        final boolean z3 = (this.mIsYuvFrameDrawSupported || ((Integer) captureResult.get(SomcCaptureResultKeys.SONYMOBILE_CONTROL_AF_FAILURE_REASON)).intValue() == 0) ? true : z2;
        if (z) {
            this.mFaceDetectionCallback.onFaceDetection(faceDetectionResult, true, z3, zCheckAfState);
        } else {
            this.mHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.FaceDetectionResultChecker.1
                @Override // java.lang.Runnable
                public void run() {
                    FaceDetectionResultChecker.this.mFaceDetectionCallback.onFaceDetection(faceDetectionResult, false, z3, zCheckAfState);
                }
            });
        }
    }

    private boolean isValidResults(Face[] faceArr, int[] iArr, int[] iArr2) {
        if (faceArr == null || faceArr.length == 0) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("No face data.");
            }
            return false;
        }
        if (iArr == null) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("Smile score is null.");
            }
            return false;
        }
        if (faceArr.length != iArr.length) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("Result is invalid: Number of face rectangle and smile score are different. faces num: " + faceArr.length + ", smile scores num: " + iArr.length);
            }
            return false;
        }
        if (iArr2 == null || iArr2.length == 5) {
            return true;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("Face select area is invalid: Face select area num: " + iArr2.length);
        }
        return false;
    }

    private boolean isValidFace(Face face) {
        return face != null && face.getBounds().width() > 0 && face.getBounds().height() > 0;
    }

    private boolean isValidEyePosition(Point point) {
        return point != null && point.x >= 0 && point.y >= 0;
    }

    private boolean isFaceUpdated(Face[] faceArr, int[] iArr, int[] iArr2) {
        Face[] faceArr2 = this.mLastFaces;
        if (faceArr2.length != faceArr.length || countValidFace(faceArr2) != countValidFace(faceArr)) {
            return true;
        }
        if (this.mLastFaceSelectArea != null) {
            if (iArr2 == null) {
                return true;
            }
            int i = 0;
            while (true) {
                int[] iArr3 = this.mLastFaceSelectArea;
                if (i >= iArr3.length) {
                    break;
                }
                if (iArr3[i] != iArr2[i]) {
                    return true;
                }
                i++;
            }
        } else {
            if (iArr2 != null) {
                return true;
            }
            for (Face face : this.mLastFaces) {
                if (isValidFace(face)) {
                    for (Face face2 : faceArr) {
                        if (isValidFace(face2)) {
                            if (isFaceEqualed(face, face2)) {
                                break;
                            }
                            return true;
                        }
                    }
                    break;
                }
            }
        }
        for (int i2 = 0; i2 < faceArr.length; i2++) {
            if (isValidFace(faceArr[i2])) {
                int i3 = 0;
                while (true) {
                    Face[] faceArr3 = this.mLastFaces;
                    if (i3 >= faceArr3.length) {
                        return true;
                    }
                    if (isValidFace(faceArr3[i2]) && isFaceEqualed(faceArr[i2], this.mLastFaces[i3])) {
                        if (iArr[i2] == this.mLastFaceSmileScores[i3]) {
                            break;
                        }
                        return true;
                    }
                    i3++;
                }
            }
        }
        return false;
    }

    private int countValidFace(Face[] faceArr) {
        int i = 0;
        for (Face face : faceArr) {
            if (isValidFace(face)) {
                i++;
            }
        }
        return i;
    }

    private boolean isFaceEqualed(Face face, Face face2) {
        if (!isValidFace(face) || !isValidFace(face2)) {
            return false;
        }
        if ((face.getScore() == 1 && face2.getScore() != 1) || (face.getScore() != 1 && face2.getScore() == 1)) {
            return false;
        }
        if (face.getBounds() != null) {
            if (!face.getBounds().equals(face2.getBounds())) {
                return false;
            }
        } else if (face2.getBounds() != null) {
            return false;
        }
        if (isValidEyePosition(face.getLeftEyePosition())) {
            if (!face.getLeftEyePosition().equals(face2.getLeftEyePosition())) {
                return false;
            }
        } else if (isValidEyePosition(face2.getLeftEyePosition())) {
            return false;
        }
        if (isValidEyePosition(face.getRightEyePosition())) {
            if (!face.getRightEyePosition().equals(face2.getRightEyePosition())) {
                return false;
            }
        } else if (isValidEyePosition(face2.getRightEyePosition())) {
            return false;
        }
        return true;
    }

    private boolean checkAfState(Integer num) {
        return 4 == num.intValue() || 5 == num.intValue();
    }
}

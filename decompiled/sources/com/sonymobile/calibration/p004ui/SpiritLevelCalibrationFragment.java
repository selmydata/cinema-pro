package com.sonymobile.calibration.p004ui;

import android.R;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Insets;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.SurfaceTexture;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraDevice;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.CaptureRequest;
import android.hardware.camera2.CaptureResult;
import android.hardware.camera2.TotalCaptureResult;
import android.hardware.camera2.params.OutputConfiguration;
import android.hardware.camera2.params.SessionConfiguration;
import android.hardware.camera2.params.StreamConfigurationMap;
import android.hardware.display.DisplayManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.util.Range;
import android.util.Size;
import android.util.SizeF;
import android.util.SparseIntArray;
import android.view.Display;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.Surface;
import android.view.TextureView;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.view.WindowMetrics;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.app.ActivityCompat;
import androidx.fragment.app.DialogFragment;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import com.sonymobile.calibration.lib.C0962R;
import com.sonymobile.calibration.util.CameraServiceMonitor;
import com.sonymobile.calibration.util.SpiritLevelMonitor;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class SpiritLevelCalibrationFragment extends Fragment implements ActivityCompat.OnRequestPermissionsResultCallback, SpiritLevelMonitor.SpiritLevelListener {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private static final float DEFAULT_CALIBRATE_ANGLE = 0.0f;
    private static final int DEFAULT_PREVIEW_FPS = 30;
    public static final String EXTRA_CALIBRATION_OFFSET = "EXTRA_CALIBRATION_OFFSET";
    public static final String FRAGMENT_DIALOG = "dialog";
    private static final int MATRIX_SIZE = 9;
    private static final float MAX_CALIBRATE_ANGLE = 20.0f;
    private static final int MAX_PREVIEW_HEIGHT = 1080;
    private static final int MAX_PREVIEW_WIDTH = 1920;
    private static final float MIN_CALIBRATE_ANGLE = -20.0f;
    private static final float RATIO_FOUR_TO_THREE = 1.3333334f;
    private static final int STATE_PREVIEW = 0;
    private static final float SURFACE_FRAME_RATE = 60.0f;
    private static final int WAIT_TEXTUREVIEW_PREPARED_TIMEOUT_MILLIS = 1000;
    private ImageView mBack;
    private Handler mBackgroundHandler;
    private HandlerThread mBackgroundThread;
    private TextView mCalibrate;
    private CameraDevice mCameraDevice;
    private String mCameraId;
    private CameraManager mCameraManager;
    private CameraServiceMonitor mCameraServiceMonitor;
    private CameraCaptureSession mCaptureSession;
    private ViewGroup.LayoutParams mLpTextureView;
    private float[] mPoseRotation;
    private CaptureRequest mPreviewRequest;
    private CaptureRequest.Builder mPreviewRequestBuilder;
    private Size mPreviewSize;
    private TextView mReset;
    private int mSensorOrientation;
    private SpiritLevelMonitor mSpiritLevelMonitor;
    private int mTextureIndex;
    private AutoFitTextureView mTextureView;
    private static final SparseIntArray ORIENTATIONS = new SparseIntArray();
    private static float mCalibrateAngle = 0.0f;
    private volatile int mOrientation = 0;
    private ConfirmationDialog mDialog = null;
    private ConstraintLayout mLayoutMain = null;
    private CountDownLatch mLatch = null;
    private final Object mWaitLock = new Object();
    private SessionConfiguration configuration = null;
    private final TextureView.SurfaceTextureListener mSurfaceTextureListener = new TextureView.SurfaceTextureListener() { // from class: com.sonymobile.calibration.ui.SpiritLevelCalibrationFragment.1
        @Override // android.view.TextureView.SurfaceTextureListener
        public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
            return true;
        }

        @Override // android.view.TextureView.SurfaceTextureListener
        public void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
        }

        @Override // android.view.TextureView.SurfaceTextureListener
        public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i, int i2) {
            SpiritLevelCalibrationFragment.this.openCamera(i, i2);
        }

        @Override // android.view.TextureView.SurfaceTextureListener
        public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i, int i2) {
            SpiritLevelCalibrationFragment.this.configureTransform(i, i2);
            if ((SpiritLevelCalibrationFragment.this.mDialog == null || !SpiritLevelCalibrationFragment.this.mDialog.isDialogShowing()) && SpiritLevelCalibrationFragment.this.isTextureViewPrepared(i, i2)) {
                synchronized (SpiritLevelCalibrationFragment.this.mWaitLock) {
                    if (SpiritLevelCalibrationFragment.this.mLatch != null && SpiritLevelCalibrationFragment.this.mLatch.getCount() > 0) {
                        SpiritLevelCalibrationFragment.this.mLatch.countDown();
                    }
                }
            }
        }
    };
    private float mRollAngle = 0.0f;
    private PoseRotationListener mPoseRotationListener = null;
    private CameraCaptureSession.CaptureCallback mCaptureCallback = new CameraCaptureSession.CaptureCallback() { // from class: com.sonymobile.calibration.ui.SpiritLevelCalibrationFragment.2
        @Override // android.hardware.camera2.CameraCaptureSession.CaptureCallback
        public void onCaptureCompleted(CameraCaptureSession cameraCaptureSession, CaptureRequest captureRequest, TotalCaptureResult totalCaptureResult) {
            float[] fArr = (float[]) totalCaptureResult.get(CaptureResult.LENS_POSE_ROTATION);
            if (fArr == null || Arrays.equals(SpiritLevelCalibrationFragment.this.mPoseRotation, fArr)) {
                return;
            }
            SpiritLevelCalibrationFragment.this.mPoseRotation = fArr;
            if (SpiritLevelCalibrationFragment.this.mPoseRotationListener != null) {
                SpiritLevelCalibrationFragment.this.mPoseRotationListener.onPoseRotationChanged(SpiritLevelCalibrationFragment.this.mCameraManager, SpiritLevelCalibrationFragment.this.mPoseRotation, SpiritLevelCalibrationFragment.this.mCameraId);
            }
        }
    };
    private final CameraDevice.StateCallback mStateCallback = new CameraDevice.StateCallback() { // from class: com.sonymobile.calibration.ui.SpiritLevelCalibrationFragment.3
        @Override // android.hardware.camera2.CameraDevice.StateCallback
        public void onOpened(CameraDevice cameraDevice) {
            SpiritLevelCalibrationFragment.this.mCameraDevice = cameraDevice;
            if (SpiritLevelCalibrationFragment.this.mTextureView != null) {
                SpiritLevelCalibrationFragment spiritLevelCalibrationFragment = SpiritLevelCalibrationFragment.this;
                if (!spiritLevelCalibrationFragment.isTextureViewPrepared(spiritLevelCalibrationFragment.mTextureView.getWidth(), SpiritLevelCalibrationFragment.this.mTextureView.getHeight())) {
                    synchronized (SpiritLevelCalibrationFragment.this.mWaitLock) {
                        SpiritLevelCalibrationFragment.this.mLatch = new CountDownLatch(1);
                    }
                    try {
                        SpiritLevelCalibrationFragment.this.mLatch.await(1000L, TimeUnit.MILLISECONDS);
                    } catch (InterruptedException unused) {
                    }
                    synchronized (SpiritLevelCalibrationFragment.this.mWaitLock) {
                        SpiritLevelCalibrationFragment.this.mLatch = null;
                    }
                }
                SpiritLevelCalibrationFragment.this.createCameraPreviewSession();
            }
        }

        @Override // android.hardware.camera2.CameraDevice.StateCallback
        public void onDisconnected(CameraDevice cameraDevice) {
            cameraDevice.close();
            SpiritLevelCalibrationFragment.this.mCameraDevice = null;
        }

        @Override // android.hardware.camera2.CameraDevice.StateCallback
        public void onError(CameraDevice cameraDevice, int i) {
            cameraDevice.close();
            SpiritLevelCalibrationFragment.this.mCameraDevice = null;
            ErrorDialog.newInstance(SpiritLevelCalibrationFragment.this.getString(C0962R.string.cinema_rec_error_dialog_not_available_txt), false).show(SpiritLevelCalibrationFragment.this.getChildFragmentManager(), SpiritLevelCalibrationFragment.FRAGMENT_DIALOG);
        }
    };
    private View.OnClickListener mOnClickListener = new View.OnClickListener() { // from class: com.sonymobile.calibration.ui.SpiritLevelCalibrationFragment.4
        /* JADX WARN: Code duplicated, block: B:13:0x0020  */
        /* JADX WARN: Code duplicated, block: B:15:0x002a  */
        /* JADX WARN: Code duplicated, block: B:16:0x002e  */
        /* JADX WARN: Code duplicated, block: B:18:0x0038  */
        /* JADX WARN: Code duplicated, block: B:19:0x003c  */
        /* JADX WARN: Code duplicated, block: B:20:0x0046  */
        /* JADX WARN: Code duplicated, block: B:22:0x0050  */
        /* JADX WARN: Code duplicated, block: B:23:0x0054  */
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (view.getId() == C0962R.id.calibrate) {
                int i = SpiritLevelCalibrationFragment.this.mOrientation;
                if (i == 1) {
                    if (SpiritLevelCalibrationFragment.this.mRollAngle > 0.0f) {
                        float unused = SpiritLevelCalibrationFragment.mCalibrateAngle = SpiritLevelCalibrationFragment.MIN_CALIBRATE_ANGLE;
                    } else {
                        float unused2 = SpiritLevelCalibrationFragment.mCalibrateAngle = SpiritLevelCalibrationFragment.MAX_CALIBRATE_ANGLE;
                    }
                } else if (i == 2) {
                    if (SpiritLevelCalibrationFragment.this.mRollAngle > SpiritLevelCalibrationFragment.MAX_CALIBRATE_ANGLE) {
                        float unused3 = SpiritLevelCalibrationFragment.mCalibrateAngle = SpiritLevelCalibrationFragment.MAX_CALIBRATE_ANGLE;
                    } else if (SpiritLevelCalibrationFragment.this.mRollAngle < SpiritLevelCalibrationFragment.MIN_CALIBRATE_ANGLE) {
                        float unused4 = SpiritLevelCalibrationFragment.mCalibrateAngle = SpiritLevelCalibrationFragment.MIN_CALIBRATE_ANGLE;
                    } else {
                        float unused5 = SpiritLevelCalibrationFragment.mCalibrateAngle = SpiritLevelCalibrationFragment.this.mRollAngle;
                    }
                } else if (i != 3) {
                    if (i == 4) {
                        if (SpiritLevelCalibrationFragment.this.mRollAngle > SpiritLevelCalibrationFragment.MAX_CALIBRATE_ANGLE) {
                            float unused6 = SpiritLevelCalibrationFragment.mCalibrateAngle = SpiritLevelCalibrationFragment.MAX_CALIBRATE_ANGLE;
                        } else if (SpiritLevelCalibrationFragment.this.mRollAngle < SpiritLevelCalibrationFragment.MIN_CALIBRATE_ANGLE) {
                            float unused7 = SpiritLevelCalibrationFragment.mCalibrateAngle = SpiritLevelCalibrationFragment.MIN_CALIBRATE_ANGLE;
                        } else {
                            float unused8 = SpiritLevelCalibrationFragment.mCalibrateAngle = SpiritLevelCalibrationFragment.this.mRollAngle;
                        }
                    }
                } else if (SpiritLevelCalibrationFragment.this.mRollAngle > 0.0f) {
                    float unused9 = SpiritLevelCalibrationFragment.mCalibrateAngle = SpiritLevelCalibrationFragment.MIN_CALIBRATE_ANGLE;
                } else {
                    float unused10 = SpiritLevelCalibrationFragment.mCalibrateAngle = SpiritLevelCalibrationFragment.MAX_CALIBRATE_ANGLE;
                }
                SpiritLevelCalibrationFragment spiritLevelCalibrationFragment = SpiritLevelCalibrationFragment.this;
                spiritLevelCalibrationFragment.showConfirmDialog(spiritLevelCalibrationFragment.getString(C0962R.string.cinema_rec_feedback_calibration_txt));
                return;
            }
            if (view.getId() == C0962R.id.reset) {
                float unused11 = SpiritLevelCalibrationFragment.mCalibrateAngle = 0.0f;
                SpiritLevelCalibrationFragment spiritLevelCalibrationFragment2 = SpiritLevelCalibrationFragment.this;
                spiritLevelCalibrationFragment2.showConfirmDialog(spiritLevelCalibrationFragment2.getString(C0962R.string.cinema_rec_feedback_return_default_txt));
            } else if (view.getId() == C0962R.id.back) {
                FragmentActivity activity = SpiritLevelCalibrationFragment.this.getActivity();
                SpiritLevelCalibrationFragment.this.getActivity();
                activity.setResult(0);
                SpiritLevelCalibrationFragment.this.getActivity().finish();
            }
        }
    };
    private final Runnable mDelayedRunnable = new Runnable() { // from class: com.sonymobile.calibration.ui.SpiritLevelCalibrationFragment.5
        @Override // java.lang.Runnable
        public void run() {
            try {
                SpiritLevelCalibrationFragment.this.mCameraManager.openCamera(SpiritLevelCalibrationFragment.this.mCameraId, SpiritLevelCalibrationFragment.this.mStateCallback, SpiritLevelCalibrationFragment.this.mBackgroundHandler);
            } catch (CameraAccessException e) {
                e.printStackTrace();
            } catch (SecurityException e2) {
                e2.printStackTrace();
                SpiritLevelCalibrationFragment.this.getActivity().finish();
            }
        }
    };
    private final Runnable mErrorRunnable = new Runnable() { // from class: com.sonymobile.calibration.ui.SpiritLevelCalibrationFragment.6
        @Override // java.lang.Runnable
        public void run() {
            ErrorDialog.newInstance(SpiritLevelCalibrationFragment.this.getString(C0962R.string.cinema_rec_error_dialog_not_available_txt), false).show(SpiritLevelCalibrationFragment.this.getChildFragmentManager(), SpiritLevelCalibrationFragment.FRAGMENT_DIALOG);
        }
    };
    private final Runnable mCloseCameraRunnable = new Runnable() { // from class: com.sonymobile.calibration.ui.SpiritLevelCalibrationFragment.7
        @Override // java.lang.Runnable
        public void run() {
            SpiritLevelCalibrationFragment.this.closeCamera();
        }
    };

    public interface PoseRotationListener {
        void onPoseRotationChanged(CameraManager cameraManager, float[] fArr, String str);
    }

    public class CameraAccessor {
        public CameraAccessor() {
        }

        public void setPoseRotationListener(PoseRotationListener poseRotationListener) {
            SpiritLevelCalibrationFragment.this.mPoseRotationListener = poseRotationListener;
        }
    }

    private static Size chooseOptimalSize(Size[] sizeArr, int i, int i2, int i3, int i4, Size size) {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        int width = size.getWidth();
        int height = size.getHeight();
        for (Size size2 : sizeArr) {
            if (size2.getWidth() <= i3 && size2.getHeight() <= i4 && size2.getHeight() == (size2.getWidth() * height) / width) {
                if (size2.getWidth() >= i && size2.getHeight() >= i2) {
                    arrayList.add(size2);
                } else {
                    arrayList2.add(size2);
                }
            }
        }
        if (arrayList.size() > 0) {
            return (Size) Collections.min(arrayList, new CompareSizesByArea());
        }
        if (arrayList2.size() > 0) {
            return (Size) Collections.max(arrayList2, new CompareSizesByArea());
        }
        return sizeArr[0];
    }

    public static SpiritLevelCalibrationFragment newInstance() {
        return new SpiritLevelCalibrationFragment();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(C0962R.layout.fragment_calibration_main, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        this.mTextureView = (AutoFitTextureView) view.findViewById(C0962R.id.texture);
        this.mLayoutMain = (ConstraintLayout) view.findViewById(C0962R.id.calibration_main);
        TextView textView = (TextView) view.findViewById(C0962R.id.calibrate);
        this.mCalibrate = textView;
        textView.setOnClickListener(this.mOnClickListener);
        TextView textView2 = (TextView) view.findViewById(C0962R.id.reset);
        this.mReset = textView2;
        textView2.setOnClickListener(this.mOnClickListener);
        ImageView imageView = (ImageView) view.findViewById(C0962R.id.back);
        this.mBack = imageView;
        imageView.setOnClickListener(this.mOnClickListener);
        this.mSpiritLevelMonitor = SpiritLevelMonitor.getInstance(getActivity());
        this.mCameraManager = (CameraManager) getActivity().getSystemService("camera");
        ArrayList arrayList = new ArrayList();
        try {
            for (String str : this.mCameraManager.getCameraIdList()) {
                Integer num = (Integer) this.mCameraManager.getCameraCharacteristics(str).get(CameraCharacteristics.LENS_FACING);
                if (num == null || num.intValue() != 2) {
                    arrayList.add(str);
                }
            }
        } catch (CameraAccessException e) {
            e.printStackTrace();
        }
        CameraServiceMonitor cameraServiceMonitor = new CameraServiceMonitor(this.mBackgroundHandler, arrayList);
        this.mCameraServiceMonitor = cameraServiceMonitor;
        this.mCameraManager.registerAvailabilityCallback(cameraServiceMonitor, this.mBackgroundHandler);
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        AutoFitTextureView autoFitTextureView;
        if (this.mLayoutMain != null && (autoFitTextureView = this.mTextureView) != null && autoFitTextureView.getParent() == null) {
            this.mLayoutMain.addView(this.mTextureView, this.mTextureIndex, this.mLpTextureView);
            this.mLayoutMain.setVisibility(0);
        }
        super.onResume();
        startBackgroundThread();
        this.mTextureView.setSurfaceTextureListener(this.mSurfaceTextureListener);
        this.mSpiritLevelMonitor.setCameraAccessor(new CameraAccessor());
        this.mSpiritLevelMonitor.registerSpiritLevelListener(this);
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        ConstraintLayout constraintLayout = this.mLayoutMain;
        if (constraintLayout != null && this.mTextureView != null) {
            constraintLayout.setVisibility(4);
            this.mLpTextureView = this.mTextureView.getLayoutParams();
            this.mTextureIndex = ((ViewGroup) this.mTextureView.getParent()).indexOfChild(this.mTextureView);
            this.mLayoutMain.removeView(this.mTextureView);
        }
        closeCamera();
        stopBackgroundThread();
        this.mSpiritLevelMonitor.setCameraAccessor(null);
        this.mSpiritLevelMonitor.unregisterSpiritLevelListener(this);
        super.onPause();
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroy() {
        super.onDestroy();
        if (this.mDialog != null) {
            this.mDialog = null;
        }
        this.mCameraManager.unregisterAvailabilityCallback(this.mCameraServiceMonitor);
        this.mCameraServiceMonitor = null;
    }

    /* JADX WARN: Code duplicated, block: B:44:0x00df  */
    /* JADX WARN: Code duplicated, block: B:48:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:53:0x00ef  */
    private void setUpCameraOutputs(int i, int i2) {
        StreamConfigurationMap streamConfigurationMap;
        int i3;
        int i4;
        FragmentActivity activity = getActivity();
        try {
            for (String str : this.mCameraManager.getCameraIdList()) {
                CameraCharacteristics cameraCharacteristics = this.mCameraManager.getCameraCharacteristics(str);
                Integer num = (Integer) cameraCharacteristics.get(CameraCharacteristics.LENS_FACING);
                if (num == null || num.intValue() != 0) {
                    boolean z = true;
                    if (cameraCharacteristics.getPhysicalCameraIds().size() <= 1 && (streamConfigurationMap = (StreamConfigurationMap) cameraCharacteristics.get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP)) != null) {
                        int[] iArr = (int[]) cameraCharacteristics.get(CameraCharacteristics.REQUEST_AVAILABLE_CAPABILITIES);
                        if (iArr != null) {
                            boolean z2 = false;
                            boolean z3 = false;
                            for (int i5 : iArr) {
                                if (i5 == 12) {
                                    z2 = true;
                                } else if (i5 == 0) {
                                    z3 = true;
                                }
                            }
                            if (z2 || !z3) {
                            }
                        }
                        SizeF sizeF = (SizeF) cameraCharacteristics.get(CameraCharacteristics.SENSOR_INFO_PHYSICAL_SIZE);
                        float f = -1.0f;
                        for (float f2 : (float[]) cameraCharacteristics.get(CameraCharacteristics.LENS_INFO_AVAILABLE_FOCAL_LENGTHS)) {
                            if (f < 0.0f || Float.compare(f, f2) > 0) {
                                f = f2;
                            }
                        }
                        Math.pow(Math.pow(sizeF.getWidth(), 2.0d) + Math.pow(sizeF.getHeight(), 2.0d), 0.5d);
                        this.mCameraId = str;
                        Size size = (Size) Collections.max(Arrays.asList(streamConfigurationMap.getOutputSizes(256)), new CompareSizesByArea());
                        int rotation = activity.getDisplay().getRotation();
                        int iIntValue = ((Integer) cameraCharacteristics.get(CameraCharacteristics.SENSOR_ORIENTATION)).intValue();
                        this.mSensorOrientation = iIntValue;
                        if (rotation == 0) {
                            if (iIntValue != 90 && iIntValue != 270) {
                                z = false;
                            }
                        } else if (rotation != 1) {
                            if (rotation != 2) {
                                if (rotation == 3) {
                                    if (iIntValue != 0) {
                                    }
                                }
                            } else if (iIntValue != 90) {
                            }
                            z = false;
                        } else if (iIntValue != 0 && iIntValue != 180) {
                            z = false;
                        }
                        Rect displayRectSize = getDisplayRectSize(activity);
                        int iWidth = displayRectSize.width();
                        int iHeight = displayRectSize.height();
                        if (z) {
                            iWidth = displayRectSize.height();
                            iHeight = displayRectSize.width();
                            i4 = i;
                            i3 = i2;
                        } else {
                            i3 = i;
                            i4 = i2;
                        }
                        this.mPreviewSize = chooseOptimalSize(streamConfigurationMap.getOutputSizes(SurfaceTexture.class), i3, i4, iWidth > MAX_PREVIEW_WIDTH ? MAX_PREVIEW_WIDTH : iWidth, iHeight > MAX_PREVIEW_HEIGHT ? MAX_PREVIEW_HEIGHT : iHeight, size);
                        if (getResources().getConfiguration().orientation == 2) {
                            this.mTextureView.setAspectRatio(this.mPreviewSize.getWidth(), this.mPreviewSize.getHeight());
                            return;
                        } else {
                            this.mTextureView.setAspectRatio(this.mPreviewSize.getHeight(), this.mPreviewSize.getWidth());
                            return;
                        }
                    }
                }
            }
        } catch (CameraAccessException e) {
            e.printStackTrace();
        } catch (NullPointerException e2) {
            e2.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openCamera(int i, int i2) {
        ConfirmationDialog confirmationDialog = this.mDialog;
        if (confirmationDialog == null || !confirmationDialog.isDialogShowing()) {
            setUpCameraOutputs(i, i2);
            configureTransform(i, i2);
            if (this.mCameraServiceMonitor.isCameraAvailable()) {
                try {
                    this.mCameraManager.openCamera(this.mCameraId, this.mStateCallback, this.mBackgroundHandler);
                    return;
                } catch (CameraAccessException e) {
                    e.printStackTrace();
                    return;
                } catch (SecurityException e2) {
                    e2.printStackTrace();
                    getActivity().finish();
                    return;
                }
            }
            this.mCameraServiceMonitor.runAfterCameraAvailable(this.mDelayedRunnable);
            this.mCameraServiceMonitor.setErrorRunnable(this.mErrorRunnable);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeCamera() {
        CameraServiceMonitor cameraServiceMonitor = this.mCameraServiceMonitor;
        if (cameraServiceMonitor != null) {
            cameraServiceMonitor.cancelDelayedRunnable();
        }
        CameraCaptureSession cameraCaptureSession = this.mCaptureSession;
        if (cameraCaptureSession != null) {
            cameraCaptureSession.close();
            this.mCaptureSession = null;
        }
        CameraDevice cameraDevice = this.mCameraDevice;
        if (cameraDevice != null) {
            cameraDevice.close();
            this.mCameraDevice = null;
        }
    }

    private void startBackgroundThread() {
        HandlerThread handlerThread = new HandlerThread("CameraBackground");
        this.mBackgroundThread = handlerThread;
        handlerThread.start();
        this.mBackgroundHandler = new Handler(this.mBackgroundThread.getLooper());
    }

    private void stopBackgroundThread() {
        this.mBackgroundThread.quitSafely();
        try {
            this.mBackgroundThread.join();
            this.mBackgroundThread = null;
            this.mBackgroundHandler = null;
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void createCameraPreviewSession() {
        try {
            SurfaceTexture surfaceTexture = this.mTextureView.getSurfaceTexture();
            surfaceTexture.setDefaultBufferSize(this.mPreviewSize.getWidth(), this.mPreviewSize.getHeight());
            Surface surface = new Surface(surfaceTexture);
            setSurfaceFrameRate(surface);
            CaptureRequest.Builder builderCreateCaptureRequest = this.mCameraDevice.createCaptureRequest(1);
            this.mPreviewRequestBuilder = builderCreateCaptureRequest;
            builderCreateCaptureRequest.addTarget(surface);
            this.mPreviewRequestBuilder.set(CaptureRequest.CONTROL_AF_MODE, 4);
            this.mPreviewRequestBuilder.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, getFpsRange(30));
            this.mPreviewRequest = this.mPreviewRequestBuilder.build();
            ArrayList arrayList = new ArrayList();
            arrayList.add(new OutputConfiguration(surface));
            SessionConfiguration sessionConfiguration = new SessionConfiguration(0, arrayList, ThreadUtil.buildExecutor(getActivity(), "CameraCaptureSessionCallback"), new CameraCaptureSession.StateCallback() { // from class: com.sonymobile.calibration.ui.SpiritLevelCalibrationFragment.8
                @Override // android.hardware.camera2.CameraCaptureSession.StateCallback
                public void onConfigureFailed(CameraCaptureSession cameraCaptureSession) {
                }

                @Override // android.hardware.camera2.CameraCaptureSession.StateCallback
                public void onConfigured(CameraCaptureSession cameraCaptureSession) {
                    if (SpiritLevelCalibrationFragment.this.mCameraDevice == null) {
                        return;
                    }
                    SpiritLevelCalibrationFragment.this.mCaptureSession = cameraCaptureSession;
                    try {
                        SpiritLevelCalibrationFragment.this.mCaptureSession.setRepeatingRequest(SpiritLevelCalibrationFragment.this.mPreviewRequest, SpiritLevelCalibrationFragment.this.mCaptureCallback, SpiritLevelCalibrationFragment.this.mBackgroundHandler);
                    } catch (CameraAccessException e) {
                        e.printStackTrace();
                    }
                }
            });
            this.configuration = sessionConfiguration;
            sessionConfiguration.setSessionParameters(this.mPreviewRequest);
            this.mCameraDevice.createCaptureSession(this.configuration);
        } catch (CameraAccessException e) {
            e.printStackTrace();
        } catch (IllegalArgumentException e2) {
            e2.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void configureTransform(int i, int i2) {
        FragmentActivity activity = getActivity();
        if (this.mTextureView == null || this.mPreviewSize == null || activity == null) {
            return;
        }
        int rotation = activity.getDisplay().getRotation();
        Matrix matrix = new Matrix();
        float f = i;
        float f2 = i2;
        RectF rectF = new RectF(0.0f, 0.0f, f, f2);
        RectF rectF2 = new RectF(0.0f, 0.0f, this.mPreviewSize.getHeight(), this.mPreviewSize.getWidth());
        float fCenterX = rectF.centerX();
        float fCenterY = rectF.centerY();
        if (1 == rotation || 3 == rotation) {
            rectF2.offset(fCenterX - rectF2.centerX(), fCenterY - rectF2.centerY());
            matrix.setRectToRect(rectF, rectF2, Matrix.ScaleToFit.FILL);
            float fMax = Math.max(f2 / this.mPreviewSize.getHeight(), f / this.mPreviewSize.getWidth());
            matrix.postScale(fMax, fMax, fCenterX, fCenterY);
            matrix.postRotate((rotation - 2) * 90, fCenterX, fCenterY);
        } else if (2 == rotation) {
            matrix.postRotate(180.0f, fCenterX, fCenterY);
        }
        this.mTextureView.setTransform(matrix);
    }

    static class CompareSizesByArea implements Comparator<Size> {
        CompareSizesByArea() {
        }

        @Override // java.util.Comparator
        public int compare(Size size, Size size2) {
            return Long.signum((((long) size.getWidth()) * ((long) size.getHeight())) - (((long) size2.getWidth()) * ((long) size2.getHeight())));
        }
    }

    public static class ErrorDialog extends DialogFragment {
        private static final String ARG_FINISHAPPLICATION = "finishapplication";
        private static final String ARG_MESSAGE = "message";

        public static ErrorDialog newInstance(String str, boolean z) {
            ErrorDialog errorDialog = new ErrorDialog();
            Bundle bundle = new Bundle();
            bundle.putString(ARG_MESSAGE, str);
            bundle.putBoolean(ARG_FINISHAPPLICATION, z);
            errorDialog.setArguments(bundle);
            return errorDialog;
        }

        @Override // androidx.fragment.app.DialogFragment
        public Dialog onCreateDialog(Bundle bundle) {
            final FragmentActivity activity = getActivity();
            final boolean z = getArguments().getBoolean(ARG_FINISHAPPLICATION);
            return new AlertDialog.Builder(activity).setMessage(getArguments().getString(ARG_MESSAGE)).setPositiveButton(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.sonymobile.calibration.ui.SpiritLevelCalibrationFragment.ErrorDialog.1
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    if (z) {
                        activity.finishAffinity();
                    } else {
                        activity.finish();
                    }
                }
            }).create();
        }
    }

    @Override // com.sonymobile.calibration.util.SpiritLevelMonitor.SpiritLevelListener
    public void onSpiritLevelChanged(int i, float f, float f2) {
        this.mOrientation = i;
        this.mRollAngle = f2;
    }

    public static class ConfirmationDialog extends DialogFragment {
        private static final String ARG_MESSAGE = "message";

        public static ConfirmationDialog newInstance(String str) {
            ConfirmationDialog confirmationDialog = new ConfirmationDialog();
            Bundle bundle = new Bundle();
            bundle.putString(ARG_MESSAGE, str);
            confirmationDialog.setArguments(bundle);
            confirmationDialog.setCancelable(false);
            return confirmationDialog;
        }

        @Override // androidx.fragment.app.DialogFragment
        public Dialog onCreateDialog(Bundle bundle) {
            AlertDialog alertDialogCreate = new AlertDialog.Builder(getActivity()).setMessage(getArguments().getString(ARG_MESSAGE)).setPositiveButton(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.sonymobile.calibration.ui.SpiritLevelCalibrationFragment.ConfirmationDialog.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    Intent intent = new Intent();
                    intent.putExtra(SpiritLevelCalibrationFragment.EXTRA_CALIBRATION_OFFSET, SpiritLevelCalibrationFragment.mCalibrateAngle);
                    FragmentActivity activity = ConfirmationDialog.this.getActivity();
                    ConfirmationDialog.this.getActivity();
                    activity.setResult(-1, intent);
                    ConfirmationDialog.this.getActivity().finish();
                }
            }).setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: com.sonymobile.calibration.ui.SpiritLevelCalibrationFragment.ConfirmationDialog.1
                @Override // android.content.DialogInterface.OnKeyListener
                public boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
                    if (i == 4 && keyEvent.getAction() == 1) {
                        Intent intent = new Intent();
                        intent.putExtra(SpiritLevelCalibrationFragment.EXTRA_CALIBRATION_OFFSET, SpiritLevelCalibrationFragment.mCalibrateAngle);
                        FragmentActivity activity = ConfirmationDialog.this.getActivity();
                        ConfirmationDialog.this.getActivity();
                        activity.setResult(-1, intent);
                        ConfirmationDialog.this.getActivity().finish();
                    }
                    return SpiritLevelCalibrationActivity.isIgnoreKey(i);
                }
            }).create();
            Window window = alertDialogCreate.getWindow();
            window.getAttributes().setFitInsetsTypes(0);
            WindowInsetsController windowInsetsController = window.getDecorView().getWindowInsetsController();
            if (windowInsetsController != null) {
                windowInsetsController.hide(WindowInsets.Type.statusBars());
                windowInsetsController.setSystemBarsBehavior(2);
            }
            return alertDialogCreate;
        }

        public boolean isDialogShowing() {
            Dialog dialog = getDialog();
            if (dialog != null) {
                return dialog.isShowing();
            }
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showConfirmDialog(String str) {
        ConfirmationDialog confirmationDialogNewInstance = ConfirmationDialog.newInstance(str);
        this.mDialog = confirmationDialogNewInstance;
        confirmationDialogNewInstance.showNow(getChildFragmentManager(), FRAGMENT_DIALOG);
        this.mBackgroundHandler.post(this.mCloseCameraRunnable);
    }

    private Range<Integer> getFpsRange(int i) {
        return new Range<>(Integer.valueOf(i), Integer.valueOf(i));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isTextureViewPrepared(int i, int i2) {
        int height = getActivity().getDisplay().getHeight();
        return i == ((int) (((float) height) * RATIO_FOUR_TO_THREE)) && i2 == height;
    }

    private static Rect getDisplayRectSize(Context context) {
        WindowMetrics currentWindowMetrics = ((WindowManager) context.getSystemService("window")).getCurrentWindowMetrics();
        Insets insetsIgnoringVisibility = currentWindowMetrics.getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.navigationBars() | WindowInsets.Type.displayCutout());
        int i = insetsIgnoringVisibility.right + insetsIgnoringVisibility.left;
        int i2 = insetsIgnoringVisibility.top + insetsIgnoringVisibility.bottom;
        Rect bounds = currentWindowMetrics.getBounds();
        return new Rect(0, 0, bounds.width() - i, bounds.height() - i2);
    }

    private void setSurfaceFrameRate(Surface surface) {
        Float f;
        Display.Mode[] supportedModes = ((DisplayManager) getContext().getSystemService("display")).getDisplay(0).getSupportedModes();
        if (supportedModes.length > 0) {
            ArrayList arrayList = new ArrayList();
            for (Display.Mode mode : supportedModes) {
                arrayList.add(Float.valueOf(mode.getRefreshRate()));
            }
            Collections.sort(arrayList);
            Iterator it = arrayList.iterator();
            do {
                if (!it.hasNext()) {
                    f = null;
                    break;
                }
                f = (Float) it.next();
            } while (f.floatValue() <= SURFACE_FRAME_RATE);
            if (f == null) {
                f = (Float) arrayList.get(arrayList.size() - 1);
            }
            surface.setFrameRate(f.floatValue(), 1);
        }
    }
}

package com.sonymobile.calibration.util;

import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraManager;
import android.os.Handler;
import android.os.HandlerThread;
import com.sonymobile.calibration.p004ui.SpiritLevelCalibrationFragment;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class SpiritLevelMonitor {
    public static final int ROTATION_0 = 1;
    public static final int ROTATION_180 = 3;
    public static final int ROTATION_270 = 4;
    public static final int ROTATION_90 = 2;
    public static final int ROTATION_UNKNOWN = 0;
    private static SpiritLevelMonitor sInstance;
    private SpiritLevelCalibrationFragment.CameraAccessor mCameraAccessor;
    private HandlerThread mHandlerThread;
    private final SensorManager mSensorManager;
    private final List<SpiritLevelListener> mSpiritLevelListeners = new CopyOnWriteArrayList();
    private final AtomicBoolean mIsMonitoring = new AtomicBoolean();
    private float mPoseRotationRoll = 0.0f;
    private SensorEventListener mSensorEventListener = new SensorEventListenerImpl() { // from class: com.sonymobile.calibration.util.SpiritLevelMonitor.1
        @Override // com.sonymobile.calibration.util.SpiritLevelMonitor.SensorEventListenerImpl
        protected void notifySpiritLevelChanged(int i, float f, float f2) {
            Iterator it = SpiritLevelMonitor.this.mSpiritLevelListeners.iterator();
            while (it.hasNext()) {
                ((SpiritLevelListener) it.next()).onSpiritLevelChanged(i, f, f2);
            }
        }
    };
    private PoseRotationListenerImpl mPoseRotationListener = new PoseRotationListenerImpl();

    public interface SpiritLevelListener {
        void onSpiritLevelChanged(int i, float f, float f2);
    }

    private class PoseRotationListenerImpl implements SpiritLevelCalibrationFragment.PoseRotationListener {
        private PoseRotationListenerImpl() {
        }

        @Override // com.sonymobile.calibration.ui.SpiritLevelCalibrationFragment.PoseRotationListener
        public void onPoseRotationChanged(CameraManager cameraManager, float[] fArr, String str) {
            if (fArr != null) {
                float cameraOrientation = SpiritLevelMonitor.this.getCameraOrientation(cameraManager, str);
                float f = fArr[3];
                float f2 = fArr[2];
                float f3 = fArr[0];
                float f4 = fArr[1];
                float fAtan = (float) ((Math.atan((((f * f2) + (f3 * f4)) * 2.0f) / ((((f * f) + (f3 * f3)) - (f4 * f4)) - (f2 * f2))) * 180.0d) / 3.141592653589793d);
                if (fAtan >= 0.0f) {
                    SpiritLevelMonitor.this.updatePoseRotationRoll(Float.valueOf(fAtan - cameraOrientation));
                } else {
                    SpiritLevelMonitor.this.updatePoseRotationRoll(Float.valueOf(fAtan + cameraOrientation));
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void updatePoseRotationRoll(Float f) {
        this.mPoseRotationRoll = f.floatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized Float getPoseRotationRoll() {
        return Float.valueOf(this.mPoseRotationRoll);
    }

    public void setCameraAccessor(SpiritLevelCalibrationFragment.CameraAccessor cameraAccessor) {
        this.mCameraAccessor = cameraAccessor;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getCameraOrientation(CameraManager cameraManager, String str) {
        try {
            return ((Integer) cameraManager.getCameraCharacteristics(str).get(CameraCharacteristics.SENSOR_ORIENTATION)).intValue();
        } catch (CameraAccessException | IllegalArgumentException e) {
            e.printStackTrace();
            return 0;
        }
    }

    public static synchronized SpiritLevelMonitor getInstance(Context context) {
        if (sInstance == null) {
            sInstance = new SpiritLevelMonitor(context);
        }
        return sInstance;
    }

    private SpiritLevelMonitor(Context context) {
        this.mSensorManager = (SensorManager) context.getSystemService("sensor");
    }

    public void registerSpiritLevelListener(SpiritLevelListener spiritLevelListener) {
        if (!this.mSpiritLevelListeners.contains(spiritLevelListener)) {
            this.mSpiritLevelListeners.add(spiritLevelListener);
        }
        updateMonitoring();
    }

    public void unregisterSpiritLevelListener(SpiritLevelListener spiritLevelListener) {
        this.mSpiritLevelListeners.remove(spiritLevelListener);
        updateMonitoring();
    }

    private void updateMonitoring() {
        if (!this.mSpiritLevelListeners.isEmpty()) {
            startMonitoring();
        } else {
            stopMonitoring();
        }
    }

    private void startMonitoring() {
        if (this.mIsMonitoring.get()) {
            return;
        }
        HandlerThread handlerThread = new HandlerThread("SpiritLevelMonitor");
        this.mHandlerThread = handlerThread;
        handlerThread.start();
        Handler handler = new Handler(this.mHandlerThread.getLooper());
        SensorManager sensorManager = this.mSensorManager;
        sensorManager.registerListener(this.mSensorEventListener, sensorManager.getDefaultSensor(1), 2, handler);
        this.mIsMonitoring.set(true);
        SpiritLevelCalibrationFragment.CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor != null) {
            cameraAccessor.setPoseRotationListener(this.mPoseRotationListener);
        }
    }

    private void stopMonitoring() {
        if (this.mIsMonitoring.get()) {
            this.mHandlerThread.quit();
            this.mHandlerThread = null;
            this.mSensorManager.unregisterListener(this.mSensorEventListener);
            this.mIsMonitoring.set(false);
            SpiritLevelCalibrationFragment.CameraAccessor cameraAccessor = this.mCameraAccessor;
            if (cameraAccessor != null) {
                cameraAccessor.setPoseRotationListener(null);
            }
        }
    }

    private static abstract class SensorEventListenerImpl implements SensorEventListener {
        private static final int AXIS_NUM = 3;
        private static final int MATRIX_SIZE = 9;
        private static final double _45_DEGREES_RAD = Math.toRadians(45.0d);
        private static final double _135_DEGREES_RAD = Math.toRadians(135.0d);
        private static final double PITCH_ROTATION_RANGE_RAD = Math.toRadians(45.0d);
        private static final double ROLL_ROTATION_RANGE_RAD = Math.toRadians(52.0d);
        private final float[] mRotationMatrix = new float[9];
        private final float[] mTempRotationMatrix = new float[9];
        private final float[] mRotationAngle = new float[3];
        private int mOrientation = 0;
        private final float[] mGravity = {0.0f, 0.0f, 9.80665f};
        private double[] mAngle = new double[3];
        private final float LOW_PASS_ALPHA = 0.8f;

        protected abstract void notifySpiritLevelChanged(int i, float f, float f2);

        @Override // android.hardware.SensorEventListener
        public void onAccuracyChanged(Sensor sensor, int i) {
        }

        public SensorEventListenerImpl() {
            for (int i = 0; i < 9; i++) {
                this.mRotationMatrix[i] = 0.0f;
                this.mTempRotationMatrix[i] = 0.0f;
            }
        }

        @Override // android.hardware.SensorEventListener
        public void onSensorChanged(SensorEvent sensorEvent) {
            if (sensorEvent.sensor.getType() == 1) {
                float[] fArr = this.mGravity;
                fArr[0] = (fArr[0] * 0.8f) + (sensorEvent.values[0] * 0.19999999f);
                float[] fArr2 = this.mGravity;
                fArr2[1] = (fArr2[1] * 0.8f) + (sensorEvent.values[1] * 0.19999999f);
                float[] fArr3 = this.mGravity;
                fArr3[2] = (fArr3[2] * 0.8f) + (sensorEvent.values[2] * 0.19999999f);
                double[] dArr = this.mAngle;
                float[] fArr4 = this.mGravity;
                dArr[0] = -Math.atan2(fArr4[1], fArr4[2]);
                double[] dArr2 = this.mAngle;
                float[] fArr5 = this.mGravity;
                dArr2[1] = -Math.atan2(-fArr5[0], Math.sqrt(Math.pow(fArr5[1], 2.0d) + Math.pow(this.mGravity[2], 2.0d)));
                double[] dArr3 = this.mAngle;
                dArr3[2] = 0.0d;
                this.mRotationMatrix[0] = (float) Math.cos(dArr3[1]);
                this.mRotationMatrix[1] = (float) (Math.sin(this.mAngle[0]) * Math.sin(this.mAngle[1]));
                this.mRotationMatrix[2] = (float) ((-Math.sin(this.mAngle[1])) * Math.cos(this.mAngle[0]));
                float[] fArr6 = this.mRotationMatrix;
                fArr6[3] = 0.0f;
                fArr6[4] = (float) Math.cos(this.mAngle[0]);
                this.mRotationMatrix[5] = (float) Math.sin(this.mAngle[0]);
                this.mRotationMatrix[6] = (float) Math.sin(this.mAngle[1]);
                this.mRotationMatrix[7] = (float) ((-Math.sin(this.mAngle[0])) * Math.cos(this.mAngle[1]));
                this.mRotationMatrix[8] = (float) (Math.cos(this.mAngle[0]) * Math.cos(this.mAngle[1]));
            }
            int orientation = getOrientation(this.mOrientation, this.mRotationMatrix, this.mRotationAngle);
            this.mOrientation = orientation;
            float[] fArr7 = this.mRotationAngle;
            float f = fArr7[1];
            double d = f;
            double d2 = PITCH_ROTATION_RANGE_RAD;
            boolean z = d <= d2 && ((double) f) >= (-d2);
            float f2 = fArr7[2];
            double d3 = f2;
            double d4 = ROLL_ROTATION_RANGE_RAD;
            boolean z2 = d3 > d4 || ((double) f2) < (-d4);
            if (!z || !z2) {
                notifySpiritLevelChanged(orientation, (float) Math.toDegrees(f), ((float) Math.toDegrees(this.mRotationAngle[2])) + SpiritLevelMonitor.sInstance.getPoseRotationRoll().floatValue());
                return;
            }
            int orientation2 = getOrientation(0, this.mRotationMatrix, fArr7);
            this.mOrientation = orientation2;
            notifySpiritLevelChanged(orientation2, (float) Math.toDegrees(this.mRotationAngle[1]), ((float) Math.toDegrees(this.mRotationAngle[2])) + SpiritLevelMonitor.sInstance.getPoseRotationRoll().floatValue());
        }

        private int getOrientation(int i, float[] fArr, float[] fArr2) {
            int i2;
            int i3 = 3;
            if (i == 0) {
                SensorManager.getOrientation(fArr, fArr2);
                float f = fArr2[1];
                double d = f;
                double d2 = _45_DEGREES_RAD;
                if (d <= (-d2) && f >= (-_135_DEGREES_RAD)) {
                    i = 1;
                } else if (f < d2 || f > _135_DEGREES_RAD) {
                    float f2 = fArr2[2];
                    if (f2 > 0.0f) {
                        i = 2;
                    } else if (f2 < 0.0f) {
                        i = 4;
                    }
                } else {
                    i = 3;
                }
            }
            if (i == 0) {
                return i;
            }
            if (i == 1) {
                i2 = 3;
                i3 = 1;
            } else if (i != 2) {
                i2 = 129;
                if (i == 3) {
                    i3 = 129;
                    i2 = 131;
                } else if (i != 4) {
                    return i;
                }
            } else {
                i2 = 1;
                i3 = 131;
            }
            SensorManager.remapCoordinateSystem(fArr, i3, i2, this.mTempRotationMatrix);
            SensorManager.getOrientation(this.mTempRotationMatrix, fArr2);
            return i;
        }
    }
}

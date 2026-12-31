package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.util.AttributeSet;
import android.view.Display;
import android.view.Surface;
import android.view.View;
import android.widget.LinearLayout;

import com.selmydata.cinemapro.R;

import java.util.Locale;

/** Live electronic level driven by the device rotation-vector sensor. */
public final class SpiritLevelView extends LinearLayout implements SensorEventListener {
    private final SensorManager sensorManager;
    private final Sensor rotationSensor;
    private TiltAngleView tilt;
    private float roll;
    private float pitch;
    private float calibrationRoll;
    private float calibrationPitch;
    private final float[] rotationMatrix = new float[9];
    private final float[] remappedMatrix = new float[9];
    private final float[] orientation = new float[3];
    private boolean sensorRegistered;
    private static final String PREFS = "cinema_pro_project";
    private static final String PREF_CALIBRATION_ROLL = "level_calibration_roll";
    private static final String PREF_CALIBRATION_PITCH = "level_calibration_pitch";

    public SpiritLevelView(Context context) { this(context, null); }
    public SpiritLevelView(Context context, AttributeSet attrs) { this(context, attrs, 0); }
    public SpiritLevelView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        sensorManager = (SensorManager) context.getSystemService(Context.SENSOR_SERVICE);
        rotationSensor = sensorManager == null ? null
                : sensorManager.getDefaultSensor(Sensor.TYPE_ROTATION_VECTOR);
        android.content.SharedPreferences preferences = context.getSharedPreferences(
                PREFS, Context.MODE_PRIVATE);
        calibrationRoll = preferences.getFloat(PREF_CALIBRATION_ROLL, 0f);
        calibrationPitch = preferences.getFloat(PREF_CALIBRATION_PITCH, 0f);
    }

    @Override protected void onFinishInflate() {
        super.onFinishInflate();
        tilt = findViewById(R.id.tilt_angle_horizontal);
        updateAngle();
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        updateSensorRegistration();
    }

    @Override protected void onDetachedFromWindow() {
        unregisterSensor();
        super.onDetachedFromWindow();
    }

    @Override protected void onVisibilityChanged(View changedView, int visibility) {
        super.onVisibilityChanged(changedView, visibility);
        updateSensorRegistration();
    }

    @Override protected void onWindowVisibilityChanged(int visibility) {
        super.onWindowVisibilityChanged(visibility);
        updateSensorRegistration();
    }

    private boolean hostActive;

    /** Controls sensor use from the hosting Activity lifecycle. */
    public void setActive(boolean active) {
        if (hostActive == active) return;
        hostActive = active;
        updateSensorRegistration();
    }

    private void updateSensorRegistration() {
        boolean shouldRegister = hostActive && isShown()
                && sensorManager != null && rotationSensor != null;
        if (shouldRegister && !sensorRegistered) {
            sensorRegistered = sensorManager.registerListener(
                    this, rotationSensor, SensorManager.SENSOR_DELAY_UI);
        } else if (!shouldRegister) {
            unregisterSensor();
        }
    }

    private void unregisterSensor() {
        if (sensorRegistered && sensorManager != null) {
            sensorManager.unregisterListener(this);
            sensorRegistered = false;
        }
    }

    @Override public void onSensorChanged(SensorEvent event) {
        SensorManager.getRotationMatrixFromVector(rotationMatrix, event.values);
        int axisX = SensorManager.AXIS_X;
        int axisY = SensorManager.AXIS_Y;
        Display display = getDisplay();
        int rotation = display == null ? Surface.ROTATION_0 : display.getRotation();
        switch (rotation) {
            case Surface.ROTATION_90:
                axisX = SensorManager.AXIS_Y;
                axisY = SensorManager.AXIS_MINUS_X;
                break;
            case Surface.ROTATION_180:
                axisX = SensorManager.AXIS_MINUS_X;
                axisY = SensorManager.AXIS_MINUS_Y;
                break;
            case Surface.ROTATION_270:
                axisX = SensorManager.AXIS_MINUS_Y;
                axisY = SensorManager.AXIS_X;
                break;
            default:
                break;
        }
        if (SensorManager.remapCoordinateSystem(rotationMatrix, axisX, axisY, remappedMatrix)) {
            SensorManager.getOrientation(remappedMatrix, orientation);
        } else {
            SensorManager.getOrientation(rotationMatrix, orientation);
        }
        roll = (float) Math.toDegrees(orientation[2]);
        pitch = (float) Math.toDegrees(orientation[1]);
        updateAngle();
    }

    @Override public void onAccuracyChanged(Sensor sensor, int accuracy) {}

    public boolean isCalibrationAvailable() {
        return rotationSensor != null;
    }

    /** Zeroes the displayed level at the device's current physical orientation. */
    public boolean calibrateToCurrentOrientation() {
        if (rotationSensor == null) return false;
        calibrationRoll = roll;
        calibrationPitch = pitch;
        getContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
                .putFloat(PREF_CALIBRATION_ROLL, calibrationRoll)
                .putFloat(PREF_CALIBRATION_PITCH, calibrationPitch)
                .apply();
        updateAngle();
        return true;
    }

    public void resetCalibration() {
        calibrationRoll = 0f;
        calibrationPitch = 0f;
        getContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
                .remove(PREF_CALIBRATION_ROLL)
                .remove(PREF_CALIBRATION_PITCH)
                .apply();
        updateAngle();
    }

    private static float wrapDegrees(float value) {
        while (value > 180f) value -= 360f;
        while (value < -180f) value += 360f;
        return value;
    }

    private void updateAngle() {
        float correctedRoll = wrapDegrees(roll - calibrationRoll);
        float correctedPitch = wrapDegrees(pitch - calibrationPitch);
        if (tilt != null) {
            tilt.setAngle(correctedRoll, correctedPitch);
            tilt.setContentDescription(String.format(Locale.US,
                    "Roll %.1f degrees, pitch %.1f degrees", correctedRoll, correctedPitch));
        }
    }

    public static final class TiltAngleView extends View {
        private final android.graphics.Paint paint = new android.graphics.Paint(
                android.graphics.Paint.ANTI_ALIAS_FLAG);
        private float roll;
        private float pitch;

        public TiltAngleView(Context context) { this(context, null); }
        public TiltAngleView(Context context, AttributeSet attrs) { this(context, attrs, 0); }
        public TiltAngleView(Context context, AttributeSet attrs, int defStyleAttr) {
            super(context, attrs, defStyleAttr);
            paint.setStrokeWidth(Math.max(2f, getResources().getDisplayMetrics().density * 2f));
            paint.setStrokeCap(android.graphics.Paint.Cap.ROUND);
            paint.setStyle(android.graphics.Paint.Style.STROKE);
        }

        void setAngle(float roll, float pitch) {
            this.roll = roll;
            this.pitch = pitch;
            invalidate();
        }

        @Override protected void onDraw(android.graphics.Canvas canvas) {
            super.onDraw(canvas);
            float cx = getWidth() / 2f;
            float cy = getHeight() / 2f;
            float width = Math.max(10f, getWidth() - getPaddingLeft() - getPaddingRight());
            float half = width / 2f;
            float radians = (float) Math.toRadians(roll);
            float dx = (float) Math.cos(radians) * half;
            float dy = (float) Math.sin(radians) * half;

            paint.setColor(Math.abs(roll) < 1.5f && Math.abs(pitch) < 2f
                    ? 0xFF6FD18C : 0xFFE0E0E0);
            canvas.drawLine(cx - dx, cy - dy, cx + dx, cy + dy, paint);
            canvas.drawCircle(cx, cy, Math.max(2f, paint.getStrokeWidth()), paint);
        }
    }
}

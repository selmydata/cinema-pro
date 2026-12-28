package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.util.AttributeSet;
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

    public SpiritLevelView(Context context) { this(context, null); }
    public SpiritLevelView(Context context, AttributeSet attrs) { this(context, attrs, 0); }
    public SpiritLevelView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        sensorManager = (SensorManager) context.getSystemService(Context.SENSOR_SERVICE);
        rotationSensor = sensorManager == null ? null
                : sensorManager.getDefaultSensor(Sensor.TYPE_ROTATION_VECTOR);
    }

    @Override protected void onFinishInflate() {
        super.onFinishInflate();
        tilt = findViewById(R.id.tilt_angle_horizontal);
        updateAngle();
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (sensorManager != null && rotationSensor != null) {
            sensorManager.registerListener(this, rotationSensor, SensorManager.SENSOR_DELAY_UI);
        }
    }

    @Override protected void onDetachedFromWindow() {
        if (sensorManager != null) sensorManager.unregisterListener(this);
        super.onDetachedFromWindow();
    }

    @Override public void onSensorChanged(SensorEvent event) {
        float[] matrix = new float[9];
        float[] orientation = new float[3];
        SensorManager.getRotationMatrixFromVector(matrix, event.values);
        SensorManager.getOrientation(matrix, orientation);
        roll = (float) Math.toDegrees(orientation[2]);
        pitch = (float) Math.toDegrees(orientation[1]);
        updateAngle();
    }

    @Override public void onAccuracyChanged(Sensor sensor, int accuracy) {}

    private void updateAngle() {
        if (tilt != null) {
            tilt.setAngle(roll, pitch);
            tilt.setContentDescription(String.format(Locale.US,
                    "Roll %.1f degrees, pitch %.1f degrees", roll, pitch));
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

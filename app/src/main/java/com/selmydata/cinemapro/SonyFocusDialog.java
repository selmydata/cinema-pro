package com.selmydata.cinemapro;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;

final class SonyFocusDialog {
    interface Listener {
        void onFocusChanged(float diopters);
        void onAutoFocus();
    }

    private static final String TAG = "cinema-pro-setting-overlay";

    private SonyFocusDialog() {}

    static void show(Activity activity, float maximumDiopters,
                     float currentDiopters, Listener listener) {
        if (activity == null || activity.isFinishing()) return;
        FrameLayout host = activity.findViewById(R.id.control_frame);
        if (host == null) return;
        View previous = host.findViewWithTag(TAG);
        if (previous != null) host.removeView(previous);
        View menu = host.findViewWithTag("cinema-pro-global-menu-overlay");
        if (menu != null) host.removeView(menu);

        View overlay = LayoutInflater.from(activity).inflate(
                R.layout.dialog_setting_base, host, false);
        overlay.setTag(TAG);
        host.addView(overlay, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        TextView title = overlay.findViewById(R.id.top_title);
        if (title != null) {
            title.setText("Focus settings");
            title.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
        }
        hide(overlay, R.id.top_button);
        hide(overlay, R.id.setting_view);
        hide(overlay, R.id.alt_button);
        hide(overlay, R.id.ok_button);

        FrameLayout content = overlay.findViewById(R.id.custom_content);
        if (content == null) return;
        content.removeAllViews();
        content.setBackgroundColor(0xFF08080B);

        float maxDiopters = Math.max(0.1f, maximumDiopters);
        float initial = Math.max(0f, Math.min(maxDiopters, currentDiopters));
        LinearLayout root = new LinearLayout(activity);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(activity, 4), dp(activity, 6),
                dp(activity, 4), dp(activity, 4));
        content.addView(root, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        LinearLayout trackRow = new LinearLayout(activity);
        trackRow.setOrientation(LinearLayout.HORIZONTAL);
        trackRow.setGravity(Gravity.CENTER);
        root.addView(trackRow, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        LinearLayout labels = new LinearLayout(activity);
        labels.setOrientation(LinearLayout.VERTICAL);
        labels.setGravity(Gravity.CENTER);
        trackRow.addView(labels, new LinearLayout.LayoutParams(
                dp(activity, 34), ViewGroup.LayoutParams.MATCH_PARENT));
        TextView infinity = label(activity, "∞");
        TextView near = label(activity, "Near");
        labels.addView(infinity, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        labels.addView(near, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        FrameLayout sliderHolder = new FrameLayout(activity);
        trackRow.addView(sliderHolder, new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.MATCH_PARENT, 1f));
        SeekBar focus = new SeekBar(activity);
        focus.setMax(1000);
        focus.setProgressTintList(android.content.res.ColorStateList.valueOf(0xFFFFC84C));
        focus.setProgressBackgroundTintList(android.content.res.ColorStateList.valueOf(0xFF777777));
        focus.setThumbTintList(android.content.res.ColorStateList.valueOf(0xFFFFC84C));
        FrameLayout.LayoutParams focusParams = new FrameLayout.LayoutParams(
                dp(activity, 174), dp(activity, 38), Gravity.CENTER);
        focus.setRotation(270f);
        sliderHolder.addView(focus, focusParams);
        focus.setProgress(progressFor(initial, maxDiopters));

        LinearLayout markerColumn = new LinearLayout(activity);
        markerColumn.setOrientation(LinearLayout.VERTICAL);
        markerColumn.setGravity(Gravity.CENTER);
        trackRow.addView(markerColumn, new LinearLayout.LayoutParams(
                dp(activity, 46), ViewGroup.LayoutParams.MATCH_PARENT));
        TextView markerA = button(activity, "A");
        TextView markerB = button(activity, "B");
        TextView up = button(activity, "▲");
        TextView down = button(activity, "▼");
        markerColumn.addView(markerA, buttonParams(activity));
        markerColumn.addView(markerB, buttonParams(activity));
        markerColumn.addView(up, buttonParams(activity));
        markerColumn.addView(down, buttonParams(activity));

        TextView markerStatus = label(activity, "A —    B —");
        markerStatus.setGravity(Gravity.CENTER);
        root.addView(markerStatus, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(activity, 20)));

        LinearLayout actions = new LinearLayout(activity);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setGravity(Gravity.CENTER);
        root.addView(actions, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(activity, 46)));
        TextView settings = button(activity, "⚙");
        TextView af = button(activity, "AF");
        TextView ok = button(activity, "OK");
        actions.addView(settings, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.MATCH_PARENT, 1f));
        actions.addView(af, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.MATCH_PARENT, 1f));
        actions.addView(ok, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.MATCH_PARENT, 1f));

        android.content.SharedPreferences focusPrefs = activity.getSharedPreferences(
                "cinema_pro_project", Activity.MODE_PRIVATE);
        final String markerAKey = "focus_marker_a_diopters";
        final String markerBKey = "focus_marker_b_diopters";
        float savedA = focusPrefs.getFloat(markerAKey, -1f);
        float savedB = focusPrefs.getFloat(markerBKey, -1f);
        final float[] markerPositions = {
                savedA < 0f ? -1f : Math.min(maxDiopters, savedA),
                savedB < 0f ? -1f : Math.min(maxDiopters, savedB)
        };
        Runnable updateMarkerStatus = () -> markerStatus.setText(
                "A " + formatMarkerDistance(markerPositions[0])
                        + "    B " + formatMarkerDistance(markerPositions[1]));
        focus.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                if (!fromUser) return;
                float distance = dioptersFor(progress, maxDiopters);
                if (listener != null) listener.onFocusChanged(distance);
            }
            @Override public void onStartTrackingTouch(SeekBar seekBar) {}
            @Override public void onStopTrackingTouch(SeekBar seekBar) {}
        });

        updateMarkerStatus.run();
        markerA.setOnClickListener(v -> {
            if (markerPositions[0] < 0f) {
                markerPositions[0] = dioptersFor(focus.getProgress(), maxDiopters);
                focusPrefs.edit().putFloat(markerAKey, markerPositions[0]).apply();
            } else {
                float value = markerPositions[0];
                focus.setProgress(progressFor(value, maxDiopters));
                if (listener != null) listener.onFocusChanged(value);
            }
            updateMarkerStatus.run();
        });
        markerB.setOnClickListener(v -> {
            if (markerPositions[1] < 0f) {
                markerPositions[1] = dioptersFor(focus.getProgress(), maxDiopters);
                focusPrefs.edit().putFloat(markerBKey, markerPositions[1]).apply();
            } else {
                float value = markerPositions[1];
                focus.setProgress(progressFor(value, maxDiopters));
                if (listener != null) listener.onFocusChanged(value);
            }
            updateMarkerStatus.run();
        });
        markerA.setOnLongClickListener(v -> {
            markerPositions[0] = dioptersFor(focus.getProgress(), maxDiopters);
            focusPrefs.edit().putFloat(markerAKey, markerPositions[0]).apply();
            updateMarkerStatus.run();
            return true;
        });
        markerB.setOnLongClickListener(v -> {
            markerPositions[1] = dioptersFor(focus.getProgress(), maxDiopters);
            focusPrefs.edit().putFloat(markerBKey, markerPositions[1]).apply();
            updateMarkerStatus.run();
            return true;
        });
        up.setOnClickListener(v -> adjust(focus, 25, maxDiopters, listener));
        down.setOnClickListener(v -> adjust(focus, -25, maxDiopters, listener));
        settings.setOnClickListener(v -> markerStatus.setText("Focus markers"));
        af.setOnClickListener(v -> {
            if (listener != null) listener.onAutoFocus();
            dismiss(overlay);
        });
        ok.setOnClickListener(v -> dismiss(overlay));

        View left = overlay.findViewById(R.id.left);
        View bottom = overlay.findViewById(R.id.bottom);
        View viewfinder = overlay.findViewById(R.id.view_finder_area);
        View.OnClickListener dismiss = v -> dismiss(overlay);
        if (left != null) left.setOnClickListener(dismiss);
        if (bottom != null) bottom.setOnClickListener(dismiss);
        if (viewfinder != null) viewfinder.setOnClickListener(dismiss);
        overlay.setOnClickListener(dismiss);
        overlay.setFocusableInTouchMode(true);
        overlay.setOnKeyListener((v, keyCode, event) -> {
            if (keyCode == KeyEvent.KEYCODE_BACK && event.getAction() == KeyEvent.ACTION_UP) {
                dismiss(overlay);
                return true;
            }
            return false;
        });
        overlay.requestFocus();
    }

    private static void adjust(SeekBar focus, int amount, float max,
                               Listener listener) {
        focus.setProgress(Math.max(0, Math.min(focus.getMax(),
                focus.getProgress() + amount)));
        if (listener != null) listener.onFocusChanged(
                dioptersFor(focus.getProgress(), max));
    }

    private static int progressFor(float diopters, float maximum) {
        return Math.max(0, Math.min(1000,
                1000 - Math.round(diopters / maximum * 1000f)));
    }

    private static float dioptersFor(int progress, float maximum) {
        return (1000 - progress) / 1000f * maximum;
    }

    private static String formatMarkerDistance(float diopters) {
        if (diopters < 0f) return "—";
        if (diopters <= 0.01f) return "∞";
        return String.format(java.util.Locale.US, "%.1f m", 1f / diopters);
    }

    private static TextView label(Activity activity, String text) {
        TextView view = new TextView(activity);
        view.setText(text);
        view.setTextColor(Color.WHITE);
        view.setTextSize(11);
        view.setGravity(Gravity.CENTER);
        return view;
    }

    private static TextView button(Activity activity, String text) {
        TextView view = new TextView(activity);
        view.setText(text);
        view.setTextColor(0xFFFFD36A);
        view.setTextSize(13);
        view.setGravity(Gravity.CENTER);
        GradientDrawable background = new GradientDrawable();
        background.setColor(0xFF17171D);
        background.setCornerRadius(dp(activity, 2));
        background.setStroke(dp(activity, 1), 0xFF4A4A52);
        view.setBackground(background);
        view.setClickable(true);
        view.setFocusable(true);
        return view;
    }

    private static LinearLayout.LayoutParams buttonParams(Activity activity) {
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        params.bottomMargin = dp(activity, 3);
        return params;
    }

    private static void hide(View root, int id) {
        View view = root.findViewById(id);
        if (view != null) view.setVisibility(View.GONE);
    }

    private static void dismiss(View overlay) {
        if (overlay != null && overlay.getParent() instanceof ViewGroup) {
            ((ViewGroup) overlay.getParent()).removeView(overlay);
        }
    }

    private static int dp(Activity activity, int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }
}

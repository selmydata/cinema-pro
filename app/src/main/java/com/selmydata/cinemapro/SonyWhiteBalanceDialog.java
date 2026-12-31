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

final class SonyWhiteBalanceDialog {
    interface Listener {
        void onModeSelected(int index);
        void onCustomAdjustment(int kelvin, int tint);
        void onLockChanged(boolean locked);
    }

    private static final String TAG = "cinema-pro-setting-overlay";
    private static final String[] OPTIONS = {"Custom", "Auto", "Tungsten", "Fluorescent"};

    private SonyWhiteBalanceDialog() {}

    static void show(Activity activity, int selectedIndex, int kelvin, int tint,
                     boolean customSupported, boolean autoSupported,
                     boolean incandescentSupported, boolean fluorescentSupported,
                     boolean awbLockSupported, boolean initiallyLocked, Listener listener) {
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
            title.setText("WB");
            title.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
        }
        View topButton = overlay.findViewById(R.id.top_button);
        if (topButton != null) topButton.setVisibility(View.VISIBLE);
        TextView lockTitle = overlay.findViewById(R.id.top_button_title);
        TextView lockValue = overlay.findViewById(R.id.top_button_value);
        if (lockTitle != null) lockTitle.setText("Lock");
        if (lockValue != null) lockValue.setText("Off");
        hide(overlay, R.id.setting_view);
        hide(overlay, R.id.alt_button);
        hide(overlay, R.id.ok_button);

        FrameLayout content = overlay.findViewById(R.id.custom_content);
        if (content == null) return;
        content.removeAllViews();
        content.setBackgroundColor(0xFF08080B);

        LinearLayout root = new LinearLayout(activity);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(activity, 4), dp(activity, 4),
                dp(activity, 4), dp(activity, 5));
        content.addView(root, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        int initial = Math.max(0, Math.min(OPTIONS.length - 1, selectedIndex));
        final boolean[] customSelected = {initial == 0};
        final boolean[] autoSelected = {initial == 1};
        final boolean[] modeSupported = {
                customSupported, autoSupported, incandescentSupported, fluorescentSupported
        };
        final boolean[] lockState = {awbLockSupported && initiallyLocked && autoSelected[0]};
        Runnable updateLockUi = () -> {
            if (lockValue != null) lockValue.setText(lockState[0] ? "On" : "Off");
            if (topButton != null) {
                boolean enabled = awbLockSupported && autoSelected[0];
                topButton.setEnabled(enabled);
                topButton.setAlpha(enabled ? 1f : 0.4f);
            }
        };
        if (topButton != null) {
            topButton.setOnClickListener(v -> {
                if (!awbLockSupported || !autoSelected[0]) return;
                lockState[0] = !lockState[0];
                updateLockUi.run();
                if (listener != null) listener.onLockChanged(lockState[0]);
            });
        }
        updateLockUi.run();
        TextView[] rows = new TextView[OPTIONS.length];
        for (int i = 0; i < OPTIONS.length; i++) {
            final int index = i;
            TextView row = new TextView(activity);
            rows[i] = row;
            row.setText(OPTIONS[i]);
            row.setGravity(Gravity.CENTER);
            row.setTextSize(13);
            row.setPadding(dp(activity, 6), 0, dp(activity, 6), 0);
            LinearLayout.LayoutParams rowParams = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
            rowParams.bottomMargin = dp(activity, 2);
            root.addView(row, rowParams);
            row.setEnabled(modeSupported[index]);
            row.setAlpha(modeSupported[index] ? 1f : 0.45f);
            row.setOnClickListener(v -> {
                if (!modeSupported[index]) return;
                customSelected[0] = index == 0;
                autoSelected[0] = index == 1;
                if (!autoSelected[0] && lockState[0]) {
                    lockState[0] = false;
                    if (listener != null) listener.onLockChanged(false);
                }
                updateLockUi.run();
                updateSelection(activity, rows, index);
                if (listener != null) listener.onModeSelected(index);
            });
        }
        updateSelection(activity, rows, initial);

        SeekBar temperature = createSlider(activity, new int[]{
                0xFF3A8DFF, 0xFF75D6FF, 0xFFFFE4AA, 0xFFFF8E38});
        temperature.setProgress(Math.max(0, Math.min(100, (kelvin - 2000) / 80)));
        addSlider(root, activity, temperature);
        SeekBar tintSlider = createSlider(activity, new int[]{
                0xFF57DB7A, 0xFFF4F4F4, 0xFFD27BFF});
        tintSlider.setProgress(Math.max(0, Math.min(100, (tint + 100) / 2)));
        addSlider(root, activity, tintSlider);

        temperature.setEnabled(customSupported);
        tintSlider.setEnabled(customSupported);
        temperature.setAlpha(customSupported ? 1f : 0.4f);
        tintSlider.setAlpha(customSupported ? 1f : 0.4f);
        temperature.setOnSeekBarChangeListener(new SimpleSeekListener() {
            @Override public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                if (!fromUser || !customSupported) return;
                customSelected[0] = true;
                if (lockState[0]) {
                    lockState[0] = false;
                    if (listener != null) listener.onLockChanged(false);
                }
                updateLockUi.run();
                updateSelection(activity, rows, 0);
                if (listener != null) {
                    int newKelvin = 2000 + progress * 80;
                    int newTint = tintSlider.getProgress() * 2 - 100;
                    listener.onCustomAdjustment(newKelvin, newTint);
                }
            }
        });
        tintSlider.setOnSeekBarChangeListener(new SimpleSeekListener() {
            @Override public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                if (!fromUser || !customSupported) return;
                customSelected[0] = true;
                if (lockState[0]) {
                    lockState[0] = false;
                    if (listener != null) listener.onLockChanged(false);
                }
                updateLockUi.run();
                updateSelection(activity, rows, 0);
                if (listener != null) {
                    int newKelvin = 2000 + temperature.getProgress() * 80;
                    int newTint = progress * 2 - 100;
                    listener.onCustomAdjustment(newKelvin, newTint);
                }
            }
        });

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

    private static void updateSelection(Activity activity, TextView[] rows, int selected) {
        for (int i = 0; i < rows.length; i++) {
            TextView row = rows[i];
            row.setBackgroundColor(i == selected ? 0xFFFFD45A : 0xFF08080B);
            row.setTextColor(i == selected ? Color.BLACK : 0xFFF2F2F2);
            row.setTypeface(android.graphics.Typeface.DEFAULT,
                    i == selected ? android.graphics.Typeface.BOLD
                            : android.graphics.Typeface.NORMAL);
        }
    }

    private static SeekBar createSlider(Activity activity, int[] colors) {
        SeekBar slider = new SeekBar(activity);
        slider.setMax(100);
        slider.setProgress(50);
        slider.setPadding(dp(activity, 4), 0, dp(activity, 4), 0);
        slider.setProgressDrawable(new android.graphics.drawable.ColorDrawable(Color.TRANSPARENT));
        slider.setBackground(new GradientDrawable(
                GradientDrawable.Orientation.LEFT_RIGHT, colors));
        slider.setThumbTintList(android.content.res.ColorStateList.valueOf(0xFFF4F4F4));
        slider.setProgressTintList(android.content.res.ColorStateList.valueOf(0x00000000));
        return slider;
    }

    private static void addSlider(LinearLayout root, Activity activity, SeekBar slider) {
        LinearLayout row = new LinearLayout(activity);
        row.setGravity(Gravity.CENTER_VERTICAL);
        TextView zero = new TextView(activity);
        zero.setText("0");
        zero.setTextColor(Color.WHITE);
        zero.setTextSize(10);
        row.addView(zero, new LinearLayout.LayoutParams(dp(activity, 18),
                ViewGroup.LayoutParams.MATCH_PARENT));
        FrameLayout track = new FrameLayout(activity);
        track.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT,
                new int[]{0xFF4E8FFF, 0xFFE5E5E5, 0xFFFF985A}));
        row.addView(track, new LinearLayout.LayoutParams(0,
                dp(activity, 24), 1f));
        track.addView(slider, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        LinearLayout.LayoutParams rowParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(activity, 30));
        rowParams.topMargin = dp(activity, 3);
        root.addView(row, rowParams);
    }

    private abstract static class SimpleSeekListener implements SeekBar.OnSeekBarChangeListener {
        @Override public void onStartTrackingTouch(SeekBar seekBar) {}
        @Override public void onStopTrackingTouch(SeekBar seekBar) {}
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

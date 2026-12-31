package com.selmydata.cinemapro;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.List;

/**
 * Sony-style full-screen setting overlay with a five-row centre-snapping picker.
 * It deliberately uses the recovered dialog frame instead of an Android popup.
 */
final class SonySettingDialog {
    interface OnApply {
        void onApply(int index);
    }

    private static final String OVERLAY_TAG = "cinema-pro-setting-overlay";
    private static final int ROW_COUNT = 5;
    private static final long SETTLE_DELAY_MS = 110L;

    private SonySettingDialog() {}

    static void show(Activity activity, String title, List<String> options,
                     int selectedIndex, OnApply onApply) {
        show(activity, title, options, selectedIndex, false, null, onApply);
    }

    static void show(Activity activity, String title, List<String> options,
                     int selectedIndex, String headerValue, OnApply onApply) {
        show(activity, title, options, selectedIndex, false, headerValue, onApply);
    }

    static void show(Activity activity, String title, List<String> options,
                     int selectedIndex, boolean closeAfterSelection, OnApply onApply) {
        show(activity, title, options, selectedIndex, closeAfterSelection, null, onApply);
    }

    private static void show(Activity activity, String title, List<String> options,
                     int selectedIndex, boolean closeAfterSelection,
                     String headerValue, OnApply onApply) {
        if (activity == null || activity.isFinishing() || options == null
                || options.isEmpty()) return;

        FrameLayout host = activity.findViewById(R.id.control_frame);
        if (host == null) return;

        View previous = host.findViewWithTag(OVERLAY_TAG);
        if (previous != null) host.removeView(previous);

        View overlay = LayoutInflater.from(activity).inflate(
                R.layout.dialog_setting_base, host, false);
        overlay.setTag(OVERLAY_TAG);
        host.addView(overlay, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));

        TextView titleView = overlay.findViewById(R.id.top_title);
        final TextView headerReadout = headerValue == null ? null
                : overlay.findViewById(R.id.top_button_value);
        FrameLayout content = overlay.findViewById(R.id.custom_content);
        View actions = overlay.findViewById(R.id.setting_view);
        View cancel = overlay.findViewById(R.id.alt_button);
        View confirm = overlay.findViewById(R.id.ok_button);

        if (titleView != null) {
            titleView.setText(title);
            titleView.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
            titleView.setSingleLine(true);
        }
        if (headerValue != null) {
            View topButton = overlay.findViewById(R.id.top_button);
            TextView topButtonTitle = overlay.findViewById(R.id.top_button_title);
            TextView topButtonValue = overlay.findViewById(R.id.top_button_value);
            if (topButton != null) topButton.setVisibility(View.VISIBLE);
            if (topButtonTitle != null) topButtonTitle.setVisibility(View.GONE);
            if (topButtonValue != null) {
                topButtonValue.setVisibility(View.VISIBLE);
                topButtonValue.setText(headerValue);
            }
        }
        // Sony's picker commits the value when the drum settles; it has no
        // separate SET/CANCEL button row.
        if (actions != null) actions.setVisibility(View.GONE);
        if (cancel != null) cancel.setVisibility(View.GONE);
        if (confirm != null) confirm.setVisibility(View.GONE);

        int densityDpi = activity.getResources().getDisplayMetrics().densityDpi;
        int selectorHeightRes = densityDpi > 420
                ? R.dimen.cinema_pro_dialog_selector_height_density_larger_than_420
                : R.dimen.cinema_pro_dialog_selector_height_density_no_larger_than_420;
        int selectorHeight = activity.getResources().getDimensionPixelSize(selectorHeightRes);
        final int[] rowHeight = {Math.max(1, selectorHeight / ROW_COUNT)};
        if (content != null) {
            content.setBackgroundColor(Color.BLACK);
        }

        FrameLayout wheel = new FrameLayout(activity);
        wheel.setBackgroundColor(Color.BLACK);
        content.addView(wheel, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, selectorHeight, Gravity.CENTER_VERTICAL));

        // Fixed centre band; option rows scroll beneath it.
        View centreBand = new View(activity);
        centreBand.setBackgroundColor(activity.getColor(R.color.setting_picker_center_color));
        centreBand.setClickable(false);
        FrameLayout.LayoutParams bandParams = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, rowHeight[0], Gravity.CENTER_VERTICAL);
        wheel.addView(centreBand, bandParams);

        ScrollView scroll = new ScrollView(activity);
        scroll.setFillViewport(false);
        scroll.setVerticalScrollBarEnabled(false);
        scroll.setHorizontalScrollBarEnabled(false);
        scroll.setOverScrollMode(View.OVER_SCROLL_NEVER);
        scroll.setClipToPadding(false);
        wheel.addView(scroll, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));

        LinearLayout rows = new LinearLayout(activity);
        rows.setOrientation(LinearLayout.VERTICAL);
        rows.setPadding(0, rowHeight[0] * 2, 0, rowHeight[0] * 2);
        scroll.addView(rows, new ScrollView.LayoutParams(
                ScrollView.LayoutParams.MATCH_PARENT,
                ScrollView.LayoutParams.WRAP_CONTENT));

        ImageView topFade = new ImageView(activity);
        topFade.setImageResource(R.drawable.cine_rec_setting_gradation_icn);
        topFade.setScaleType(ImageView.ScaleType.FIT_XY);
        topFade.setClickable(false);
        wheel.addView(topFade, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, rowHeight[0], Gravity.TOP));

        ImageView bottomFade = new ImageView(activity);
        bottomFade.setImageResource(R.drawable.cine_rec_setting_gradation_icn);
        bottomFade.setScaleType(ImageView.ScaleType.FIT_XY);
        bottomFade.setRotation(180f);
        bottomFade.setClickable(false);
        wheel.addView(bottomFade, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, rowHeight[0], Gravity.BOTTOM));

        int initial = clamp(selectedIndex, 0, options.size() - 1);
        Handler handler = new Handler(Looper.getMainLooper());
        final int[] appliedIndex = {initial};
        final boolean[] atRest = {true};
        final Runnable[] settleTask = new Runnable[1];
        View.OnClickListener dismiss = v -> {
            if (settleTask[0] != null) handler.removeCallbacks(settleTask[0]);
            if (overlay.getParent() instanceof ViewGroup) {
                ((ViewGroup) overlay.getParent()).removeView(overlay);
            }
        };

        List<TextView> labels = new ArrayList<>();
        List<ImageView> indicators = new ArrayList<>();

        for (int i = 0; i < options.size(); i++) {
            final int index = i;
            View row = LayoutInflater.from(activity).inflate(
                    R.layout.list_item_setting_picker, rows, false);
            row.setClickable(true);
            row.setFocusable(true);
            row.setContentDescription(options.get(i));
            ImageView indicator = row.findViewById(R.id.setting_indicator);
            TextView label = row.findViewById(R.id.setting_item);
            label.setText(options.get(i));

            rows.addView(row, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, rowHeight[0]));
            labels.add(label);
            indicators.add(indicator);

            row.setOnClickListener(v -> {
                int centred = clamp(Math.round(scroll.getScrollY() / (float) rowHeight[0]),
                        0, options.size() - 1);
                if (closeAfterSelection && index == centred) {
                    dismiss.onClick(overlay);
                    if (onApply != null) onApply.onApply(index);
                } else {
                    scroll.smoothScrollTo(0, index * rowHeight[0]);
                }
            });
        }

        Runnable updateAppearance = () -> {
            int centred = clamp(Math.round(scroll.getScrollY() / (float) rowHeight[0]),
                    0, options.size() - 1);
            if (headerReadout != null) headerReadout.setText(options.get(centred));
            for (int i = 0; i < labels.size(); i++) {
                int distance = Math.abs(i - centred);
                TextView label = labels.get(i);
                ImageView indicator = indicators.get(i);
                if (atRest[0] && distance == 0) {
                    label.setTextColor(activity.getColor(R.color.cinema_pro_text_color_activated));
                    label.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
                } else {
                    label.setTextColor(activity.getColor(R.color.cinema_pro_text_color_primary));
                    label.setTypeface(Typeface.create("sans-serif", Typeface.NORMAL));
                }
                label.setAlpha(1f);
                boolean marked = i == appliedIndex[0];
                indicator.setVisibility(marked ? View.VISIBLE : View.INVISIBLE);
                indicator.setImageResource(atRest[0] && i == centred
                        ? R.drawable.cine_rec_setting_indicator_black_icn
                        : R.drawable.cine_rec_setting_indicator_white_icn);
            }
        };

        settleTask[0] = () -> {
            int centred = clamp(Math.round(scroll.getScrollY() / (float) rowHeight[0]),
                    0, options.size() - 1);
            int targetY = centred * rowHeight[0];
            if (Math.abs(scroll.getScrollY() - targetY) > 1) {
                scroll.smoothScrollTo(0, targetY);
                return;
            }
            atRest[0] = true;
            centreBand.setBackgroundColor(activity.getColor(R.color.setting_picker_center_color));
            updateAppearance.run();
            if (centred != appliedIndex[0]) {
                appliedIndex[0] = centred;
                updateAppearance.run();
                if (closeAfterSelection) {
                    dismiss.onClick(overlay);
                }
                if (onApply != null) onApply.onApply(centred);
            }
        };

        scroll.setOnScrollChangeListener((View v, int x, int y, int oldX, int oldY) -> {
            atRest[0] = false;
            centreBand.setBackgroundColor(activity.getColor(R.color.setting_picker_center_color_scrolling));
            updateAppearance.run();
            handler.removeCallbacks(settleTask[0]);
            handler.postDelayed(settleTask[0], SETTLE_DELAY_MS);
        });

        // Dismiss by touching outside the right-hand picker pane.
        View left = overlay.findViewById(R.id.left);
        View bottom = overlay.findViewById(R.id.bottom);
        View viewfinder = overlay.findViewById(R.id.view_finder_area);
        if (left != null) left.setOnClickListener(dismiss);
        overlay.setOnClickListener(dismiss);
        if (bottom != null) bottom.setOnClickListener(dismiss);
        if (viewfinder != null) viewfinder.setOnClickListener(dismiss);

        overlay.setFocusableInTouchMode(true);
        overlay.setOnKeyListener((v, keyCode, event) -> {
            if (keyCode == KeyEvent.KEYCODE_BACK && event.getAction() == KeyEvent.ACTION_UP) {
                dismiss.onClick(v);
                return true;
            }
            return false;
        });

        content.post(() -> {
            // Keep the five visible choices inside the measured custom-content
            // area. A fixed 240dp drum can otherwise rise into the dialog title.
            int availableHeight = content.getHeight();
            if (availableHeight > 0 && availableHeight < selectorHeight) {
                int fittedHeight = Math.max(ROW_COUNT, availableHeight);
                rowHeight[0] = Math.max(1, fittedHeight / ROW_COUNT);

                FrameLayout.LayoutParams wheelParams =
                        (FrameLayout.LayoutParams) wheel.getLayoutParams();
                wheelParams.height = fittedHeight;
                wheel.setLayoutParams(wheelParams);

                bandParams.height = rowHeight[0];
                centreBand.setLayoutParams(bandParams);

                FrameLayout.LayoutParams topParams =
                        (FrameLayout.LayoutParams) topFade.getLayoutParams();
                topParams.height = rowHeight[0];
                topFade.setLayoutParams(topParams);

                FrameLayout.LayoutParams bottomParams =
                        (FrameLayout.LayoutParams) bottomFade.getLayoutParams();
                bottomParams.height = rowHeight[0];
                bottomFade.setLayoutParams(bottomParams);

                rows.setPadding(0, rowHeight[0] * 2, 0, rowHeight[0] * 2);
                for (int i = 0; i < rows.getChildCount(); i++) {
                    View child = rows.getChildAt(i);
                    ViewGroup.LayoutParams raw = child.getLayoutParams();
                    if (raw instanceof LinearLayout.LayoutParams) {
                        LinearLayout.LayoutParams rowParams = (LinearLayout.LayoutParams) raw;
                        rowParams.height = rowHeight[0];
                        child.setLayoutParams(rowParams);
                    }
                }
            }
            scroll.scrollTo(0, initial * rowHeight[0]);
            updateAppearance.run();
        });
        overlay.requestFocus();
    }

    private static int clamp(int value, int min, int max) {
        return Math.max(min, Math.min(max, value));
    }

}

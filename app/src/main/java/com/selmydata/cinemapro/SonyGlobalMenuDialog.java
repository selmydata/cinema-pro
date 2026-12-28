package com.selmydata.cinemapro;

import android.app.Activity;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.util.Arrays;
import java.util.List;

/** Compact project and monitoring action list styled after the supplied Sony menu reference. */
final class SonyGlobalMenuDialog {
    static final int ACTION_PROJECT_NAME = 0;
    static final int ACTION_RESCAN_CAMERAS = 1;
    static final int ACTION_RESET_SETTINGS = 2;

    static final int GUIDE_239 = 0;
    static final int GUIDE_2_00 = 1;
    static final int GUIDE_16_9 = 2;
    static final int GUIDE_4_3 = 3;
    static final int GUIDE_OFF = 4;

    private static final String OVERLAY_TAG = "cinema-pro-global-menu-overlay";
    private static final List<String> FRAME_LINE_LABELS =
            Arrays.asList("2.39:1", "2.00:1", "16:9", "4:3", "OFF");

    interface Listener {
        void onAction(int action);
        void onFrameGuideSelected(int selection);
        void onGridChanged(boolean enabled);
        void onHistogramChanged(boolean enabled);
    }

    private SonyGlobalMenuDialog() {}

    static void show(Activity activity, int selectedGuide, boolean gridEnabled,
                     boolean histogramEnabled, Listener listener) {
        if (activity == null || activity.isFinishing()) return;
        FrameLayout host = activity.findViewById(R.id.control_frame);
        if (host == null) return;

        removeOverlay(host);

        View overlay = LayoutInflater.from(activity).inflate(
                R.layout.dialog_setting_base, host, false);
        overlay.setTag(OVERLAY_TAG);
        host.addView(overlay, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));

        TextView title = overlay.findViewById(R.id.top_title);
        if (title != null) {
            title.setText(R.string.cinema_rec_2nd_menu_title_txt);
            title.setGravity(Gravity.CENTER_VERTICAL | Gravity.START);
            title.setSingleLine(true);
        }
        hide(overlay, R.id.setting_view);
        hide(overlay, R.id.alt_button);
        hide(overlay, R.id.ok_button);

        FrameLayout content = overlay.findViewById(R.id.custom_content);
        if (content == null) {
            dismiss(overlay);
            return;
        }
        content.removeAllViews();
        View menu = LayoutInflater.from(activity).inflate(
                R.layout.dialog_global_menu_native, content, false);
        content.addView(menu, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));

        bindAction(menu, R.id.menu_project_name, ACTION_PROJECT_NAME, overlay, listener);
        bindAction(menu, R.id.menu_rescan_cameras, ACTION_RESCAN_CAMERAS, overlay, listener);
        bindAction(menu, R.id.menu_reset_settings, ACTION_RESET_SETTINGS, overlay, listener);

        TextView frameValue = menu.findViewById(R.id.menu_frame_guide_value);
        TextView gridValue = menu.findViewById(R.id.menu_grid_value);
        TextView histogramValue = menu.findViewById(R.id.menu_histogram_value);
        LinearLayout frameRow = menu.findViewById(R.id.menu_frame_guide);
        LinearLayout gridRow = menu.findViewById(R.id.menu_grid_lines);
        LinearLayout histogramRow = menu.findViewById(R.id.menu_histogram);

        final int[] frameSelection = {safeGuideIndex(selectedGuide)};
        final boolean[] gridState = {gridEnabled};
        final boolean[] histogramState = {histogramEnabled};
        updateText(frameValue, FRAME_LINE_LABELS.get(frameSelection[0]));
        updateText(gridValue, onOff(gridState[0]));
        updateText(histogramValue, histogramLabel(histogramState[0]));

        if (frameRow != null) {
            frameRow.setOnClickListener(v -> {
                frameSelection[0] = (frameSelection[0] + 1) % FRAME_LINE_LABELS.size();
                updateText(frameValue, FRAME_LINE_LABELS.get(frameSelection[0]));
                if (listener != null) listener.onFrameGuideSelected(frameSelection[0]);
            });
        }
        if (gridRow != null) {
            gridRow.setOnClickListener(v -> {
                gridState[0] = !gridState[0];
                updateText(gridValue, onOff(gridState[0]));
                if (listener != null) listener.onGridChanged(gridState[0]);
            });
        }
        if (histogramRow != null) {
            histogramRow.setOnClickListener(v -> {
                histogramState[0] = !histogramState[0];
                updateText(histogramValue, histogramLabel(histogramState[0]));
                if (listener != null) listener.onHistogramChanged(histogramState[0]);
            });
        }

        View left = overlay.findViewById(R.id.left);
        View bottom = overlay.findViewById(R.id.bottom);
        View viewfinder = overlay.findViewById(R.id.view_finder_area);
        View.OnClickListener close = v -> dismiss(overlay);
        if (left != null) left.setOnClickListener(close);
        if (bottom != null) bottom.setOnClickListener(close);
        if (viewfinder != null) viewfinder.setOnClickListener(close);
        overlay.setOnClickListener(close);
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

    private static void bindAction(View root, int id, int action, View overlay,
                                   Listener listener) {
        View item = root.findViewById(id);
        if (item == null) return;
        item.setClickable(true);
        item.setFocusable(true);
        item.setOnClickListener(v -> {
            dismiss(overlay);
            if (listener != null) listener.onAction(action);
        });
    }

    private static void updateText(TextView view, String value) {
        if (view != null) view.setText(value);
    }

    private static int safeGuideIndex(int selection) {
        return Math.max(GUIDE_239, Math.min(GUIDE_OFF, selection));
    }

    private static String onOff(boolean enabled) { return enabled ? "ON" : "OFF"; }
    private static String histogramLabel(boolean enabled) { return enabled ? "LUMINANCE" : "OFF"; }

    private static void hide(View root, int id) {
        View view = root.findViewById(id);
        if (view != null) view.setVisibility(View.GONE);
    }

    private static void dismiss(View overlay) {
        if (overlay != null && overlay.getParent() instanceof ViewGroup) {
            ((ViewGroup) overlay.getParent()).removeView(overlay);
        }
    }

    private static void removeOverlay(FrameLayout host) {
        View old = host.findViewWithTag(OVERLAY_TAG);
        if (old != null) host.removeView(old);
        View oldSetting = host.findViewWithTag("cinema-pro-setting-overlay");
        if (oldSetting != null) host.removeView(oldSetting);
    }
}

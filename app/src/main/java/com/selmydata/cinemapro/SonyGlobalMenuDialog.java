package com.selmydata.cinemapro;

import android.app.Activity;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;

import java.util.Arrays;
import java.util.List;

/** Right-hand, scrollable menu matching the supplied Xperia Cinema Pro frames. */
final class SonyGlobalMenuDialog {
    static final int ACTION_OPEN_PROJECT = 0;
    static final int ACTION_CINEMA_LIBRARY = 1;
    static final int ACTION_LEVEL_CALIBRATION = 2;
    static final int ACTION_TUTORIAL = 3;
    static final int ACTION_WIND_FILTER = 4;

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
        boolean onGridChanged(boolean enabled);
        boolean onMeteredManualChanged(boolean enabled);
        boolean onLevelChanged(boolean enabled);
        boolean onStabilizerChanged(boolean enabled);
        boolean onWindFilterChanged(boolean enabled);
    }

    private SonyGlobalMenuDialog() {}

    static void show(Activity activity, int selectedGuide, boolean gridEnabled,
                     boolean meteredManualEnabled, boolean levelEnabled,
                     boolean stabilizerEnabled, boolean windFilterEnabled, Listener listener) {
        if (activity == null || activity.isFinishing()) return;
        FrameLayout host = activity.findViewById(R.id.control_frame);
        if (host == null) return;

        View previous = host.findViewWithTag(OVERLAY_TAG);
        if (previous != null) host.removeView(previous);
        View previousPicker = host.findViewWithTag("cinema-pro-setting-overlay");
        if (previousPicker != null) host.removeView(previousPicker);

        View overlay = LayoutInflater.from(activity).inflate(
                R.layout.dialog_setting_base, host, false);
        overlay.setTag(OVERLAY_TAG);
        host.addView(overlay, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        TextView title = overlay.findViewById(R.id.top_title);
        if (title != null) {
            title.setText("Menu");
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
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        bindAction(menu, R.id.menu_open_project, ACTION_OPEN_PROJECT, overlay, listener);
        bindAction(menu, R.id.menu_cinema_library, ACTION_CINEMA_LIBRARY, overlay, listener);
        bindAction(menu, R.id.menu_level_calibration, ACTION_LEVEL_CALIBRATION, overlay, listener);
        bindAction(menu, R.id.menu_tutorial, ACTION_TUTORIAL, overlay, listener);

        TextView stabilizerValue = menu.findViewById(R.id.menu_stabilizer_value);
        TextView meterValue = menu.findViewById(R.id.menu_metered_manual_value);
        TextView frameValue = menu.findViewById(R.id.menu_frame_guide_value);
        TextView gridValue = menu.findViewById(R.id.menu_grid_value);
        TextView levelValue = menu.findViewById(R.id.menu_level_value);
        TextView windFilterValue = menu.findViewById(R.id.menu_wind_filter_value);
        update(stabilizerValue, onOff(stabilizerEnabled));
        update(meterValue, onOff(meteredManualEnabled));
        update(frameValue, FRAME_LINE_LABELS.get(safeGuideIndex(selectedGuide)));
        update(gridValue, onOff(gridEnabled));
        update(levelValue, onOff(levelEnabled));
        update(windFilterValue, onOff(windFilterEnabled));

        bindToggle(menu, R.id.menu_stabilizer, stabilizerValue, stabilizerEnabled,
                listener == null ? null : listener::onStabilizerChanged);
        bindToggle(menu, R.id.menu_metered_manual, meterValue, meteredManualEnabled,
                listener == null ? null : listener::onMeteredManualChanged);
        bindToggle(menu, R.id.menu_grid_lines, gridValue, gridEnabled,
                listener == null ? null : listener::onGridChanged);
        bindToggle(menu, R.id.menu_level, levelValue, levelEnabled,
                listener == null ? null : listener::onLevelChanged);

        View frameRow = menu.findViewById(R.id.menu_frame_guide);
        if (frameRow != null) {
            final int[] frameSelection = {safeGuideIndex(selectedGuide)};
            frameRow.setOnClickListener(v -> {
                frameSelection[0] = (frameSelection[0] + 1) % FRAME_LINE_LABELS.size();
                update(frameValue, FRAME_LINE_LABELS.get(frameSelection[0]));
                if (listener != null) listener.onFrameGuideSelected(frameSelection[0]);
            });
        }

        bindToggle(menu, R.id.menu_wind_filter, windFilterValue, windFilterEnabled,
                listener == null ? null : listener::onWindFilterChanged);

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

    private interface ToggleListener { boolean onChanged(boolean enabled); }

    private static void bindToggle(View root, int id, TextView value, boolean initial,
                                   ToggleListener listener) {
        View row = root.findViewById(id);
        if (row == null) return;
        final boolean[] state = {initial};
        row.setOnClickListener(v -> {
            boolean requested = !state[0];
            boolean accepted = listener == null || listener.onChanged(requested);
            if (accepted) state[0] = requested;
            update(value, onOff(state[0]));
        });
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

    private static void update(TextView view, String value) {
        if (view != null) view.setText(value);
    }

    private static int safeGuideIndex(int selection) {
        return Math.max(GUIDE_239, Math.min(GUIDE_OFF, selection));
    }

    private static String onOff(boolean enabled) { return enabled ? "On" : "Off"; }

    private static void hide(View root, int id) {
        View view = root.findViewById(id);
        if (view != null) view.setVisibility(View.GONE);
    }

    private static void dismiss(View overlay) {
        if (overlay != null && overlay.getParent() instanceof ViewGroup) {
            ((ViewGroup) overlay.getParent()).removeView(overlay);
        }
    }
}

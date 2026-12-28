package com.selmydata.cinemapro;

import android.app.Activity;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;

import java.util.Arrays;
import java.util.List;

/** Uses Sony's recovered global-menu and DISP-custom layouts with Camera2-backed actions. */
final class SonyGlobalMenuDialog {
    static final int ACTION_PROJECT_NAME = 0;
    static final int ACTION_RESCAN_CAMERAS = 1;
    static final int ACTION_RESET_SETTINGS = 2;

    static final int GUIDE_239 = 0;
    static final int GUIDE_2_00 = 1;
    static final int GUIDE_16_9 = 2;
    static final int GUIDE_4_3 = 3;
    static final int GUIDE_OFF = 4;

    private static final String MENU_TAG = "cinema-pro-global-menu-overlay";
    private static final String DISP_TAG = "cinema-pro-disp-custom-overlay";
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
        showRecoveredOverlay(activity, MENU_TAG, R.string.cinema_rec_2nd_menu_title_txt,
                R.layout.dialog_global_menu, (overlay, root) -> {
                    TextView projectTitle = root.findViewById(R.id.open_project_title);
                    if (projectTitle != null) projectTitle.setText("PROJECT NAME");
                    TextView rescanTitle = root.findViewById(R.id.cinema_archive);
                    if (rescanTitle != null) rescanTitle.setText("RE-SCAN CAMERAS");
                    TextView resetTitle = root.findViewById(R.id.spirit_level_calibration);
                    if (resetTitle != null) resetTitle.setText("RESET CAMERA SETTINGS");

                    bindAction(overlay, root, R.id.open_project, ACTION_PROJECT_NAME, listener);
                    bindAction(overlay, root, R.id.cinema_archive, ACTION_RESCAN_CAMERAS, listener);
                    bindAction(overlay, root, R.id.spirit_level_calibration, ACTION_RESET_SETTINGS, listener);

                    hide(root, R.id.stabilizer);
                    hide(root, R.id.hdr_quality_area);
                    hide(root, R.id.wb_mode);
                    hide(root, R.id.exposure_info_view);
                    hide(root, R.id.peaking);
                    hide(root, R.id.peaking_color);
                    hide(root, R.id.remaining_memory_format);
                    hide(root, R.id.audio_setting);
                    hide(root, R.id.camera_key_assign);
                    hide(root, R.id.volume_key_assign);
                    hide(root, R.id.record_button_position);
                    hide(root, R.id.save_current_settings);
                    hide(root, R.id.memory_recall_settings);
                    hide(root, R.id.tutorial);
                    hide(root, R.id.cinemaTips);
                    hide(root, R.id.accessibility);
                    hide(root, R.id.software_license);
                    hide(root, R.id.privacy_policy);

                    View dispCustom = root.findViewById(R.id.disp_custom);
                    if (dispCustom != null) {
                        dispCustom.setOnClickListener(v -> {
                            dismissOverlay(overlay);
                            showDispCustom(activity, selectedGuide, gridEnabled,
                                    histogramEnabled, listener);
                        });
                    }
                });
    }

    private static void showDispCustom(Activity activity, int selectedGuide,
                                       boolean gridEnabled, boolean histogramEnabled,
                                       Listener listener) {
        showRecoveredOverlay(activity, DISP_TAG, R.string.cinema_rec_1st_disp_custom_txt,
                R.layout.dialog_disp_custom, (overlay, root) -> {
                    hide(root, R.id.metered_manual_view);

                    View histogram = root.findViewById(R.id.histogram);
                    TextView histogramValue = root.findViewById(R.id.histogram_value);
                    View frameLine = root.findViewById(R.id.frame_line);
                    TextView frameLineValue = root.findViewById(R.id.frame_line_value);
                    View gridLine = root.findViewById(R.id.grid_line);
                    TextView gridLineValue = root.findViewById(R.id.grid_line_value);

                    if (histogram != null) {
                        histogram.setVisibility(View.VISIBLE);
                        setRowText(histogram, "HISTOGRAM");
                    }
                    if (histogramValue != null) histogramValue.setText(onOff(histogramEnabled));
                    if (frameLineValue != null) {
                        frameLineValue.setText(FRAME_LINE_LABELS.get(safeGuideIndex(selectedGuide)));
                    }
                    if (gridLineValue != null) gridLineValue.setText(onOff(gridEnabled));

                    final boolean[] histogramState = {histogramEnabled};
                    final boolean[] gridState = {gridEnabled};
                    final int[] frameState = {safeGuideIndex(selectedGuide)};

                    if (histogram != null) {
                        histogram.setOnClickListener(v -> {
                            histogramState[0] = !histogramState[0];
                            if (histogramValue != null) histogramValue.setText(onOff(histogramState[0]));
                            if (listener != null) listener.onHistogramChanged(histogramState[0]);
                        });
                    }
                    if (frameLine != null) {
                        frameLine.setOnClickListener(v -> {
                            frameState[0] = (frameState[0] + 1) % FRAME_LINE_LABELS.size();
                            if (frameLineValue != null) {
                                frameLineValue.setText(FRAME_LINE_LABELS.get(frameState[0]));
                            }
                            if (listener != null) listener.onFrameGuideSelected(frameState[0]);
                        });
                    }
                    if (gridLine != null) {
                        gridLine.setOnClickListener(v -> {
                            gridState[0] = !gridState[0];
                            if (gridLineValue != null) gridLineValue.setText(onOff(gridState[0]));
                            if (listener != null) listener.onGridChanged(gridState[0]);
                        });
                    }
                });
    }

    private interface ContentBinder {
        void bind(View overlay, View contentRoot);
    }

    private static void showRecoveredOverlay(Activity activity, String tag, int titleRes,
                                             int contentLayout, ContentBinder binder) {
        if (activity == null || activity.isFinishing()) return;
        FrameLayout host = activity.findViewById(R.id.control_frame);
        if (host == null) return;

        removeOverlay(host, MENU_TAG);
        removeOverlay(host, DISP_TAG);

        View overlay = LayoutInflater.from(activity).inflate(
                R.layout.dialog_setting_base, host, false);
        overlay.setTag(tag);
        host.addView(overlay, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));

        TextView title = overlay.findViewById(R.id.top_title);
        if (title != null) title.setText(titleRes);

        hide(overlay, R.id.setting_view);
        hide(overlay, R.id.alt_button);
        hide(overlay, R.id.ok_button);

        FrameLayout content = overlay.findViewById(R.id.custom_content);
        if (content == null) {
            dismissOverlay(overlay);
            return;
        }
        content.removeAllViews();
        View custom = LayoutInflater.from(activity).inflate(contentLayout, content, false);
        content.addView(custom, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));
        binder.bind(overlay, custom);

        View left = overlay.findViewById(R.id.left);
        View bottom = overlay.findViewById(R.id.bottom);
        View viewfinder = overlay.findViewById(R.id.view_finder_area);
        View.OnClickListener close = v -> dismissOverlay(overlay);
        if (left != null) left.setOnClickListener(close);
        if (bottom != null) bottom.setOnClickListener(close);
        if (viewfinder != null) viewfinder.setOnClickListener(close);
        overlay.setOnClickListener(close);
        overlay.setFocusableInTouchMode(true);
        overlay.setOnKeyListener((v, keyCode, event) -> {
            if (keyCode == KeyEvent.KEYCODE_BACK && event.getAction() == KeyEvent.ACTION_UP) {
                dismissOverlay(overlay);
                return true;
            }
            return false;
        });
        overlay.requestFocus();
    }

    private static void bindAction(View overlay, View root, int viewId, int action, Listener listener) {
        View target = root.findViewById(viewId);
        if (target == null) return;
        target.setClickable(true);
        target.setFocusable(true);
        target.setOnClickListener(v -> {
            dismissOverlay(overlay);
            if (listener != null) listener.onAction(action);
        });
    }

    private static void setRowText(View row, String text) {
        if (!(row instanceof ViewGroup)) return;
        ViewGroup group = (ViewGroup) row;
        if (group.getChildCount() > 0 && group.getChildAt(0) instanceof TextView) {
            ((TextView) group.getChildAt(0)).setText(text);
        }
    }

    private static int safeGuideIndex(int selection) {
        return Math.max(GUIDE_239, Math.min(GUIDE_OFF, selection));
    }

    private static String onOff(boolean enabled) { return enabled ? "ON" : "OFF"; }

    private static void hide(View root, int id) {
        View view = root.findViewById(id);
        if (view != null) view.setVisibility(View.GONE);
    }

    private static void dismissOverlay(View overlay) {
        if (overlay != null && overlay.getParent() instanceof ViewGroup) {
            ((ViewGroup) overlay.getParent()).removeView(overlay);
        }
    }

    private static void removeOverlay(FrameLayout host, String tag) {
        View old = host.findViewWithTag(tag);
        if (old != null) host.removeView(old);
    }
}

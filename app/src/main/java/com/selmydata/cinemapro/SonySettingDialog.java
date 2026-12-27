package com.selmydata.cinemapro;

import android.app.Activity;
import android.app.Dialog;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.List;

/** Uses Sony's recovered settings-dialog shell for Camera2-backed setting pickers. */
final class SonySettingDialog {
    interface OnApply {
        void onApply(int index);
    }

    private SonySettingDialog() {}

    static void show(Activity activity, String title, List<String> options,
                     int selectedIndex, OnApply onApply) {
        if (activity == null || activity.isFinishing() || options == null || options.isEmpty()) {
            return;
        }

        Dialog dialog = new Dialog(activity);
        View root = LayoutInflater.from(activity).inflate(
                R.layout.dialog_setting_content, null, false);
        TextView titleView = root.findViewById(R.id.top_title);
        FrameLayout content = root.findViewById(R.id.custom_content);
        TextView ok = root.findViewById(R.id.ok_button);
        TextView cancel = root.findViewById(R.id.alt_button);
        titleView.setText(title);

        ScrollView scroll = new ScrollView(activity);
        scroll.setFillViewport(true);
        scroll.setVerticalScrollBarEnabled(false);
        LinearLayout rows = new LinearLayout(activity);
        rows.setOrientation(LinearLayout.VERTICAL);
        rows.setPadding(0, dp(activity, 6), 0, dp(activity, 6));
        scroll.addView(rows, new ScrollView.LayoutParams(
                ScrollView.LayoutParams.MATCH_PARENT, ScrollView.LayoutParams.WRAP_CONTENT));
        content.addView(scroll, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));

        final int[] pending = {Math.max(0, Math.min(selectedIndex, options.size() - 1))};
        final TextView[] rowViews = new TextView[options.size()];
        for (int i = 0; i < options.size(); i++) {
            final int index = i;
            TextView row = new TextView(activity);
            row.setText(options.get(i));
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(activity, 18), 0, dp(activity, 18), 0);
            row.setTextSize(14f);
            row.setTypeface(Typeface.create("sans-serif", Typeface.NORMAL));
            row.setMinHeight(dp(activity, 46));
            row.setBackgroundResource(R.drawable.button_background_color_flat);
            rows.addView(row, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, dp(activity, 46)));
            View divider = new View(activity);
            divider.setBackgroundColor(0x55333333);
            rows.addView(divider, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, dp(activity, 1)));
            rowViews[i] = row;
            row.setOnClickListener(v -> {
                pending[0] = index;
                updateSelection(rowViews, pending[0]);
            });
        }
        updateSelection(rowViews, pending[0]);

        ok.setText(activity.getString(R.string.cinema_rec_2nd_button_set_txt));
        cancel.setText(activity.getString(R.string.cinema_rec_2nd_button_cancel_txt));
        cancel.setVisibility(View.VISIBLE);
        cancel.setOnClickListener(v -> dialog.dismiss());
        ok.setOnClickListener(v -> {
            if (onApply != null) onApply.onApply(pending[0]);
            dialog.dismiss();
        });

        dialog.setContentView(root);
        dialog.setCancelable(true);
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            window.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
            WindowManager.LayoutParams attrs = window.getAttributes();
            attrs.dimAmount = 0.68f;
            attrs.gravity = Gravity.CENTER;
            attrs.width = Math.min(dp(activity, 460),
                    activity.getResources().getDisplayMetrics().widthPixels - dp(activity, 28));
            attrs.height = Math.min(dp(activity, 340),
                    activity.getResources().getDisplayMetrics().heightPixels - dp(activity, 24));
            window.setAttributes(attrs);
        }
        dialog.show();
        if (dialog.getWindow() != null) {
            dialog.getWindow().setLayout(
                    Math.min(dp(activity, 460),
                            activity.getResources().getDisplayMetrics().widthPixels - dp(activity, 28)),
                    Math.min(dp(activity, 340),
                            activity.getResources().getDisplayMetrics().heightPixels - dp(activity, 24)));
        }
    }

    private static void updateSelection(TextView[] rows, int selected) {
        for (int i = 0; i < rows.length; i++) {
            boolean active = i == selected;
            rows[i].setTextColor(active ? 0xFFFFAA00 : 0xFFE6E6E6);
            rows[i].setTypeface(Typeface.create("sans-serif",
                    active ? Typeface.BOLD : Typeface.NORMAL));
            rows[i].setAlpha(active ? 1f : 0.82f);
        }
    }

    private static int dp(Activity activity, int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }
}

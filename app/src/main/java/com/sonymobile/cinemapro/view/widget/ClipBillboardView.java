package com.sonymobile.cinemapro.view.widget;

import android.app.AlertDialog;
import android.content.Intent;
import android.graphics.Bitmap;
import android.media.MediaMetadataRetriever;
import android.net.Uri;
import android.os.Environment;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import androidx.core.content.FileProvider;

import com.selmydata.cinemapro.R;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;

/** Recovered Sony clip strip populated by recorded Cinema Pro MP4s. */
public final class ClipBillboardView extends LinearLayout {
    private LinearLayout thumbnails;
    private TextView allClips;
    private final List<File> clips = new ArrayList<>();

    public ClipBillboardView(android.content.Context context) { this(context, null); }
    public ClipBillboardView(android.content.Context context, AttributeSet attrs) {
        this(context, attrs, 0);
    }
    public ClipBillboardView(android.content.Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        LayoutInflater.from(context).inflate(R.layout.view_clip_billbord, this, true);
    }

    @Override protected void onFinishInflate() {
        super.onFinishInflate();
        thumbnails = findViewById(R.id.thumbnail_container);
        allClips = findViewById(R.id.all_clips);
        if (allClips != null) allClips.setOnClickListener(v -> showAllClips());
        refreshClips();
    }

    public void refreshClips() {
        if (thumbnails == null) return;
        thumbnails.removeAllViews();
        clips.clear();
        File root = getContext().getExternalFilesDir(Environment.DIRECTORY_MOVIES);
        File folder = root == null ? null : new File(root, "CinemaPro");
        File[] files = folder == null ? null : folder.listFiles(
                (dir, name) -> name != null && name.toLowerCase().endsWith(".mp4"));
        if (files != null) {
            Arrays.sort(files, Comparator.comparingLong(File::lastModified).reversed());
            clips.addAll(Arrays.asList(files));
        }
        if (allClips != null) allClips.setAlpha(clips.isEmpty() ? 0.45f : 1f);

        int count = Math.min(5, clips.size());
        for (int i = 0; i < count; i++) {
            File file = clips.get(i);
            View item = LayoutInflater.from(getContext()).inflate(
                    R.layout.view_clip_billboard_item, thumbnails, false);
            ImageView thumbnail = item.findViewById(R.id.thumbnail);
            Bitmap bitmap = extractFrame(file);
            if (bitmap != null) thumbnail.setImageBitmap(bitmap);
            else thumbnail.setBackgroundColor(0xFF252525);
            item.setContentDescription(file.getName());
            item.setOnClickListener(v -> openClip(file));
            thumbnails.addView(item);
        }
    }

    private Bitmap extractFrame(File file) {
        MediaMetadataRetriever retriever = new MediaMetadataRetriever();
        try {
            retriever.setDataSource(file.getAbsolutePath());
            return retriever.getFrameAtTime(0, MediaMetadataRetriever.OPTION_CLOSEST_SYNC);
        } catch (RuntimeException e) {
            return null;
        } finally {
            try { retriever.release(); } catch (IOException | RuntimeException ignored) {}
        }
    }

    private void showAllClips() {
        if (clips.isEmpty()) {
            Toast.makeText(getContext(), "No recorded clips yet", Toast.LENGTH_SHORT).show();
            return;
        }
        String[] names = new String[clips.size()];
        for (int i = 0; i < clips.size(); i++) names[i] = clips.get(i).getName();
        new AlertDialog.Builder(getContext())
                .setTitle("CLIPS")
                .setItems(names, (dialog, which) -> openClip(clips.get(which)))
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private void openClip(File file) {
        try {
            Uri uri = FileProvider.getUriForFile(getContext(),
                    getContext().getPackageName() + ".fileprovider", file);
            Intent intent = new Intent(Intent.ACTION_VIEW);
            intent.setDataAndType(uri, "video/mp4");
            intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            getContext().startActivity(intent);
        } catch (Exception e) {
            Toast.makeText(getContext(), "No video player available", Toast.LENGTH_SHORT).show();
        }
    }
}

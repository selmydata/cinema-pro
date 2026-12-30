package com.sonymobile.cinemapro.view.widget;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.media.MediaMetadataRetriever;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Environment;
import android.util.AttributeSet;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import android.widget.VideoView;

import com.selmydata.cinemapro.R;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;

/** Recovered Sony clip strip backed by a combined, in-app still/video reel. */
public final class ClipBillboardView extends LinearLayout {
    private static final int TYPE_VIDEO = 1;
    private static final int TYPE_STILL = 2;
    private static final String APP_FOLDER = "CinemaPro";

    private LinearLayout thumbnails;
    private TextView allClips;
    private final List<File> mediaFiles = new ArrayList<>();
    private String activeProjectName = "Cinema Pro";

    public ClipBillboardView(Context context) { this(context, null); }
    public ClipBillboardView(Context context, AttributeSet attrs) {
        this(context, attrs, 0);
    }
    public ClipBillboardView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        android.view.LayoutInflater.from(context).inflate(R.layout.view_clip_billbord, this, true);
    }

    @Override protected void onFinishInflate() {
        super.onFinishInflate();
        thumbnails = findViewById(R.id.thumbnail_container);
        allClips = findViewById(R.id.all_clips);
        if (allClips != null) allClips.setOnClickListener(v -> showAllFiles());
        refreshClips();
    }

    public void setProjectName(String name) {
        String next = safeFolderName(name);
        if (next.equals(activeProjectName)) return;
        activeProjectName = next;
        refreshClips();
    }

    /** Includes video clips and grabbed stills from this project, newest first. */
    public void refreshClips() {
        if (thumbnails == null) return;
        thumbnails.removeAllViews();
        mediaFiles.clear();

        File moviesRoot = getContext().getExternalFilesDir(Environment.DIRECTORY_MOVIES);
        File picturesRoot = getContext().getExternalFilesDir(Environment.DIRECTORY_PICTURES);
        File moviesBase = moviesRoot == null
                ? new File(getContext().getFilesDir(), "Movies/" + APP_FOLDER)
                : new File(moviesRoot, APP_FOLDER);
        File picturesBase = picturesRoot == null
                ? new File(getContext().getFilesDir(), "Pictures/" + APP_FOLDER)
                : new File(picturesRoot, APP_FOLDER);
        addMediaFrom(projectFolder(moviesBase), TYPE_VIDEO);
        addMediaFrom(projectFolder(picturesBase), TYPE_STILL);
        // Older releases stored all media directly under the default project folders.
        if ("Cinema_Pro".equals(activeProjectName)) {
            addMediaFrom(moviesBase, TYPE_VIDEO);
            addMediaFrom(picturesBase, TYPE_STILL);
        }
        mediaFiles.sort(Comparator.comparingLong(File::lastModified).reversed());

        if (allClips != null) {
            allClips.setAlpha(mediaFiles.isEmpty() ? 0.45f : 1f);
            allClips.setEnabled(!mediaFiles.isEmpty());
            allClips.setContentDescription("All files, " + mediaFiles.size() + " items");
        }

        int count = Math.min(5, mediaFiles.size());
        for (int i = 0; i < count; i++) {
            final File file = mediaFiles.get(i);
            View item = android.view.LayoutInflater.from(getContext()).inflate(
                    R.layout.view_clip_billboard_item, thumbnails, false);
            ImageView thumbnail = item.findViewById(R.id.thumbnail);
            Bitmap bitmap = createThumbnail(file);
            if (bitmap != null) {
                thumbnail.setImageBitmap(bitmap);
            } else {
                thumbnail.setBackgroundColor(0xFF252525);
            }
            item.setContentDescription((isVideo(file) ? "Video " : "Still image ")
                    + file.getName());
            item.setOnClickListener(v -> openMedia(file));
            thumbnails.addView(item);
        }
    }

    private File projectFolder(File base) {
        return base == null ? null : new File(base, activeProjectName);
    }

    private static String safeFolderName(String value) {
        if (value == null || value.trim().isEmpty()) return "Cinema_Pro";
        String safe = value.trim().replaceAll("[^A-Za-z0-9._-]+", "_")
                .replaceAll("^\\.+", "");
        return safe.isEmpty() ? "Cinema_Pro" : safe;
    }

    private void addMediaFrom(File folder, int type) {
        File[] files = folder == null ? null : folder.listFiles((dir, name) -> {
            if (name == null) return false;
            String lower = name.toLowerCase(Locale.US);
            return type == TYPE_VIDEO ? lower.endsWith(".mp4")
                    : lower.endsWith(".jpg") || lower.endsWith(".jpeg")
                    || lower.endsWith(".png");
        });
        if (files != null) mediaFiles.addAll(Arrays.asList(files));
    }

    private static boolean isVideo(File file) {
        return file != null && file.getName().toLowerCase(Locale.US).endsWith(".mp4");
    }

    private Bitmap decodeStillForViewer(File file) {
        BitmapFactory.Options bounds = new BitmapFactory.Options();
        bounds.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(file.getAbsolutePath(), bounds);
        int maxWidth = Math.max(1, getResources().getDisplayMetrics().widthPixels);
        int maxHeight = Math.max(1, getResources().getDisplayMetrics().heightPixels);
        int sample = 1;
        while (bounds.outWidth / sample > maxWidth
                || bounds.outHeight / sample > maxHeight) {
            sample *= 2;
        }
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inSampleSize = sample;
        try {
            return BitmapFactory.decodeFile(file.getAbsolutePath(), options);
        } catch (RuntimeException e) {
            return null;
        }
    }

    private Bitmap createThumbnail(File file) {
        if (isVideo(file)) return extractVideoFrame(file, 0L, 480, 270);
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(file.getAbsolutePath(), options);
        int sample = 1;
        while (options.outWidth / sample > 480 || options.outHeight / sample > 270) {
            sample *= 2;
        }
        options.inJustDecodeBounds = false;
        options.inSampleSize = sample;
        try {
            return BitmapFactory.decodeFile(file.getAbsolutePath(), options);
        } catch (RuntimeException e) {
            return null;
        }
    }

    private Bitmap extractVideoFrame(File file, long timeUs, int maxWidth, int maxHeight) {
        MediaMetadataRetriever retriever = new MediaMetadataRetriever();
        try {
            retriever.setDataSource(file.getAbsolutePath());
            Bitmap frame = retriever.getFrameAtTime(timeUs,
                    MediaMetadataRetriever.OPTION_CLOSEST_SYNC);
            if (frame == null) return null;
            float scale = Math.min(1f, Math.min(maxWidth / (float) frame.getWidth(),
                    maxHeight / (float) frame.getHeight()));
            if (scale >= 1f) return frame;
            Bitmap scaled = Bitmap.createScaledBitmap(frame,
                    Math.max(1, Math.round(frame.getWidth() * scale)),
                    Math.max(1, Math.round(frame.getHeight() * scale)), true);
            if (scaled != frame) frame.recycle();
            return scaled;
        } catch (RuntimeException e) {
            return null;
        } finally {
            try { retriever.release(); } catch (IOException | RuntimeException ignored) {}
        }
    }

    public void openAllFiles() {
        refreshClips();
        showAllFiles();
    }

    private void showAllFiles() {
        if (mediaFiles.isEmpty()) {
            Toast.makeText(getContext(), "No clips or grabbed stills yet",
                    Toast.LENGTH_SHORT).show();
            return;
        }
        String[] names = new String[mediaFiles.size()];
        for (int i = 0; i < mediaFiles.size(); i++) {
            File file = mediaFiles.get(i);
            names[i] = (isVideo(file) ? "▶  " : "▣  ") + file.getName();
        }
        new AlertDialog.Builder(getContext())
                .setTitle("ALL FILES")
                .setItems(names, (dialog, which) -> openMedia(mediaFiles.get(which)))
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private void openMedia(File file) {
        refreshClips();
        int index = mediaFiles.indexOf(file);
        if (index < 0) {
            Toast.makeText(getContext(), "This item is no longer available",
                    Toast.LENGTH_SHORT).show();
            return;
        }
        showViewer(index);
    }

    private void showViewer(int startIndex) {
        if (mediaFiles.isEmpty()) return;
        Dialog dialog = new Dialog(getContext(), android.R.style.Theme_Black_NoTitleBar_Fullscreen);
        FrameLayout root = new FrameLayout(getContext());
        root.setBackgroundColor(Color.BLACK);

        ImageView stillView = new ImageView(getContext());
        stillView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        stillView.setClickable(true);
        root.addView(stillView, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        VideoView videoView = new VideoView(getContext());
        root.addView(videoView, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        stillView.setVisibility(View.GONE);
        videoView.setVisibility(View.GONE);

        LinearLayout top = new LinearLayout(getContext());
        top.setGravity(Gravity.CENTER_VERTICAL);
        top.setPadding(dp(14), dp(6), dp(10), dp(6));
        top.setBackgroundColor(0x99000000);
        FrameLayout.LayoutParams topParams = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(54), Gravity.TOP);
        root.addView(top, topParams);

        TextView name = label("", 12, Color.WHITE);
        name.setSingleLine(true);
        name.setEllipsize(android.text.TextUtils.TruncateAt.MIDDLE);
        top.addView(name, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.MATCH_PARENT, 1f));
        TextView close = button("CLOSE");
        top.addView(close, new LinearLayout.LayoutParams(dp(76),
                ViewGroup.LayoutParams.MATCH_PARENT));

        LinearLayout bottom = new LinearLayout(getContext());
        bottom.setGravity(Gravity.CENTER);
        bottom.setPadding(dp(10), dp(5), dp(10), dp(5));
        bottom.setBackgroundColor(0xAA000000);
        FrameLayout.LayoutParams bottomParams = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(58), Gravity.BOTTOM);
        root.addView(bottom, bottomParams);

        TextView previous = button("‹");
        TextView playback = button("PLAY / PAUSE");
        TextView grabFrame = button("GRAB FRAME");
        TextView next = button("›");
        bottom.addView(previous, new LinearLayout.LayoutParams(dp(58),
                ViewGroup.LayoutParams.MATCH_PARENT));
        bottom.addView(playback, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.MATCH_PARENT, 1f));
        bottom.addView(grabFrame, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.MATCH_PARENT, 1f));
        bottom.addView(next, new LinearLayout.LayoutParams(dp(58),
                ViewGroup.LayoutParams.MATCH_PARENT));

        final int[] current = {Math.max(0, Math.min(mediaFiles.size() - 1, startIndex))};
        final boolean[] still = {false};
        Runnable[] renderItem = new Runnable[1];
        renderItem[0] = () -> {
            if (mediaFiles.isEmpty()) {
                dialog.dismiss();
                return;
            }
            current[0] = Math.max(0, Math.min(mediaFiles.size() - 1, current[0]));
            File selected = mediaFiles.get(current[0]);
            name.setText(String.format(Locale.US, "%d / %d  ·  %s",
                    current[0] + 1, mediaFiles.size(), selected.getName()));
            videoView.stopPlayback();
            if (isVideo(selected)) {
                still[0] = false;
                stillView.setVisibility(View.GONE);
                videoView.setVisibility(View.VISIBLE);
                playback.setEnabled(true);
                grabFrame.setEnabled(true);
                playback.setText("PAUSE");
                videoView.setVideoURI(Uri.fromFile(selected));
                videoView.setOnPreparedListener(player -> {
                    player.setLooping(true);
                    videoView.start();
                });
                videoView.setOnErrorListener((player, what, extra) -> {
                    Toast.makeText(getContext(), "Could not play this video",
                            Toast.LENGTH_SHORT).show();
                    return true;
                });
            } else {
                still[0] = true;
                videoView.setVisibility(View.GONE);
                stillView.setVisibility(View.VISIBLE);
                Bitmap bitmap = decodeStillForViewer(selected);
                stillView.setImageBitmap(bitmap);
                playback.setText("STILL");
                playback.setEnabled(false);
                grabFrame.setEnabled(false);
            }
        };

        View.OnClickListener previousAction = v -> {
            current[0] = (current[0] - 1 + mediaFiles.size()) % mediaFiles.size();
            renderItem[0].run();
        };
        View.OnClickListener nextAction = v -> {
            current[0] = (current[0] + 1) % mediaFiles.size();
            renderItem[0].run();
        };
        previous.setOnClickListener(previousAction);
        next.setOnClickListener(nextAction);
        close.setOnClickListener(v -> dialog.dismiss());
        playback.setOnClickListener(v -> {
            if (videoView.isPlaying()) {
                videoView.pause();
                playback.setText("PLAY");
            } else {
                videoView.start();
                playback.setText("PAUSE");
            }
        });
        grabFrame.setOnClickListener(v -> {
            if (still[0] || mediaFiles.isEmpty()) return;
            File source = mediaFiles.get(current[0]);
            Bitmap frame = extractVideoFrame(source,
                    Math.max(0, videoView.getCurrentPosition()) * 1000L, 4096, 2160);
            if (frame == null) {
                Toast.makeText(getContext(), "Could not extract this video frame",
                        Toast.LENGTH_SHORT).show();
                return;
            }
            saveGrabbedStill(frame);
            frame.recycle();
        });

        android.view.GestureDetector swipe = new android.view.GestureDetector(getContext(),
                new android.view.GestureDetector.SimpleOnGestureListener() {
                    @Override public boolean onFling(android.view.MotionEvent first,
                            android.view.MotionEvent second, float velocityX, float velocityY) {
                        float dx = second.getX() - first.getX();
                        float dy = second.getY() - first.getY();
                        if (Math.abs(dx) > dp(72) && Math.abs(dx) > Math.abs(dy) * 1.25f) {
                            if (dx < 0) nextAction.onClick(root);
                            else previousAction.onClick(root);
                            return true;
                        }
                        return false;
                    }
                });
        stillView.setOnTouchListener((v, event) -> swipe.onTouchEvent(event));
        videoView.setOnTouchListener((v, event) -> swipe.onTouchEvent(event));

        dialog.setContentView(root);
        dialog.setOnDismissListener(ignored -> {
            videoView.stopPlayback();
            refreshClips();
        });
        dialog.show();
        if (dialog.getWindow() != null) {
            dialog.getWindow().setBackgroundDrawable(new ColorDrawable(Color.BLACK));
            dialog.getWindow().setLayout(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.MATCH_PARENT);
            dialog.getWindow().getDecorView().setSystemUiVisibility(
                    View.SYSTEM_UI_FLAG_FULLSCREEN | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                            | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY);
        }
        renderItem[0].run();
    }

    private void saveGrabbedStill(Bitmap bitmap) {
        File root = getContext().getExternalFilesDir(Environment.DIRECTORY_PICTURES);
        File base = root == null ? new File(getContext().getFilesDir(),
                "Pictures/" + APP_FOLDER) : new File(root, APP_FOLDER);
        File folder = new File(base, activeProjectName);
        if (!folder.exists() && !folder.mkdirs()) {
            Toast.makeText(getContext(), "Could not create still-image folder",
                    Toast.LENGTH_SHORT).show();
            return;
        }
        File file = new File(folder, "CinemaPro-Grab-" + System.currentTimeMillis() + ".jpg");
        try (FileOutputStream output = new FileOutputStream(file)) {
            if (!bitmap.compress(Bitmap.CompressFormat.JPEG, 95, output)) {
                throw new IOException("JPEG encoder returned false");
            }
            Toast.makeText(getContext(), "Still saved: " + file.getName(),
                    Toast.LENGTH_SHORT).show();
        } catch (IOException e) {
            Toast.makeText(getContext(), "Could not save still: " + e.getMessage(),
                    Toast.LENGTH_SHORT).show();
        }
    }

    private TextView label(String text, float size, int color) {
        TextView view = new TextView(getContext());
        view.setText(text);
        view.setTextColor(color);
        view.setTextSize(size);
        view.setGravity(Gravity.CENTER_VERTICAL);
        view.setPadding(dp(8), 0, dp(8), 0);
        return view;
    }

    private TextView button(String text) {
        TextView view = label(text, 12, Color.WHITE);
        view.setGravity(Gravity.CENTER);
        view.setBackground(new ColorDrawable(0xFF25252B));
        view.setClickable(true);
        view.setFocusable(true);
        return view;
    }

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }
}

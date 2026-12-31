package com.sonymobile.cinemapro.view.widget;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.ContentValues;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.media.MediaMetadataRetriever;
import android.media.MediaPlayer;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.os.Environment;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.MediaStore;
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
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Recovered Sony clip strip backed by a combined, in-app still/video reel. */
public final class ClipBillboardView extends LinearLayout {
    private static final int TYPE_VIDEO = 1;
    private static final int TYPE_STILL = 2;
    private static final String APP_FOLDER = "CinemaPro";

    private LinearLayout thumbnails;
    private TextView allClips;
    private final List<File> mediaFiles = new ArrayList<>();
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ExecutorService mediaWorker = Executors.newSingleThreadExecutor(runnable -> {
        Thread thread = new Thread(runnable, "CinemaPro-ReelMedia");
        thread.setDaemon(true);
        return thread;
    });
    private String activeProjectName = "Cinema Pro";
    private Dialog viewerDialog;
    private int refreshGeneration;
    private volatile boolean closed;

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
        if (closed || thumbnails == null) return;
        final int generation = ++refreshGeneration;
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
            thumbnail.setBackgroundColor(0xFF252525);
            item.setContentDescription((isVideo(file) ? "Video " : "Still image ")
                    + file.getName());
            item.setOnClickListener(v -> openMedia(file));
            thumbnails.addView(item);

            try {
                mediaWorker.execute(() -> {
                    Bitmap decoded = null;
                    try {
                        decoded = createThumbnail(file);
                    } catch (OutOfMemoryError | RuntimeException error) {
                        android.util.Log.w("CinemaProReel",
                                "Could not decode thumbnail for " + file.getName(), error);
                    }
                    Bitmap result = decoded;
                    main.post(() -> {
                        if (result == null) return;
                        if (closed || generation != refreshGeneration
                                || item.getParent() != thumbnails || !mediaFiles.contains(file)) {
                            result.recycle();
                            return;
                        }
                        thumbnail.setImageBitmap(result);
                    });
                });
            } catch (java.util.concurrent.RejectedExecutionException ignored) {
                // The Activity may be shutting down while the reel is refreshing.
            }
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
        } catch (RuntimeException | OutOfMemoryError e) {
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
        } catch (RuntimeException | OutOfMemoryError e) {
            return null;
        }
    }

    private Bitmap extractVideoFrame(File file, long timeUs, int maxWidth, int maxHeight) {
        MediaMetadataRetriever retriever = new MediaMetadataRetriever();
        Bitmap frame = null;
        try {
            retriever.setDataSource(file.getAbsolutePath());
            frame = retriever.getFrameAtTime(timeUs,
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
        } catch (RuntimeException | OutOfMemoryError e) {
            if (frame != null && !frame.isRecycled()) frame.recycle();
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
        viewerDialog = dialog;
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
        final int[] imageGeneration = {0};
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
                imageGeneration[0]++;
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
                stillView.setImageDrawable(null);
                playback.setText("STILL");
                playback.setEnabled(false);
                grabFrame.setEnabled(false);
                final int request = ++imageGeneration[0];
                try {
                    mediaWorker.execute(() -> {
                        Bitmap decoded = decodeStillForViewer(selected);
                        main.post(() -> {
                            if (decoded == null) return;
                            if (closed || !dialog.isShowing() || request != imageGeneration[0]
                                    || current[0] >= mediaFiles.size()
                                    || !selected.equals(mediaFiles.get(current[0]))) {
                                decoded.recycle();
                                return;
                            }
                            stillView.setImageBitmap(decoded);
                        });
                    });
                } catch (java.util.concurrent.RejectedExecutionException ignored) {
                    // No more media work is accepted during Activity teardown.
                }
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
            String projectName = activeProjectName;
            long timestampUs = Math.max(0, videoView.getCurrentPosition()) * 1000L;
            grabFrame.setEnabled(false);
            try {
                mediaWorker.execute(() -> {
                    Bitmap frame = null;
                    try {
                        frame = extractVideoFrame(source, timestampUs, 3840, 2160);
                        if (frame == null) throw new IOException("Could not decode video frame");
                        saveGrabbedStill(frame, projectName);
                    } catch (IOException | RuntimeException | OutOfMemoryError error) {
                        android.util.Log.e("CinemaProReel", "Frame grab failed", error);
                        main.post(() -> Toast.makeText(getContext(),
                                "Could not save this video frame",
                                Toast.LENGTH_SHORT).show());
                    } finally {
                        if (frame != null && !frame.isRecycled()) frame.recycle();
                    }
                    main.post(() -> {
                        if (!closed && dialog.isShowing()) grabFrame.setEnabled(!still[0]);
                    });
                });
            } catch (java.util.concurrent.RejectedExecutionException ignored) {
                grabFrame.setEnabled(true);
            }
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
            imageGeneration[0]++;
            videoView.stopPlayback();
            if (viewerDialog == dialog) viewerDialog = null;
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

    private void saveGrabbedStill(Bitmap bitmap, String projectName) throws IOException {
        File root = getContext().getExternalFilesDir(Environment.DIRECTORY_PICTURES);
        File base = root == null ? new File(getContext().getFilesDir(),
                "Pictures/" + APP_FOLDER) : new File(root, APP_FOLDER);
        File folder = new File(base, projectName);
        if (!folder.exists() && !folder.mkdirs()) {
            throw new IOException("Could not create still-image folder");
        }
        File file = new File(folder, "CinemaPro-Grab-" + System.currentTimeMillis() + ".jpg");
        try (FileOutputStream output = new FileOutputStream(file)) {
            if (!bitmap.compress(Bitmap.CompressFormat.JPEG, 95, output)) {
                throw new IOException("JPEG encoder returned false");
            }
            output.flush();
        }
        try {
            publishStillToGallery(file, projectName);
        } catch (RuntimeException | IOException e) {
            android.util.Log.w("CinemaProReel",
                    "Grabbed still saved privately; gallery indexing failed", e);
        }
        main.post(() -> {
            if (closed) return;
            refreshClips();
            Toast.makeText(getContext(), "Still saved: " + file.getName(),
                    Toast.LENGTH_SHORT).show();
        });
    }

    private void publishStillToGallery(File source, String projectName) throws IOException {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
            MediaScannerConnection.scanFile(getContext(), new String[]{source.getAbsolutePath()},
                    new String[]{"image/jpeg"}, null);
            return;
        }
        ContentValues values = new ContentValues();
        values.put(MediaStore.Images.Media.DISPLAY_NAME, source.getName());
        values.put(MediaStore.Images.Media.MIME_TYPE, "image/jpeg");
        values.put(MediaStore.Images.Media.RELATIVE_PATH,
                Environment.DIRECTORY_PICTURES + "/CinemaPro/" + projectName);
        values.put(MediaStore.Images.Media.IS_PENDING, 1);
        Uri item = getContext().getContentResolver().insert(
                MediaStore.Images.Media.EXTERNAL_CONTENT_URI, values);
        if (item == null) throw new IOException("MediaStore refused the still image");
        try (InputStream input = new FileInputStream(source);
             OutputStream output = getContext().getContentResolver().openOutputStream(item)) {
            if (output == null) throw new IOException("Could not open still output stream");
            byte[] buffer = new byte[16 * 1024];
            int read;
            while ((read = input.read(buffer)) != -1) output.write(buffer, 0, read);
            output.flush();
            ContentValues publish = new ContentValues();
            publish.put(MediaStore.Images.Media.IS_PENDING, 0);
            getContext().getContentResolver().update(item, publish, null, null);
        } catch (IOException | RuntimeException e) {
            getContext().getContentResolver().delete(item, null, null);
            throw e;
        }
    }

    /** Release the viewer and worker when the owning Activity is destroyed. */
    public void close() {
        closed = true;
        refreshGeneration++;
        if (viewerDialog != null) {
            try { viewerDialog.dismiss(); } catch (RuntimeException ignored) {}
            viewerDialog = null;
        }
        mediaWorker.shutdownNow();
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

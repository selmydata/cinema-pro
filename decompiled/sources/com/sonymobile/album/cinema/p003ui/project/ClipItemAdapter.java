package com.sonymobile.album.cinema.p003ui.project;

import android.content.Context;
import android.content.res.Resources;
import android.util.DisplayMetrics;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.common.app.LazyLoader;
import com.sonymobile.album.cinema.common.app.LazyLoaderManager;
import com.sonymobile.album.cinema.common.widget.CheckableConstraintLayout;
import com.sonymobile.album.cinema.common.widget.ItemChoiceHelper;
import com.sonymobile.album.cinema.common.widget.ItemClickHelper;
import com.sonymobile.album.cinema.common.widget.SortedMapAdapter;
import com.sonymobile.album.cinema.p003ui.common.ComparableItem;
import com.sonymobile.album.cinema.p003ui.common.ImageThumbnailLoader;
import com.sonymobile.album.cinema.p003ui.common.ScreenGrabItem;
import com.sonymobile.album.cinema.p003ui.common.Thumbnail;
import com.sonymobile.album.cinema.p003ui.common.VideoThumbnailLoader;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.media.ContentRecordSettingsItem;
import com.sonymobile.cinemapro.common.util.media.parameter.Fps;
import com.sonymobile.cinemapro.common.util.media.parameter.Look;
import com.sonymobile.cinemapro.common.util.project.MemoryCacheManager;
import com.sonymobile.cinemapro.common.util.project.ProjectInfo;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
class ClipItemAdapter extends SortedMapAdapter<String, ComparableItem, BaseItemViewHolder> {
    private static final int CENTIS_IN_MILLIS = 10;
    private static final long HOUR_IN_MILLIS = 3600000;
    private static final String KEY_SCREEN_GRAB_ITEM = "screen_grab";
    private static final long MINUTE_IN_MILLIS = 60000;
    private static final int SECOND_IN_MILLIS = 1000;
    private static final int THUMBNAIL_SIZE = 512;
    public static final int VIEW_TYPE_CLIP_ITEM = 1;
    public static final int VIEW_TYPE_SCREEN_GRAB_ITEM = 0;
    private final String CAPTURE_RATE_LOADER_TAG;
    private final MemoryCacheManager mCacheManager;
    private final LazyLoaderManager mCaptureRateLoaderManager;
    private ItemChoiceHelper mItemChoiceHelper;
    private final LazyLoaderManager mLoaderManager;
    private ProjectInfo mProjectInfo;

    public ClipItemAdapter(LazyLoaderManager lazyLoaderManager, LazyLoaderManager lazyLoaderManager2, MemoryCacheManager memoryCacheManager) {
        super(ComparableItem.class);
        this.CAPTURE_RATE_LOADER_TAG = getClass().getSimpleName();
        this.mLoaderManager = lazyLoaderManager;
        this.mCaptureRateLoaderManager = lazyLoaderManager2;
        this.mCacheManager = memoryCacheManager;
    }

    public void setItemChoiceHelper(ItemChoiceHelper itemChoiceHelper) {
        this.mItemChoiceHelper = itemChoiceHelper;
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter, androidx.recyclerview.widget.RecyclerView.Adapter
    public void onAttachedToRecyclerView(RecyclerView recyclerView) {
        super.onAttachedToRecyclerView(recyclerView);
        ItemChoiceHelper itemChoiceHelper = this.mItemChoiceHelper;
        if (itemChoiceHelper != null) {
            itemChoiceHelper.attachToAdapter(this);
        }
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter, androidx.recyclerview.widget.RecyclerView.Adapter
    public void onDetachedFromRecyclerView(RecyclerView recyclerView) {
        super.onDetachedFromRecyclerView(recyclerView);
        ItemChoiceHelper itemChoiceHelper = this.mItemChoiceHelper;
        if (itemChoiceHelper != null) {
            itemChoiceHelper.detachFromAdapter();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemViewType(int i) {
        ComparableItem comparableItem = get(i);
        if (comparableItem instanceof ScreenGrabItem) {
            return 0;
        }
        if (comparableItem instanceof ClipItem) {
            return 1;
        }
        throw new IllegalArgumentException();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public BaseItemViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        if (i == 0) {
            return ScreenGrabItemViewHolder.inflate(LayoutInflater.from(getContext()), viewGroup);
        }
        if (i == 1) {
            return ClipItemViewHolder.inflate(getContext(), viewGroup);
        }
        throw new IllegalArgumentException();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(BaseItemViewHolder baseItemViewHolder, int i) {
        int itemViewType = baseItemViewHolder.getItemViewType();
        if (itemViewType == 0) {
            onBindViewHolder((ScreenGrabItemViewHolder) baseItemViewHolder, i);
        } else {
            if (itemViewType == 1) {
                onBindViewHolder((ClipItemViewHolder) baseItemViewHolder, i);
                return;
            }
            throw new IllegalArgumentException();
        }
    }

    private void onBindViewHolder(ScreenGrabItemViewHolder screenGrabItemViewHolder, int i) {
        View view = screenGrabItemViewHolder.itemView;
        ItemChoiceHelper itemChoiceHelper = this.mItemChoiceHelper;
        view.setEnabled(itemChoiceHelper == null || itemChoiceHelper.getChoiceMode() == 0);
        ScreenGrabItem screenGrabItem = (ScreenGrabItem) get(i);
        Thumbnail thumbnail = (Thumbnail) this.mCacheManager.get(getThumbnailCacheKey(screenGrabItem));
        screenGrabItemViewHolder.thumbnail.setImageDrawable(thumbnail);
        screenGrabItemViewHolder.loader = null;
        if (thumbnail == null) {
            screenGrabItemViewHolder.loader = getLoader(screenGrabItem);
            this.mLoaderManager.submit(screenGrabItem.latestScreenGrabDisplayName, screenGrabItemViewHolder.loader, getLoaderCallbacks(screenGrabItem));
        } else {
            screenGrabItemViewHolder.thumbnail.setScaleType(thumbnail.corrupted ? ImageView.ScaleType.CENTER : ImageView.ScaleType.CENTER_CROP);
        }
        screenGrabItemViewHolder.number_of_items.setText(getContext().getResources().getQuantityString(C0877R.plurals.cine_arch_panel_number_grab_txt, screenGrabItem.numberOfScreenGrabs, Integer.valueOf(screenGrabItem.numberOfScreenGrabs)));
    }

    private void onBindViewHolder(ClipItemViewHolder clipItemViewHolder, int i) {
        ClipItem clipItem = (ClipItem) get(i);
        ItemChoiceHelper itemChoiceHelper = this.mItemChoiceHelper;
        if (itemChoiceHelper != null) {
            int checkedItemOrder = itemChoiceHelper.getCheckedItemOrder(i);
            boolean z = checkedItemOrder != -1;
            clipItemViewHolder.frame.setChecked(z);
            clipItemViewHolder.selection_order.setText(z ? String.valueOf(checkedItemOrder + 1) : null);
        }
        if (clipItem.title.startsWith(Constants.CLIP_FILE_PREFIX) && clipItem.title.length() >= 19) {
            clipItemViewHolder.title.setText(clipItem.title.substring(16, 19));
        } else {
            clipItemViewHolder.title.setText(clipItem.title);
        }
        ContentRecordSettingsItem contentRecordSettingsItem = clipItem.contentRecordSettingsItem;
        if (contentRecordSettingsItem != null) {
            int shortStringResId = Look.getShortStringResId(contentRecordSettingsItem.getLook());
            if (shortStringResId != -1) {
                clipItemViewHolder.look.setText(shortStringResId);
            } else {
                clipItemViewHolder.look.setText((CharSequence) null);
            }
        }
        long j = clipItem.duration / HOUR_IN_MILLIS;
        long j2 = (clipItem.duration % HOUR_IN_MILLIS) / MINUTE_IN_MILLIS;
        long j3 = (clipItem.duration % MINUTE_IN_MILLIS) / 1000;
        long jCeil = (clipItem.duration % 1000) / 10;
        ProjectInfo projectInfo = this.mProjectInfo;
        if (projectInfo != null && projectInfo.fpsValue > 0.0d) {
            jCeil = (int) Math.ceil((clipItem.duration % 1000) / (1000.0d / this.mProjectInfo.fpsValue));
        }
        clipItemViewHolder.taken_date.setText(getContext().getString(C0877R.string.cine_arch_dnt_clip_taken_date_format_txt, Long.valueOf(clipItem.dateTaken)));
        clipItemViewHolder.duration.setText(getContext().getString(C0877R.string.cine_arch_dnt_clip_duration_format_txt, Long.valueOf(j), Long.valueOf(j2), Long.valueOf(j3), Long.valueOf(jCeil)));
        clipItemViewHolder.flag.setVisibility(clipItem.flagged ? 0 : 4);
        Thumbnail thumbnail = (Thumbnail) this.mCacheManager.get(clipItem.getContentKey());
        clipItemViewHolder.thumbnail.setImageDrawable(thumbnail);
        clipItemViewHolder.loader = null;
        if (thumbnail == null) {
            clipItemViewHolder.loader = getLoader(clipItem);
            this.mLoaderManager.submit(clipItem.getContentKey(), clipItemViewHolder.loader, getLoaderCallbacks(clipItem));
        } else {
            clipItemViewHolder.thumbnail.setScaleType(thumbnail.corrupted ? ImageView.ScaleType.CENTER : ImageView.ScaleType.CENTER_CROP);
        }
        ClipItemCaptureRate clipItemCaptureRate = (ClipItemCaptureRate) this.mCacheManager.get(clipItem.getCaptureRateCacheKey());
        if (clipItemCaptureRate == null) {
            clipItemViewHolder.captureRateLoader = clipItem.createCaptureRateLoader(getContext());
            clipItem.loadCaptureRate(this.mCaptureRateLoaderManager, clipItemViewHolder.captureRateLoader, getCaptureRateLoaderCallbacks(), this.CAPTURE_RATE_LOADER_TAG);
        } else {
            clipItemViewHolder.capture_fps.setText(createCaptureRateText(clipItemCaptureRate.captureRate, contentRecordSettingsItem));
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewRecycled(BaseItemViewHolder baseItemViewHolder) {
        super.onViewRecycled(baseItemViewHolder);
        if (baseItemViewHolder.loader != null) {
            baseItemViewHolder.loader.cancelLoading(false);
            baseItemViewHolder.loader = null;
        }
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter
    public void syncTo(Map<? extends String, ? extends ComparableItem> map) {
        ScreenGrabItem screenGrabItem = (ScreenGrabItem) get(KEY_SCREEN_GRAB_ITEM);
        if (screenGrabItem != null) {
            HashMap map2 = new HashMap(map);
            map2.put(KEY_SCREEN_GRAB_ITEM, screenGrabItem);
            super.syncTo(map2);
            return;
        }
        super.syncTo(map);
    }

    public void setProjectInfo(ProjectInfo projectInfo) {
        this.mProjectInfo = projectInfo;
    }

    public void setScreenGrabItem(ScreenGrabItem screenGrabItem) {
        if (screenGrabItem == null) {
            remove(KEY_SCREEN_GRAB_ITEM);
        } else {
            put(KEY_SCREEN_GRAB_ITEM, screenGrabItem);
            notifyItemChanged(indexOfValue(screenGrabItem));
        }
    }

    private VideoThumbnailLoader getLoader(ClipItem clipItem) {
        return new VideoThumbnailLoader(getContext(), clipItem.f170id, 512);
    }

    private ImageThumbnailLoader getLoader(ScreenGrabItem screenGrabItem) {
        return new ImageThumbnailLoader(getContext(), screenGrabItem.f171id, 512);
    }

    private LazyLoaderManager.LazyLoaderCallbacks<Thumbnail> getLoaderCallbacks(final ClipItem clipItem) {
        return new LazyLoaderManager.LazyLoaderCallbacks<Thumbnail>() { // from class: com.sonymobile.album.cinema.ui.project.ClipItemAdapter.1
            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCanceled() {
            }

            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCompleted(LazyLoader lazyLoader, Thumbnail thumbnail) {
                ClipItemAdapter.this.mCacheManager.put(clipItem.getContentKey(), thumbnail);
                ClipItemAdapter clipItemAdapter = ClipItemAdapter.this;
                clipItemAdapter.notifyItemChanged(clipItemAdapter.indexOfValue(clipItem));
            }
        };
    }

    private LazyLoaderManager.LazyLoaderCallbacks<Thumbnail> getLoaderCallbacks(final ScreenGrabItem screenGrabItem) {
        return new LazyLoaderManager.LazyLoaderCallbacks<Thumbnail>() { // from class: com.sonymobile.album.cinema.ui.project.ClipItemAdapter.2
            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCanceled() {
            }

            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCompleted(LazyLoader lazyLoader, Thumbnail thumbnail) {
                ClipItemAdapter.this.mCacheManager.put(ClipItemAdapter.this.getThumbnailCacheKey(screenGrabItem), thumbnail);
                ClipItemAdapter clipItemAdapter = ClipItemAdapter.this;
                clipItemAdapter.notifyItemChanged(clipItemAdapter.indexOfValue(screenGrabItem));
            }
        };
    }

    private LazyLoaderManager.LazyLoaderCallbacks<ClipItem> getCaptureRateLoaderCallbacks() {
        return new LazyLoaderManager.LazyLoaderCallbacks<ClipItem>() { // from class: com.sonymobile.album.cinema.ui.project.ClipItemAdapter.3
            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCanceled() {
            }

            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCompleted(LazyLoader lazyLoader, ClipItem clipItem) {
                ClipItemAdapter.this.mCacheManager.put(clipItem.getCaptureRateCacheKey(), new ClipItemCaptureRate(clipItem.captureRate));
                ClipItemAdapter.this.put(clipItem.getContentKey(), clipItem);
                ClipItemAdapter clipItemAdapter = ClipItemAdapter.this;
                clipItemAdapter.notifyItemChanged(clipItemAdapter.indexOfValue(clipItem));
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String getThumbnailCacheKey(ScreenGrabItem screenGrabItem) {
        return screenGrabItem.screenGrabVolumeName + Constants.CINEMA_FILENAME_SEPARATOR + screenGrabItem.latestScreenGrabDisplayName + Constants.CINEMA_FILENAME_SEPARATOR + screenGrabItem.latestScreenGrabOrientation;
    }

    private String createCaptureRateText(String str, ContentRecordSettingsItem contentRecordSettingsItem) {
        Context context = getContext();
        if (context == null) {
            return "";
        }
        if (str.isEmpty()) {
            ProjectInfo projectInfo = this.mProjectInfo;
            if (projectInfo == null || projectInfo.fpsText == null) {
                return "";
            }
            str = this.mProjectInfo.fpsText;
        } else if (contentRecordSettingsItem != null) {
            str = Float.toString(Fps.getFpsValue(contentRecordSettingsItem.getFps()));
        }
        try {
            return context.getString(C0877R.string.cinema_arch_rec_clip_fps_txt, new BigDecimal(str).setScale(2, RoundingMode.DOWN).stripTrailingZeros().toPlainString());
        } catch (NumberFormatException unused) {
            return "";
        }
    }

    protected static class ScreenGrabItemViewHolder extends BaseItemViewHolder implements ItemClickHelper.Clickable {
        public final TextView number_of_items;
        public final ImageView thumbnail;

        public static ScreenGrabItemViewHolder inflate(LayoutInflater layoutInflater, ViewGroup viewGroup) {
            return new ScreenGrabItemViewHolder(layoutInflater.inflate(C0877R.layout.list_item_project_screen_grab, viewGroup, false));
        }

        private ScreenGrabItemViewHolder(View view) {
            super(view);
            this.thumbnail = (ImageView) view.findViewById(C0877R.id.img_thumbnail);
            this.number_of_items = (TextView) view.findViewById(C0877R.id.txt_number_of_items);
        }

        @Override // com.sonymobile.album.cinema.common.widget.ItemClickHelper.Clickable
        public void onBindListener(View.OnTouchListener onTouchListener, View.OnClickListener onClickListener, View.OnLongClickListener onLongClickListener) {
            this.itemView.setOnClickListener(onClickListener);
        }

        @Override // com.sonymobile.album.cinema.common.widget.ItemClickHelper.Clickable
        public void onUnbindListener() {
            this.itemView.setOnClickListener(null);
        }
    }

    protected static class ClipItemViewHolder extends BaseItemViewHolder implements ItemClickHelper.Clickable {
        public final TextView capture_fps;
        public final TextView duration;
        public final ImageView flag;
        public final CheckableConstraintLayout frame;
        public final TextView look;
        public final TextView selection_order;
        public final TextView taken_date;
        public final ImageView thumbnail;
        public final TextView title;

        public static ClipItemViewHolder inflate(Context context, ViewGroup viewGroup) {
            LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
            Resources resources = context.getResources();
            Float fValueOf = Float.valueOf(resources.getConfiguration().fontScale);
            int i = resources.getDisplayMetrics().densityDpi;
            if (fValueOf.floatValue() > 1.0f || i > DisplayMetrics.DENSITY_DEVICE_STABLE) {
                return new ClipItemViewHolder(layoutInflaterFrom.inflate(C0877R.layout.list_item_clip_for_large, viewGroup, false));
            }
            return new ClipItemViewHolder(layoutInflaterFrom.inflate(C0877R.layout.list_item_clip, viewGroup, false));
        }

        private ClipItemViewHolder(View view) {
            super(view);
            this.frame = (CheckableConstraintLayout) view;
            this.thumbnail = (ImageView) view.findViewById(C0877R.id.img_thumbnail);
            this.selection_order = (TextView) view.findViewById(C0877R.id.txt_selection_order);
            this.title = (TextView) view.findViewById(C0877R.id.txt_title);
            this.taken_date = (TextView) view.findViewById(C0877R.id.txt_taken_date);
            this.duration = (TextView) view.findViewById(C0877R.id.txt_duration);
            this.flag = (ImageView) view.findViewById(C0877R.id.img_flag);
            this.look = (TextView) view.findViewById(C0877R.id.txt_look);
            this.capture_fps = (TextView) view.findViewById(C0877R.id.txt_capture_fps);
        }

        @Override // com.sonymobile.album.cinema.common.widget.ItemClickHelper.Clickable
        public void onBindListener(View.OnTouchListener onTouchListener, View.OnClickListener onClickListener, View.OnLongClickListener onLongClickListener) {
            this.itemView.setOnClickListener(onClickListener);
            this.itemView.setOnLongClickListener(onLongClickListener);
        }

        @Override // com.sonymobile.album.cinema.common.widget.ItemClickHelper.Clickable
        public void onUnbindListener() {
            this.itemView.setOnClickListener(null);
            this.itemView.setOnLongClickListener(null);
        }
    }

    protected static abstract class BaseItemViewHolder extends RecyclerView.ViewHolder {
        public LazyLoader<ClipItem> captureRateLoader;
        public LazyLoader<Thumbnail> loader;

        public BaseItemViewHolder(View view) {
            super(view);
        }
    }
}

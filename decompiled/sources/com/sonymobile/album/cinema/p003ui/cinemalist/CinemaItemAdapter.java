package com.sonymobile.album.cinema.p003ui.cinemalist;

import android.text.format.DateFormat;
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
import com.sonymobile.cinemapro.common.util.project.MemoryCacheManager;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
class CinemaItemAdapter extends SortedMapAdapter<String, ComparableItem, BaseItemViewHolder> implements SortedMapAdapter.Callback<ComparableItem> {
    private static final String KEY_SCREEN_GRAB_ITEM = "screen_grab";
    private static final int THUMBNAIL_SIZE = 1024;
    public static final int VIEW_TYPE_CINEMA_ITEM = 1;
    public static final int VIEW_TYPE_SCREEN_GRAB_ITEM = 0;
    private final MemoryCacheManager mCacheManager;
    private ItemChoiceHelper mItemChoiceHelper;
    private final LazyLoaderManager mLoaderManager;

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public void onChange(int i, int i2) {
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public void onInsert(int i, int i2) {
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public void onMove(int i, int i2) {
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public void onRemove(int i, int i2) {
    }

    public CinemaItemAdapter(LazyLoaderManager lazyLoaderManager, MemoryCacheManager memoryCacheManager) {
        super(ComparableItem.class);
        setCallback(this);
        this.mLoaderManager = lazyLoaderManager;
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
        ItemChoiceHelper itemChoiceHelper = this.mItemChoiceHelper;
        if (itemChoiceHelper != null) {
            itemChoiceHelper.detachFromAdapter();
        }
        super.onDetachedFromRecyclerView(recyclerView);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemViewType(int i) {
        ComparableItem comparableItem = get(i);
        if (comparableItem instanceof ScreenGrabItem) {
            return 0;
        }
        if (comparableItem instanceof CinemaItem) {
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
            return CinemaItemViewHolder.inflate(LayoutInflater.from(getContext()), viewGroup);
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
                onBindViewHolder((CinemaItemViewHolder) baseItemViewHolder, i);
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

    private void onBindViewHolder(CinemaItemViewHolder cinemaItemViewHolder, int i) {
        CinemaItem cinemaItem = (CinemaItem) get(i);
        ItemChoiceHelper itemChoiceHelper = this.mItemChoiceHelper;
        if (itemChoiceHelper != null) {
            int checkedItemOrder = itemChoiceHelper.getCheckedItemOrder(i);
            boolean z = checkedItemOrder != -1;
            cinemaItemViewHolder.frame.setChecked(z);
            cinemaItemViewHolder.selection_order.setText(z ? String.valueOf(checkedItemOrder + 1) : null);
        }
        cinemaItemViewHolder.flag.setVisibility(cinemaItem.flagged ? 0 : 4);
        Thumbnail thumbnail = (Thumbnail) this.mCacheManager.get(cinemaItem.getContentKey());
        cinemaItemViewHolder.thumbnail.setImageDrawable(thumbnail);
        cinemaItemViewHolder.loader = null;
        if (thumbnail == null) {
            cinemaItemViewHolder.loader = getLoader(cinemaItem);
            this.mLoaderManager.submit(cinemaItem.getContentKey(), cinemaItemViewHolder.loader, getLoaderCallbacks(cinemaItem));
        } else {
            cinemaItemViewHolder.thumbnail.setScaleType(thumbnail.corrupted ? ImageView.ScaleType.CENTER : ImageView.ScaleType.CENTER_CROP);
        }
        cinemaItemViewHolder.thumbnail.setContentDescription(getContext().getString(C0877R.string.cine_arch_accessibility_video_content_txt, DateFormat.getLongDateFormat(getContext()).format(Long.valueOf(cinemaItem.dateTaken)), DateFormat.getTimeFormat(getContext()).format(Long.valueOf(cinemaItem.dateTaken))));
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

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public int compare(ComparableItem comparableItem, ComparableItem comparableItem2) {
        if (comparableItem.isSameTypeOf(comparableItem2)) {
            return comparableItem.compareTo(comparableItem2);
        }
        if (comparableItem instanceof ScreenGrabItem) {
            return -1;
        }
        if (comparableItem instanceof CinemaItem) {
            return 1;
        }
        throw new IllegalArgumentException();
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public boolean areContentsTheSame(ComparableItem comparableItem, ComparableItem comparableItem2) {
        return comparableItem.isSameContentOf(comparableItem2);
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public boolean areItemsTheSame(ComparableItem comparableItem, ComparableItem comparableItem2) {
        return comparableItem.isSameItemOf(comparableItem2);
    }

    public void setScreenGrabItem(ScreenGrabItem screenGrabItem) {
        if (screenGrabItem == null) {
            remove(KEY_SCREEN_GRAB_ITEM);
        } else {
            put(KEY_SCREEN_GRAB_ITEM, screenGrabItem);
            notifyItemChanged(indexOfValue(screenGrabItem));
        }
    }

    private VideoThumbnailLoader getLoader(CinemaItem cinemaItem) {
        return new VideoThumbnailLoader(getContext(), cinemaItem.f170id, 1024);
    }

    private ImageThumbnailLoader getLoader(ScreenGrabItem screenGrabItem) {
        return new ImageThumbnailLoader(getContext(), screenGrabItem.f171id, 1024);
    }

    private LazyLoaderManager.LazyLoaderCallbacks<Thumbnail> getLoaderCallbacks(final CinemaItem cinemaItem) {
        return new LazyLoaderManager.LazyLoaderCallbacks<Thumbnail>() { // from class: com.sonymobile.album.cinema.ui.cinemalist.CinemaItemAdapter.1
            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCanceled() {
            }

            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCompleted(LazyLoader lazyLoader, Thumbnail thumbnail) {
                CinemaItemAdapter.this.mCacheManager.put(cinemaItem.getContentKey(), thumbnail);
                CinemaItemAdapter cinemaItemAdapter = CinemaItemAdapter.this;
                cinemaItemAdapter.notifyItemChanged(cinemaItemAdapter.indexOfValue(cinemaItem));
            }
        };
    }

    private LazyLoaderManager.LazyLoaderCallbacks<Thumbnail> getLoaderCallbacks(final ScreenGrabItem screenGrabItem) {
        return new LazyLoaderManager.LazyLoaderCallbacks<Thumbnail>() { // from class: com.sonymobile.album.cinema.ui.cinemalist.CinemaItemAdapter.2
            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCanceled() {
            }

            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCompleted(LazyLoader lazyLoader, Thumbnail thumbnail) {
                CinemaItemAdapter.this.mCacheManager.put(CinemaItemAdapter.this.getThumbnailCacheKey(screenGrabItem), thumbnail);
                CinemaItemAdapter cinemaItemAdapter = CinemaItemAdapter.this;
                cinemaItemAdapter.notifyItemChanged(cinemaItemAdapter.indexOfValue(screenGrabItem));
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String getThumbnailCacheKey(ScreenGrabItem screenGrabItem) {
        return screenGrabItem.screenGrabVolumeName + Constants.CINEMA_FILENAME_SEPARATOR + screenGrabItem.latestScreenGrabDisplayName + Constants.CINEMA_FILENAME_SEPARATOR + screenGrabItem.latestScreenGrabOrientation;
    }

    protected static class ScreenGrabItemViewHolder extends BaseItemViewHolder implements ItemClickHelper.Clickable {
        public final TextView number_of_items;
        public final ImageView thumbnail;

        public static ScreenGrabItemViewHolder inflate(LayoutInflater layoutInflater, ViewGroup viewGroup) {
            return new ScreenGrabItemViewHolder(layoutInflater.inflate(C0877R.layout.list_item_cinema_screen_grab, viewGroup, false));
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

    protected static class CinemaItemViewHolder extends BaseItemViewHolder implements ItemClickHelper.Clickable {
        public final ImageView flag;
        public final CheckableConstraintLayout frame;
        private LazyLoader<Thumbnail> loader;
        public final TextView selection_order;
        public final ImageView thumbnail;

        public static CinemaItemViewHolder inflate(LayoutInflater layoutInflater, ViewGroup viewGroup) {
            return new CinemaItemViewHolder(layoutInflater.inflate(C0877R.layout.list_item_cinema, viewGroup, false));
        }

        private CinemaItemViewHolder(View view) {
            super(view);
            this.frame = (CheckableConstraintLayout) view;
            this.thumbnail = (ImageView) view.findViewById(C0877R.id.img_thumbnail);
            this.selection_order = (TextView) view.findViewById(C0877R.id.txt_selection_order);
            this.flag = (ImageView) view.findViewById(C0877R.id.img_flag);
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
        public LazyLoader<Thumbnail> loader;

        public BaseItemViewHolder(View view) {
            super(view);
        }
    }
}

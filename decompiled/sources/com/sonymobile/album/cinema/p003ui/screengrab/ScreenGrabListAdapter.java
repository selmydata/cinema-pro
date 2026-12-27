package com.sonymobile.album.cinema.p003ui.screengrab;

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
import com.sonymobile.album.cinema.p003ui.common.ImageThumbnailLoader;
import com.sonymobile.album.cinema.p003ui.common.Thumbnail;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.project.MemoryCacheManager;

/* JADX INFO: loaded from: classes.dex */
class ScreenGrabListAdapter extends SortedMapAdapter<String, ScreenGrabItem, ScreenGrabItemViewHolder> {
    private static final int THUMBNAIL_SIZE = 1024;
    private final MemoryCacheManager mCacheManager;
    private ItemChoiceHelper mItemChoiceHelper;
    private final LazyLoaderManager mLoaderManager;

    public ScreenGrabListAdapter(LazyLoaderManager lazyLoaderManager, MemoryCacheManager memoryCacheManager) {
        super(ScreenGrabItem.class);
        setCallback(new ScreenGrabItemAdapterCallback());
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
    public ScreenGrabItemViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return ScreenGrabItemViewHolder.inflate(LayoutInflater.from(getContext()), viewGroup);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ScreenGrabItemViewHolder screenGrabItemViewHolder, int i) {
        ScreenGrabItem screenGrabItem = get(i);
        ItemChoiceHelper itemChoiceHelper = this.mItemChoiceHelper;
        if (itemChoiceHelper != null) {
            int checkedItemOrder = itemChoiceHelper.getCheckedItemOrder(i);
            boolean z = checkedItemOrder != -1;
            screenGrabItemViewHolder.frame.setChecked(z);
            screenGrabItemViewHolder.selection_order.setText(z ? String.valueOf(checkedItemOrder + 1) : null);
        }
        screenGrabItemViewHolder.flag.setVisibility(screenGrabItem.flagged ? 0 : 4);
        Thumbnail thumbnail = (Thumbnail) this.mCacheManager.get(getThumbnailCacheKey(screenGrabItem));
        screenGrabItemViewHolder.thumbnail.setImageDrawable(thumbnail);
        screenGrabItemViewHolder.loader = null;
        if (thumbnail == null) {
            screenGrabItemViewHolder.loader = getLoader(screenGrabItem);
            this.mLoaderManager.submit(screenGrabItem.getContentKey(), screenGrabItemViewHolder.loader, getLoaderCallbacks(screenGrabItem, i));
        } else {
            screenGrabItemViewHolder.thumbnail.setScaleType(thumbnail.corrupted ? ImageView.ScaleType.CENTER : ImageView.ScaleType.CENTER_CROP);
        }
        screenGrabItemViewHolder.thumbnail.setContentDescription(getContext().getString(C0877R.string.cine_arch_accessibility_photo_content_txt, DateFormat.getLongDateFormat(getContext()).format(Long.valueOf(screenGrabItem.dateTaken)), DateFormat.getTimeFormat(getContext()).format(Long.valueOf(screenGrabItem.dateTaken))));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewRecycled(ScreenGrabItemViewHolder screenGrabItemViewHolder) {
        super.onViewRecycled(screenGrabItemViewHolder);
        if (screenGrabItemViewHolder.loader != null) {
            screenGrabItemViewHolder.loader.cancelLoading(false);
            screenGrabItemViewHolder.loader = null;
        }
    }

    private ImageThumbnailLoader getLoader(ScreenGrabItem screenGrabItem) {
        return new ImageThumbnailLoader(getContext(), screenGrabItem.f170id, 1024);
    }

    private LazyLoaderManager.LazyLoaderCallbacks<Thumbnail> getLoaderCallbacks(final ScreenGrabItem screenGrabItem, final int i) {
        return new LazyLoaderManager.LazyLoaderCallbacks<Thumbnail>() { // from class: com.sonymobile.album.cinema.ui.screengrab.ScreenGrabListAdapter.1
            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCanceled() {
            }

            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCompleted(LazyLoader lazyLoader, Thumbnail thumbnail) {
                ScreenGrabListAdapter.this.mCacheManager.put(ScreenGrabListAdapter.this.getThumbnailCacheKey(screenGrabItem), thumbnail);
                ScreenGrabListAdapter.this.notifyItemChanged(i);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String getThumbnailCacheKey(ScreenGrabItem screenGrabItem) {
        return screenGrabItem.getContentKey() + Constants.CINEMA_FILENAME_SEPARATOR + screenGrabItem.dateModified;
    }

    protected static class ScreenGrabItemViewHolder extends RecyclerView.ViewHolder implements ItemClickHelper.Clickable {
        public final ImageView flag;
        public final CheckableConstraintLayout frame;
        private LazyLoader<Thumbnail> loader;
        public final TextView selection_order;
        public final ImageView thumbnail;

        public ScreenGrabItemViewHolder(View view) {
            super(view);
            this.frame = (CheckableConstraintLayout) view;
            this.thumbnail = (ImageView) view.findViewById(C0877R.id.img_thumbnail);
            this.selection_order = (TextView) view.findViewById(C0877R.id.txt_selection_order);
            this.flag = (ImageView) view.findViewById(C0877R.id.img_flag);
        }

        public static ScreenGrabItemViewHolder inflate(LayoutInflater layoutInflater, ViewGroup viewGroup) {
            return new ScreenGrabItemViewHolder(layoutInflater.inflate(C0877R.layout.list_item_screen_grab, viewGroup, false));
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
}

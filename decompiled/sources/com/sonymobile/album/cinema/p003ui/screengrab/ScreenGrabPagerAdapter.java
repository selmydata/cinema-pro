package com.sonymobile.album.cinema.p003ui.screengrab;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.common.widget.ItemClickHelper;
import com.sonymobile.album.cinema.common.widget.ScreenGrabCustomImageView;
import com.sonymobile.album.cinema.common.widget.SortedMapAdapter;

/* JADX INFO: loaded from: classes.dex */
public class ScreenGrabPagerAdapter extends SortedMapAdapter<String, ScreenGrabItem, ScreenGrabItemViewHolder> {
    private final ScreenGrabCustomImageView.OnStateChangedListener mStateChangedListener;

    public ScreenGrabPagerAdapter(ScreenGrabCustomImageView.OnStateChangedListener onStateChangedListener) {
        super(ScreenGrabItem.class);
        setCallback(new ScreenGrabItemAdapterCallback());
        this.mStateChangedListener = onStateChangedListener;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ScreenGrabItemViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return ScreenGrabItemViewHolder.inflate(LayoutInflater.from(getContext()), viewGroup);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ScreenGrabItemViewHolder screenGrabItemViewHolder, int i) {
        screenGrabItemViewHolder.thumbnail.setImageUri(get(i).uri);
        screenGrabItemViewHolder.thumbnail.setOnStateChangedListener(this.mStateChangedListener);
        screenGrabItemViewHolder.thumbnail.scrollTo(0, 0);
    }

    public static class ScreenGrabItemViewHolder extends RecyclerView.ViewHolder implements ItemClickHelper.Clickable {
        public final ScreenGrabCustomImageView thumbnail;

        private ScreenGrabItemViewHolder(View view) {
            super(view);
            this.thumbnail = (ScreenGrabCustomImageView) view.findViewById(C0877R.id.img_thumbnail);
        }

        public static ScreenGrabItemViewHolder inflate(LayoutInflater layoutInflater, ViewGroup viewGroup) {
            return new ScreenGrabItemViewHolder(layoutInflater.inflate(C0877R.layout.pager_item_screen_grab, viewGroup, false));
        }

        @Override // com.sonymobile.album.cinema.common.widget.ItemClickHelper.Clickable
        public void onBindListener(View.OnTouchListener onTouchListener, View.OnClickListener onClickListener, View.OnLongClickListener onLongClickListener) {
            this.thumbnail.setOnClickListener(onClickListener);
        }

        @Override // com.sonymobile.album.cinema.common.widget.ItemClickHelper.Clickable
        public void onUnbindListener() {
            this.thumbnail.setOnClickListener(null);
        }
    }
}

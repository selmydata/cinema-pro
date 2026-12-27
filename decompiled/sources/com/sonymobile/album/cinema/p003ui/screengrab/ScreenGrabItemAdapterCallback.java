package com.sonymobile.album.cinema.p003ui.screengrab;

import android.text.TextUtils;
import com.sonymobile.album.cinema.common.widget.SortedMapAdapter;

/* JADX INFO: loaded from: classes.dex */
class ScreenGrabItemAdapterCallback implements SortedMapAdapter.Callback<ScreenGrabItem> {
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

    ScreenGrabItemAdapterCallback() {
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public boolean areContentsTheSame(ScreenGrabItem screenGrabItem, ScreenGrabItem screenGrabItem2) {
        return TextUtils.equals(screenGrabItem.getContentKey(), screenGrabItem2.getContentKey()) && screenGrabItem.dateModified == screenGrabItem2.dateModified && screenGrabItem.flagged == screenGrabItem2.flagged;
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public boolean areItemsTheSame(ScreenGrabItem screenGrabItem, ScreenGrabItem screenGrabItem2) {
        return TextUtils.equals(screenGrabItem.getContentKey(), screenGrabItem2.getContentKey());
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public int compare(ScreenGrabItem screenGrabItem, ScreenGrabItem screenGrabItem2) {
        int iCompare = Long.compare(screenGrabItem2.dateTaken, screenGrabItem.dateTaken);
        return iCompare != 0 ? iCompare : Long.compare(screenGrabItem2.f170id, screenGrabItem.f170id);
    }
}

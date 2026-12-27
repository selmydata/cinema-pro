package com.sonymobile.album.cinema.p003ui.action;

import com.sonymobile.album.cinema.p003ui.common.ContentItem;
import java.util.Comparator;

/* JADX INFO: loaded from: classes.dex */
class ContentItemComparator implements Comparator<ContentItem> {
    ContentItemComparator() {
    }

    @Override // java.util.Comparator
    public int compare(ContentItem contentItem, ContentItem contentItem2) {
        return contentItem.displayName.compareTo(contentItem2.displayName);
    }
}

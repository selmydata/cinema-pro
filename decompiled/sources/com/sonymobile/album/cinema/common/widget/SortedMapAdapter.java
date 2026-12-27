package com.sonymobile.album.cinema.common.widget;

import android.content.Context;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.RecyclerView.ViewHolder;
import androidx.recyclerview.widget.SortedList;
import androidx.recyclerview.widget.SortedListAdapterCallback;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public abstract class SortedMapAdapter<K, V, VH extends RecyclerView.ViewHolder> extends RecyclerView.Adapter<VH> implements Map<K, V> {
    private final SortedList<V> mList;
    private final Map<K, V> mMap;
    private RecyclerView mRecyclerView;
    private final Wrapper<V> mWrapper;

    public interface Callback<I> {
        boolean areContentsTheSame(I i, I i2);

        boolean areItemsTheSame(I i, I i2);

        int compare(I i, I i2);

        void onChange(int i, int i2);

        void onInsert(int i, int i2);

        void onMove(int i, int i2);

        void onRemove(int i, int i2);
    }

    public interface Listener {
        void onChanged(int i, int i2);

        void onInserted(int i, int i2);

        void onMoved(int i, int i2);

        void onRemoved(int i, int i2);
    }

    public SortedMapAdapter(Class<V> cls) {
        Wrapper<V> wrapper = new Wrapper<>(this);
        this.mWrapper = wrapper;
        this.mList = new SortedList<>((Class) Objects.requireNonNull(cls), wrapper);
        this.mMap = new HashMap();
    }

    public void setCallback(Callback<? super V> callback) {
        this.mList.clear();
        this.mWrapper.setCallback(callback);
        this.mList.addAll(this.mMap.values());
    }

    public void addListener(Listener listener) {
        this.mWrapper.addListener(listener);
    }

    public boolean hasListener(Listener listener) {
        return this.mWrapper.hasListener(listener);
    }

    public void removeListener(Listener listener) {
        this.mWrapper.removeListener(listener);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return size();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onAttachedToRecyclerView(RecyclerView recyclerView) {
        super.onAttachedToRecyclerView(recyclerView);
        this.mRecyclerView = recyclerView;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onDetachedFromRecyclerView(RecyclerView recyclerView) {
        this.mRecyclerView = null;
        super.onDetachedFromRecyclerView(recyclerView);
    }

    public RecyclerView getRecyclerView() {
        return this.mRecyclerView;
    }

    public Context getContext() {
        RecyclerView recyclerView = this.mRecyclerView;
        if (recyclerView != null) {
            return recyclerView.getContext();
        }
        return null;
    }

    @Override // java.util.Map
    public void clear() {
        this.mMap.clear();
        this.mList.clear();
    }

    @Override // java.util.Map
    public boolean containsKey(Object obj) {
        return this.mMap.containsKey(obj);
    }

    @Override // java.util.Map
    public boolean containsValue(Object obj) {
        return this.mMap.containsValue(obj);
    }

    public int indexOfKey(K k) {
        return indexOfValue(this.mMap.get(k));
    }

    public int indexOfValue(V v) {
        return this.mList.indexOf(v);
    }

    @Override // java.util.Map
    public V get(Object obj) {
        return this.mMap.get(obj);
    }

    public V get(int i) {
        return this.mList.get(i);
    }

    @Override // java.util.Map
    public V put(K k, V v) {
        V vPut = this.mMap.put(k, v);
        if (vPut == null) {
            this.mList.add(v);
        } else if (vPut != v) {
            SortedList<V> sortedList = this.mList;
            sortedList.updateItemAt(sortedList.indexOf(vPut), v);
        }
        return vPut;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.Map
    public void putAll(Map<? extends K, ? extends V> map) {
        Objects.requireNonNull(map);
        this.mList.beginBatchedUpdates();
        try {
            for (Map.Entry entry : entryList(map)) {
                put(entry.getKey(), entry.getValue());
            }
            this.mList.endBatchedUpdates();
        } catch (Throwable th) {
            this.mList.endBatchedUpdates();
            throw th;
        }
    }

    @Override // java.util.Map
    public V remove(Object obj) {
        V vRemove = this.mMap.remove(obj);
        if (vRemove != null) {
            this.mList.remove(vRemove);
        }
        return vRemove;
    }

    @Override // java.util.Map
    public int size() {
        return this.mMap.size();
    }

    @Override // java.util.Map
    public boolean isEmpty() {
        return this.mMap.isEmpty();
    }

    @Override // java.util.Map
    public Set<Map.Entry<K, V>> entrySet() {
        return Collections.unmodifiableSet(this.mMap.entrySet());
    }

    @Override // java.util.Map
    public Set<K> keySet() {
        return Collections.unmodifiableSet(this.mMap.keySet());
    }

    @Override // java.util.Map
    public Collection<V> values() {
        return Collections.unmodifiableCollection(this.mMap.values());
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void syncTo(Map<? extends K, ? extends V> map) {
        Objects.requireNonNull(map);
        HashMap map2 = new HashMap(map);
        if (isEmpty()) {
            putAll(map2);
            return;
        }
        if (map2.isEmpty()) {
            clear();
            return;
        }
        this.mList.beginBatchedUpdates();
        try {
            Iterator it = entryList(this.mMap).iterator();
            while (it.hasNext()) {
                Object key = ((Map.Entry) it.next()).getKey();
                Object objRemove = map2.remove(key);
                if (objRemove != null) {
                    put(key, objRemove);
                } else {
                    remove(key);
                }
            }
            for (Map.Entry entry : entryList(map2)) {
                put(entry.getKey(), entry.getValue());
            }
        } finally {
            this.mList.endBatchedUpdates();
        }
    }

    protected List<? extends Map.Entry<? extends K, ? extends V>> entryList(Map<? extends K, ? extends V> map) {
        return entryList(map, new Comparator<V>() { // from class: com.sonymobile.album.cinema.common.widget.SortedMapAdapter.1
            @Override // java.util.Comparator
            public int compare(V v, V v2) {
                if (SortedMapAdapter.this.mWrapper.mCallback == null) {
                    return 0;
                }
                return SortedMapAdapter.this.mWrapper.mCallback.compare(v, v2);
            }
        });
    }

    private static <K, V> List<Map.Entry<K, V>> entryList(Map<K, V> map, Comparator<? super V> comparator) {
        ArrayList arrayList = new ArrayList(map.entrySet());
        Collections.sort(arrayList, new EntryComparator(comparator));
        return arrayList;
    }

    private static class EntryComparator<K, V> implements Comparator<Map.Entry<? extends K, ? extends V>> {
        private Comparator<? super V> mComparator;

        public EntryComparator(Comparator<? super V> comparator) {
            this.mComparator = comparator;
        }

        @Override // java.util.Comparator
        public int compare(Map.Entry<? extends K, ? extends V> entry, Map.Entry<? extends K, ? extends V> entry2) {
            Comparator<? super V> comparator = this.mComparator;
            if (comparator == null) {
                return 0;
            }
            return comparator.compare(entry.getValue(), entry2.getValue());
        }
    }

    private static class Wrapper<I> extends SortedListAdapterCallback<I> {
        private Callback<? super I> mCallback;
        private List<Listener> mListeners;

        public Wrapper(RecyclerView.Adapter adapter) {
            super(adapter);
            this.mListeners = new ArrayList();
        }

        public void setCallback(Callback<? super I> callback) {
            this.mCallback = callback;
        }

        public void addListener(Listener listener) {
            if (hasListener(listener)) {
                return;
            }
            this.mListeners.add(listener);
        }

        public boolean hasListener(Listener listener) {
            return this.mListeners.contains(listener);
        }

        public void removeListener(Listener listener) {
            this.mListeners.remove(listener);
        }

        @Override // androidx.recyclerview.widget.SortedList.Callback
        public boolean areContentsTheSame(I i, I i2) {
            Callback<? super I> callback = this.mCallback;
            return callback != null && callback.areContentsTheSame(i, i2);
        }

        @Override // androidx.recyclerview.widget.SortedList.Callback
        public boolean areItemsTheSame(I i, I i2) {
            Callback<? super I> callback = this.mCallback;
            return callback != null && callback.areItemsTheSame(i, i2);
        }

        @Override // androidx.recyclerview.widget.SortedList.Callback, java.util.Comparator
        public int compare(I i, I i2) {
            Callback<? super I> callback = this.mCallback;
            if (callback == null) {
                return 0;
            }
            return callback.compare(i, i2);
        }

        @Override // androidx.recyclerview.widget.SortedListAdapterCallback, androidx.recyclerview.widget.ListUpdateCallback
        public void onInserted(int i, int i2) {
            Callback<? super I> callback = this.mCallback;
            if (callback != null) {
                callback.onInsert(i, i2);
            }
            super.onInserted(i, i2);
            Iterator<Listener> it = this.mListeners.iterator();
            while (it.hasNext()) {
                it.next().onInserted(i, i2);
            }
        }

        @Override // androidx.recyclerview.widget.SortedListAdapterCallback, androidx.recyclerview.widget.ListUpdateCallback
        public void onRemoved(int i, int i2) {
            Callback<? super I> callback = this.mCallback;
            if (callback != null) {
                callback.onRemove(i, i2);
            }
            super.onRemoved(i, i2);
            Iterator<Listener> it = this.mListeners.iterator();
            while (it.hasNext()) {
                it.next().onRemoved(i, i2);
            }
        }

        @Override // androidx.recyclerview.widget.SortedListAdapterCallback, androidx.recyclerview.widget.ListUpdateCallback
        public void onMoved(int i, int i2) {
            Callback<? super I> callback = this.mCallback;
            if (callback != null) {
                callback.onMove(i, i2);
            }
            super.onMoved(i, i2);
            Iterator<Listener> it = this.mListeners.iterator();
            while (it.hasNext()) {
                it.next().onMoved(i, i2);
            }
        }

        @Override // androidx.recyclerview.widget.SortedListAdapterCallback, androidx.recyclerview.widget.SortedList.Callback
        public void onChanged(int i, int i2) {
            Callback<? super I> callback = this.mCallback;
            if (callback != null) {
                callback.onChange(i, i2);
            }
            super.onChanged(i, i2);
            Iterator<Listener> it = this.mListeners.iterator();
            while (it.hasNext()) {
                it.next().onChanged(i, i2);
            }
        }
    }
}

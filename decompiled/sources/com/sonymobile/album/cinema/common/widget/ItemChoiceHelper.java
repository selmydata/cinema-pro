package com.sonymobile.album.cinema.common.widget;

import android.util.SparseIntArray;
import androidx.recyclerview.widget.RecyclerView;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class ItemChoiceHelper {
    public static final int CHOICE_MODE_MULTIPLE = 2;
    public static final int CHOICE_MODE_NONE = 0;
    public static final int CHOICE_MODE_SINGLE = 1;
    public static final int INVALID_POSITION = -1;
    private RecyclerView.Adapter mAdapter;
    private int mChoiceMode = 0;
    private SparseIntArray mCheckStates = new SparseIntArray();
    private final Set<Integer> mExcludeItemViewTypeSet = new HashSet();

    @Retention(RetentionPolicy.SOURCE)
    public @interface ChoiceMode {
    }

    public void attachToAdapter(RecyclerView.Adapter adapter) {
        this.mAdapter = adapter;
    }

    public void detachFromAdapter() {
        this.mAdapter = null;
    }

    public void setChoiceMode(int i) {
        setChoiceMode(i, this.mCheckStates);
    }

    public void setChoiceMode(int i, SparseIntArray sparseIntArray) {
        if (i == this.mChoiceMode) {
            return;
        }
        this.mChoiceMode = i;
        this.mCheckStates = sparseIntArray;
        if (i == 0 && sparseIntArray.size() > 0) {
            clearChoices();
        } else if (i == 1 && this.mCheckStates.size() > 1) {
            clearChoices();
        }
        RecyclerView.Adapter adapter = this.mAdapter;
        if (adapter != null) {
            adapter.notifyItemRangeChanged(0, adapter.getItemCount());
        }
    }

    public int getChoiceMode() {
        return this.mChoiceMode;
    }

    public void toggleItemChecked(int i) {
        setItemChecked(i, !isItemChecked(i));
    }

    public void setItemChecked(int i, boolean z) {
        if (this.mChoiceMode == 0 || isItemChecked(i) == z) {
            return;
        }
        if (z) {
            if (this.mChoiceMode == 1) {
                clearChoices();
            }
            SparseIntArray sparseIntArray = this.mCheckStates;
            sparseIntArray.put(i, sparseIntArray.size());
            notifyItemChanged(Integer.valueOf(i));
            return;
        }
        int i2 = this.mCheckStates.get(i);
        this.mCheckStates.delete(i);
        notifyItemChanged(Integer.valueOf(i));
        int size = this.mCheckStates.size();
        for (int i3 = 0; i3 < size; i3++) {
            int iValueAt = this.mCheckStates.valueAt(i3);
            if (iValueAt > i2) {
                int iKeyAt = this.mCheckStates.keyAt(i3);
                this.mCheckStates.put(iKeyAt, iValueAt - 1);
                notifyItemChanged(Integer.valueOf(iKeyAt));
            }
        }
    }

    public void clearChoices() {
        ArrayList arrayList = new ArrayList();
        int size = this.mCheckStates.size();
        for (int i = 0; i < size; i++) {
            arrayList.add(Integer.valueOf(this.mCheckStates.keyAt(i)));
        }
        this.mCheckStates.clear();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            notifyItemChanged((Integer) it.next());
        }
    }

    public void allChoices(int i, boolean z) {
        ArrayList arrayList = new ArrayList();
        if (z) {
            for (int i2 = i - 1; i2 >= 0; i2--) {
                if (!this.mExcludeItemViewTypeSet.contains(Integer.valueOf(this.mAdapter.getItemViewType(i2))) && this.mCheckStates.get(i2, -1) == -1) {
                    SparseIntArray sparseIntArray = this.mCheckStates;
                    sparseIntArray.put(i2, sparseIntArray.size());
                    arrayList.add(Integer.valueOf(i2));
                }
            }
        } else {
            for (int i3 = 0; i3 < i; i3++) {
                if (!this.mExcludeItemViewTypeSet.contains(Integer.valueOf(this.mAdapter.getItemViewType(i3))) && this.mCheckStates.get(i3, -1) == -1) {
                    SparseIntArray sparseIntArray2 = this.mCheckStates;
                    sparseIntArray2.put(i3, sparseIntArray2.size());
                    arrayList.add(Integer.valueOf(i3));
                }
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            notifyItemChanged((Integer) it.next());
        }
    }

    public boolean isItemChecked(int i) {
        return this.mCheckStates.get(i, -1) != -1;
    }

    public int getCheckedItemCount() {
        return this.mCheckStates.size();
    }

    public int getCheckedItemPosition() {
        if (this.mChoiceMode == 1 && this.mCheckStates.size() == 1) {
            return this.mCheckStates.keyAt(0);
        }
        return -1;
    }

    public int getCheckedItemOrder(int i) {
        if (this.mChoiceMode == 2) {
            return this.mCheckStates.get(i, -1);
        }
        return -1;
    }

    public SparseIntArray getCheckedItems() {
        return this.mCheckStates.clone();
    }

    private void notifyItemChanged(Integer num) {
        RecyclerView.Adapter adapter = this.mAdapter;
        if (adapter != null) {
            adapter.notifyItemChanged(num.intValue());
        }
    }

    public void addExcludeItemViewType(int i) {
        if (this.mChoiceMode != 0) {
            throw new IllegalStateException("Can not this operation while choice mode");
        }
        this.mExcludeItemViewTypeSet.add(Integer.valueOf(i));
    }

    public void removeExcludeItemViewType(int i) {
        if (this.mChoiceMode != 0) {
            throw new IllegalStateException("Can not this operation while choice mode");
        }
        this.mExcludeItemViewTypeSet.remove(Integer.valueOf(i));
    }

    public void clearExcludeItemViewType() {
        if (this.mChoiceMode != 0) {
            throw new IllegalStateException("Can not this operation while choice mode");
        }
        this.mExcludeItemViewTypeSet.clear();
    }
}

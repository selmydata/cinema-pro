package com.sonymobile.album.cinema.p003ui.cinemalist;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.util.SparseIntArray;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import androidx.appcompat.view.ActionMode;
import androidx.loader.app.LoaderManager;
import androidx.loader.content.Loader;
import androidx.recyclerview.widget.RecyclerView;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.common.dialog.ProgressDialogHelper;
import com.sonymobile.album.cinema.common.view.ClickTicker;
import com.sonymobile.album.cinema.common.view.ToolbarActionMode;
import com.sonymobile.album.cinema.common.widget.ItemChoiceHelper;
import com.sonymobile.album.cinema.idd.event.IddDeleteActionEvent;
import com.sonymobile.album.cinema.idd.event.IddFavoriteActionEvent;
import com.sonymobile.album.cinema.idd.event.IddScreenEventDelegate;
import com.sonymobile.album.cinema.p003ui.action.DeleteActionTask;
import com.sonymobile.album.cinema.p003ui.action.FavoriteActionTask;
import com.sonymobile.album.cinema.p003ui.action.ProgressActionTask;
import com.sonymobile.album.cinema.p003ui.common.BaseGridFragment;
import com.sonymobile.album.cinema.p003ui.common.CinemaDialogs;
import com.sonymobile.album.cinema.p003ui.common.ScreenGrabItem;
import com.sonymobile.album.cinema.p003ui.common.ScreenGrabItemLoader;
import com.sonymobile.album.cinema.p003ui.screengrab.ScreenGrabListActivity;
import com.sonymobile.album.cinema.util.AndroidIntents;
import com.sonymobile.cinemapro.common.util.ArchiveIntents;
import com.sonymobile.cinemapro.common.util.CinemaProPreferences;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.idd.value.IddContentType;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import java.util.ArrayList;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class CinemaGridFragment extends BaseGridFragment<CinemaItemAdapter> {
    private static final int LOADER_CINEMA_ITEM = 101;
    private static final int LOADER_SCREEN_GRAB_ITEM = 102;
    public static final String REQUEST_CONFIRM_DELETE_ITEMS = "REQUEST_CONFIRM_DELETE_ITEMS";
    private ActionMode mActionMode;
    private DeleteActionTask mDeleteActionTask;
    private ProgressDialogHelper mProgressDialogHelper;
    private int mSelectedFavorites;
    private final ItemChoiceHelper mItemChoiceHelper = new ItemChoiceHelper();
    private Map<String, CinemaItem> mCinemaItems = null;
    private ScreenGrabItem mScreenGrabItem = null;
    private StorageType mStorageType = StorageType.INTERNAL;
    private final LoaderManager.LoaderCallbacks<Map<String, CinemaItem>> mCinemaItemLoaderCallbacks = new LoaderManager.LoaderCallbacks<Map<String, CinemaItem>>() { // from class: com.sonymobile.album.cinema.ui.cinemalist.CinemaGridFragment.1
        @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
        public Loader<Map<String, CinemaItem>> onCreateLoader(int i, Bundle bundle) {
            if (i == 101) {
                return new CinemaItemLoader(CinemaGridFragment.this.getContext(), CinemaGridFragment.this.mStorageType, "");
            }
            throw new IllegalArgumentException();
        }

        @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
        public void onLoadFinished(Loader<Map<String, CinemaItem>> loader, Map<String, CinemaItem> map) {
            CinemaGridFragment.this.mCinemaItems = map;
            IddScreenEventDelegate.get(CinemaGridFragment.this.getActivity()).onContentShown(Integer.valueOf(map.size()));
            CinemaGridFragment.this.syncAdapter();
        }

        @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
        public void onLoaderReset(Loader<Map<String, CinemaItem>> loader) {
            CinemaGridFragment.this.getAdapter().clear();
        }
    };
    private final LoaderManager.LoaderCallbacks<ScreenGrabItem> mScreenGrabItemLoaderCallbacks = new LoaderManager.LoaderCallbacks<ScreenGrabItem>() { // from class: com.sonymobile.album.cinema.ui.cinemalist.CinemaGridFragment.2
        @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
        public Loader<ScreenGrabItem> onCreateLoader(int i, Bundle bundle) {
            if (i == 102) {
                return new ScreenGrabItemLoader(CinemaGridFragment.this.getContext(), CinemaGridFragment.this.mStorageType, "");
            }
            throw new IllegalArgumentException();
        }

        @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
        public void onLoadFinished(Loader<ScreenGrabItem> loader, ScreenGrabItem screenGrabItem) {
            CinemaGridFragment.this.mScreenGrabItem = screenGrabItem;
            CinemaGridFragment.this.syncAdapter();
        }

        @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
        public void onLoaderReset(Loader<ScreenGrabItem> loader) {
            CinemaGridFragment.this.getAdapter().setScreenGrabItem(null);
        }
    };
    private ActionMode.Callback mMultiSelectActionMode = new ActionMode.Callback() { // from class: com.sonymobile.album.cinema.ui.cinemalist.CinemaGridFragment.4
        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
            CinemaGridFragment.this.mItemChoiceHelper.setChoiceMode(2);
            CinemaGridFragment.this.inflateMenu(actionMode, menu, C0877R.menu.action_mode_cinema_list_multi_select);
            actionMode.setTag(this);
            CinemaGridFragment cinemaGridFragment = CinemaGridFragment.this;
            cinemaGridFragment.mSelectedFavorites = cinemaGridFragment.getSelectedFavoriteCount();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
            int checkedItemCount = CinemaGridFragment.this.mItemChoiceHelper.getCheckedItemCount();
            actionMode.setTitle(String.valueOf(checkedItemCount));
            boolean z = false;
            boolean z2 = checkedItemCount > 0;
            boolean z3 = checkedItemCount != 0 && checkedItemCount == CinemaGridFragment.this.mSelectedFavorites;
            menu.findItem(C0877R.id.action_add_favorite).setVisible(!z3 && z2);
            MenuItem menuItemFindItem = menu.findItem(C0877R.id.action_remove_favorite);
            if (z3 && z2) {
                z = true;
            }
            menuItemFindItem.setVisible(z);
            menu.findItem(C0877R.id.action_share).setVisible(z2);
            menu.findItem(C0877R.id.action_delete).setVisible(z2);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onActionItemClicked(ActionMode actionMode, MenuItem menuItem) {
            if (C0877R.id.action_add_favorite == menuItem.getItemId()) {
                CinemaGridFragment.this.startAddFavoriteAction();
                actionMode.finish();
                return true;
            }
            if (C0877R.id.action_remove_favorite == menuItem.getItemId()) {
                CinemaGridFragment.this.startRemoveFavoriteAction();
                actionMode.finish();
                return true;
            }
            if (C0877R.id.action_share == menuItem.getItemId()) {
                CinemaGridFragment.this.startShareAction();
                actionMode.finish();
                return true;
            }
            if (C0877R.id.action_delete == menuItem.getItemId()) {
                CinemaGridFragment.this.showDeleteDialog();
                return true;
            }
            if (C0877R.id.action_select_all != menuItem.getItemId()) {
                return false;
            }
            CinemaGridFragment.this.mItemChoiceHelper.allChoices(CinemaGridFragment.this.getAdapter().size(), true);
            CinemaGridFragment cinemaGridFragment = CinemaGridFragment.this;
            cinemaGridFragment.mSelectedFavorites = cinemaGridFragment.getSelectedFavoriteCount();
            CinemaGridFragment.this.mActionMode.invalidate();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public void onDestroyActionMode(ActionMode actionMode) {
            CinemaGridFragment.this.mItemChoiceHelper.setChoiceMode(0);
            CinemaGridFragment.this.mActionMode = null;
        }
    };
    private ActionMode.Callback mFavoriteActionMode = new ActionMode.Callback() { // from class: com.sonymobile.album.cinema.ui.cinemalist.CinemaGridFragment.5
        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
            CinemaGridFragment.this.mItemChoiceHelper.setChoiceMode(2);
            CinemaGridFragment.this.inflateMenu(actionMode, menu, C0877R.menu.action_mode_favorite);
            actionMode.setTag(this);
            CinemaGridFragment cinemaGridFragment = CinemaGridFragment.this;
            cinemaGridFragment.mSelectedFavorites = cinemaGridFragment.getSelectedFavoriteCount();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
            int checkedItemCount = CinemaGridFragment.this.mItemChoiceHelper.getCheckedItemCount();
            actionMode.setTitle(String.valueOf(checkedItemCount));
            boolean z = false;
            boolean z2 = checkedItemCount > 0;
            menu.findItem(C0877R.id.action_add_favorite).setEnabled(z2);
            menu.findItem(C0877R.id.action_remove_favorite).setEnabled(z2);
            if (checkedItemCount != 0 && checkedItemCount == CinemaGridFragment.this.mSelectedFavorites) {
                z = true;
            }
            menu.findItem(C0877R.id.action_add_favorite).setVisible(!z);
            menu.findItem(C0877R.id.action_remove_favorite).setVisible(z);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onActionItemClicked(ActionMode actionMode, MenuItem menuItem) {
            if (C0877R.id.action_add_favorite == menuItem.getItemId()) {
                CinemaGridFragment.this.startAddFavoriteAction();
            } else if (C0877R.id.action_remove_favorite == menuItem.getItemId()) {
                CinemaGridFragment.this.startRemoveFavoriteAction();
            }
            actionMode.finish();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public void onDestroyActionMode(ActionMode actionMode) {
            CinemaGridFragment.this.mItemChoiceHelper.setChoiceMode(0);
            CinemaGridFragment.this.mActionMode = null;
        }
    };
    private ActionMode.Callback mShareActionMode = new ActionMode.Callback() { // from class: com.sonymobile.album.cinema.ui.cinemalist.CinemaGridFragment.6
        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
            CinemaGridFragment.this.mItemChoiceHelper.setChoiceMode(2);
            CinemaGridFragment.this.inflateMenu(actionMode, menu, C0877R.menu.action_mode_share);
            actionMode.setTag(this);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
            int checkedItemCount = CinemaGridFragment.this.mItemChoiceHelper.getCheckedItemCount();
            actionMode.setTitle(String.valueOf(checkedItemCount));
            menu.findItem(C0877R.id.action_share).setEnabled(checkedItemCount > 0);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onActionItemClicked(ActionMode actionMode, MenuItem menuItem) {
            CinemaGridFragment.this.startShareAction();
            actionMode.finish();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public void onDestroyActionMode(ActionMode actionMode) {
            CinemaGridFragment.this.mItemChoiceHelper.setChoiceMode(0);
            CinemaGridFragment.this.mActionMode = null;
        }
    };
    private ActionMode.Callback mDeleteActionMode = new ActionMode.Callback() { // from class: com.sonymobile.album.cinema.ui.cinemalist.CinemaGridFragment.7
        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
            CinemaGridFragment.this.mItemChoiceHelper.setChoiceMode(2);
            CinemaGridFragment.this.inflateMenu(actionMode, menu, C0877R.menu.action_mode_delete);
            actionMode.setTag(this);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
            int checkedItemCount = CinemaGridFragment.this.mItemChoiceHelper.getCheckedItemCount();
            actionMode.setTitle(String.valueOf(checkedItemCount));
            menu.findItem(C0877R.id.action_delete).setEnabled(checkedItemCount > 0);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onActionItemClicked(ActionMode actionMode, MenuItem menuItem) {
            CinemaGridFragment.this.showDeleteDialog();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public void onDestroyActionMode(ActionMode actionMode) {
            CinemaGridFragment.this.mItemChoiceHelper.setChoiceMode(0);
            CinemaGridFragment.this.mActionMode = null;
        }
    };

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment
    public int getGridColumns(Context context) {
        return context.getResources().getInteger(C0877R.integer.cine_arch_column_num_cinema_list);
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setRetainInstance(true);
        setHasOptionsMenu(true);
        this.mItemChoiceHelper.addExcludeItemViewType(0);
        setAdapter(new CinemaItemAdapter(getLazyLoader(), getCacheManager()));
        getAdapter().setItemChoiceHelper(this.mItemChoiceHelper);
        this.mProgressDialogHelper = new ProgressDialogHelper(getActivity());
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment
    protected int getLayoutId() {
        return C0877R.layout.fragment_cinema_list;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        ActionMode actionMode = this.mActionMode;
        if (actionMode != null) {
            this.mActionMode = getAppCompatActivity().startSupportActionMode((ActionMode.Callback) actionMode.getTag());
        }
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
        getLoaderManager().initLoader(101, new Bundle(), this.mCinemaItemLoaderCallbacks);
        getLoaderManager().initLoader(102, new Bundle(), this.mScreenGrabItemLoaderCallbacks);
        startActionTaskObserver();
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        getLoaderManager().restartLoader(102, new Bundle(), this.mScreenGrabItemLoaderCallbacks);
        if (this.mActionMode == null) {
            getLoaderManager().restartLoader(101, new Bundle(), this.mCinemaItemLoaderCallbacks);
        }
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
        stopActionTaskObserver();
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        super.onCreateOptionsMenu(menu, menuInflater);
        menuInflater.inflate(C0877R.menu.fragment_cinema_list, menu);
    }

    @Override // androidx.fragment.app.Fragment
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        if (ClickTicker.tick() || getActivity() == null) {
            return false;
        }
        if (C0877R.id.action_select == menuItem.getItemId()) {
            this.mActionMode = getAppCompatActivity().startSupportActionMode(this.mMultiSelectActionMode);
            return true;
        }
        if (C0877R.id.action_favorite == menuItem.getItemId()) {
            this.mActionMode = getAppCompatActivity().startSupportActionMode(this.mFavoriteActionMode);
            return true;
        }
        if (C0877R.id.action_share == menuItem.getItemId()) {
            this.mActionMode = getAppCompatActivity().startSupportActionMode(this.mShareActionMode);
            return true;
        }
        if (C0877R.id.action_delete == menuItem.getItemId()) {
            this.mActionMode = getAppCompatActivity().startSupportActionMode(this.mDeleteActionMode);
            return true;
        }
        return super.onOptionsItemSelected(menuItem);
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, com.sonymobile.album.cinema.common.dialog.OnDialogResultListener
    public void onDialogResult(String str, int i, Intent intent) {
        str.hashCode();
        if (!str.equals(REQUEST_CONFIRM_DELETE_ITEMS)) {
            super.onDialogResult(str, i, intent);
            return;
        }
        if (i == -1) {
            CinemaItem[] checkedItems = getCheckedItems();
            this.mDeleteActionTask = new DeleteActionTask(getContext(), this.mStorageType, checkedItems);
            this.mActionExecutor.execute(this.mDeleteActionTask);
            startActionTaskObserver();
            finishActionMode();
            IddDeleteActionEvent.create().from(IddScreenName.FINAL_FILM_LIST).contents(IddContentType.FINAL_FILM, checkedItems.length).send();
        }
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, com.sonymobile.album.cinema.common.widget.ItemClickHelper.OnItemClickListener
    public boolean onItemClick(RecyclerView recyclerView, RecyclerView.ViewHolder viewHolder, View view) {
        if (getActivity() == null || viewHolder.getAdapterPosition() <= -1) {
            return false;
        }
        if (this.mActionMode != null) {
            doSelectItem(viewHolder.getAdapterPosition());
            return true;
        }
        if (ClickTicker.tick()) {
            return true;
        }
        int itemViewType = viewHolder.getItemViewType();
        if (itemViewType == 0) {
            ScreenGrabListActivity.startCinemaScreenGrabListActivity(getActivity(), "");
            return true;
        }
        if (itemViewType != 1) {
            return false;
        }
        CinemaItem cinemaItem = (CinemaItem) getAdapter().get(viewHolder.getAdapterPosition());
        ArchiveIntents.startPlayerActivity(getActivity(), cinemaItem.uri, getClipUriList(), "", this.mStorageType, null, cinemaItem.mimeType, CinemaProPreferences.getPrivacyPolicyValue(getActivity()));
        return true;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, com.sonymobile.album.cinema.common.widget.ItemClickHelper.OnItemClickListener
    public boolean onItemLongClick(RecyclerView recyclerView, RecyclerView.ViewHolder viewHolder, View view) {
        if (ClickTicker.tick() || getActivity() == null) {
            return false;
        }
        if (this.mActionMode == null) {
            this.mActionMode = getAppCompatActivity().startSupportActionMode(this.mMultiSelectActionMode);
        }
        doSelectItem(viewHolder.getAdapterPosition());
        return true;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment
    protected void setEmptyViewVisibility() {
        super.setEmptyViewVisibility();
        if (getContext() == null || this.mEmptyView == null) {
            return;
        }
        if (StorageUtil.isStorageMounted(getContext(), this.mStorageType)) {
            this.mEmptyView.findViewById(C0877R.id.no_sd_card).setVisibility(8);
            this.mEmptyView.findViewById(C0877R.id.no_contents).setVisibility(0);
        } else {
            this.mEmptyView.findViewById(C0877R.id.no_sd_card).setVisibility(0);
            this.mEmptyView.findViewById(C0877R.id.no_contents).setVisibility(8);
        }
    }

    public void reloadListItems() {
        finishActionMode();
        setEmptyViewVisibility(8);
        this.mScreenGrabItem = null;
        this.mCinemaItems = null;
        getLoaderManager().restartLoader(102, new Bundle(), this.mScreenGrabItemLoaderCallbacks);
        getLoaderManager().restartLoader(101, new Bundle(), this.mCinemaItemLoaderCallbacks);
    }

    public void setStorageType(StorageType storageType) {
        this.mStorageType = storageType;
    }

    private void doSelectItem(int i) {
        this.mItemChoiceHelper.toggleItemChecked(i);
        if (((CinemaItem) getAdapter().get(i)).flagged) {
            if (this.mItemChoiceHelper.isItemChecked(i)) {
                this.mSelectedFavorites++;
            } else {
                this.mSelectedFavorites--;
            }
        }
        this.mActionMode.invalidate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startAddFavoriteAction() {
        CinemaItem[] checkedItems = getCheckedItems();
        this.mActionExecutor.execute(new FavoriteActionTask(getContext(), true, this.mStorageType, checkedItems));
        IddFavoriteActionEvent.create().from(IddScreenName.FINAL_FILM_LIST).contents(IddContentType.FINAL_FILM, checkedItems.length).send();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startRemoveFavoriteAction() {
        this.mActionExecutor.execute(new FavoriteActionTask(getContext(), false, this.mStorageType, getCheckedItems()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startShareAction() {
        AndroidIntents.startSendChooserActivity(getContext(), getCheckedItemUri(), Constants.MIME_TYPE_VIDEOS, IddScreenName.FINAL_FILM_LIST, IddContentType.FINAL_FILM);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showDeleteDialog() {
        getDialogManager().showDialogForResult(CinemaDialogs.newDeleteDialog(getContext(), this.mItemChoiceHelper.getCheckedItemCount()), REQUEST_CONFIRM_DELETE_ITEMS);
    }

    private CinemaItem[] getCheckedItems() {
        CinemaItemAdapter adapter = getAdapter();
        SparseIntArray checkedItems = this.mItemChoiceHelper.getCheckedItems();
        int size = checkedItems.size();
        CinemaItem[] cinemaItemArr = new CinemaItem[size];
        for (int i = 0; i < size; i++) {
            cinemaItemArr[checkedItems.valueAt(i)] = (CinemaItem) adapter.get(checkedItems.keyAt(i));
        }
        return cinemaItemArr;
    }

    private ArrayList<Uri> getClipUriList() {
        ArrayList<Uri> arrayList = new ArrayList<>();
        CinemaItemAdapter adapter = getAdapter();
        for (int i = 0; i < adapter.getItemCount(); i++) {
            if (adapter.get(i) instanceof CinemaItem) {
                arrayList.add(((CinemaItem) getAdapter().get(i)).uri);
            }
        }
        return arrayList;
    }

    private Uri[] getCheckedItemUri() {
        CinemaItemAdapter adapter = getAdapter();
        SparseIntArray checkedItems = this.mItemChoiceHelper.getCheckedItems();
        int size = checkedItems.size();
        Uri[] uriArr = new Uri[size];
        for (int i = 0; i < size; i++) {
            uriArr[checkedItems.valueAt(i)] = ((CinemaItem) adapter.get(checkedItems.keyAt(i))).uri;
        }
        return uriArr;
    }

    private void finishActionMode() {
        ActionMode actionMode = this.mActionMode;
        if (actionMode != null) {
            actionMode.finish();
            this.mActionMode = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getSelectedFavoriteCount() {
        CinemaItemAdapter adapter = getAdapter();
        SparseIntArray checkedItems = this.mItemChoiceHelper.getCheckedItems();
        int size = checkedItems.size();
        int i = 0;
        for (int i2 = 0; i2 < size; i2++) {
            if (((CinemaItem) adapter.get(checkedItems.keyAt(i2))).flagged) {
                i++;
            }
        }
        return i;
    }

    private void startActionTaskObserver() {
        DeleteActionTask deleteActionTask = this.mDeleteActionTask;
        if (deleteActionTask != null) {
            deleteActionTask.registerProgressObserver(new ProgressActionTask.ProgressObserver() { // from class: com.sonymobile.album.cinema.ui.cinemalist.CinemaGridFragment.3
                @Override // com.sonymobile.album.cinema.ui.action.ProgressActionTask.ProgressObserver
                public void onProgress(ProgressActionTask.Status status, int i, int i2) {
                    if (status == ProgressActionTask.Status.RUNNING && i2 >= 10) {
                        if (!CinemaGridFragment.this.mProgressDialogHelper.isShowing()) {
                            CinemaGridFragment.this.mProgressDialogHelper.showWithHorizontalBar(C0877R.string.cine_arch_dialog_delete_progress_txt);
                        }
                        CinemaGridFragment.this.mProgressDialogHelper.setProgress(i, i2);
                    } else if (CinemaGridFragment.this.mProgressDialogHelper.isShowing()) {
                        CinemaGridFragment.this.mProgressDialogHelper.dismiss();
                    }
                }
            });
        }
    }

    private void stopActionTaskObserver() {
        DeleteActionTask deleteActionTask = this.mDeleteActionTask;
        if (deleteActionTask != null) {
            deleteActionTask.unregisterProgressObserver();
        }
        this.mProgressDialogHelper.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void syncAdapter() {
        ScreenGrabItem screenGrabItem = this.mScreenGrabItem;
        if (screenGrabItem == null || this.mCinemaItems == null) {
            return;
        }
        if (screenGrabItem.numberOfScreenGrabs == 0) {
            getAdapter().setScreenGrabItem(null);
        } else {
            getAdapter().setScreenGrabItem(this.mScreenGrabItem);
        }
        getAdapter().syncTo(this.mCinemaItems);
        getAdapter().notifyItemRangeChanged(0, Math.min(getGridColumns(getContext()), getAdapter().getItemCount()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void inflateMenu(ActionMode actionMode, Menu menu, int i) {
        if (actionMode instanceof ToolbarActionMode) {
            ((ToolbarActionMode) actionMode).inflateMenu(i);
        } else {
            actionMode.getMenuInflater().inflate(i, menu);
        }
    }
}

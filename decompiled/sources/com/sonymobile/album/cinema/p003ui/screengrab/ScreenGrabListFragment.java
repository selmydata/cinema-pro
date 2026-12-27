package com.sonymobile.album.cinema.p003ui.screengrab;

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
import com.sonymobile.album.cinema.common.p002os.Bundles;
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
import com.sonymobile.album.cinema.util.AndroidIntents;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.idd.value.IddContentType;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.util.ArrayList;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class ScreenGrabListFragment extends BaseGridFragment<ScreenGrabListAdapter> implements LoaderManager.LoaderCallbacks<Map<String, ScreenGrabItem>> {
    private static final String EXTRA_SCREEN_GRAB_DIR = "com.sonymobile.album.cinema.intent.extra.screen_grab_dir";
    private static final int LOADER = 101;
    private static final String REQUEST_CONFIRM_DELETE_ITEMS = "REQUEST_CONFIRM_DELETE_ITEMS";
    private ActionMode mActionMode;
    private DeleteActionTask mDeleteActionTask;
    private ProgressDialogHelper mProgressDialogHelper;
    private String mProjectName;
    private int mSelectedFavorites;
    private StorageType mStorageType;
    private final ItemChoiceHelper mItemChoiceHelper = new ItemChoiceHelper();
    private ActionMode.Callback mMultiSelectActionMode = new ActionMode.Callback() { // from class: com.sonymobile.album.cinema.ui.screengrab.ScreenGrabListFragment.2
        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
            ScreenGrabListFragment.this.mItemChoiceHelper.setChoiceMode(2);
            ScreenGrabListFragment.this.inflateMenu(actionMode, menu, C0877R.menu.action_mode_screengrab_list_multi_select);
            actionMode.setTag(this);
            ScreenGrabListFragment screenGrabListFragment = ScreenGrabListFragment.this;
            screenGrabListFragment.mSelectedFavorites = screenGrabListFragment.getSelectedFavoriteCount();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
            int checkedItemCount = ScreenGrabListFragment.this.mItemChoiceHelper.getCheckedItemCount();
            actionMode.setTitle(String.valueOf(checkedItemCount));
            boolean z = false;
            boolean z2 = checkedItemCount > 0;
            boolean z3 = checkedItemCount != 0 && checkedItemCount == ScreenGrabListFragment.this.mSelectedFavorites;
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
                ScreenGrabListFragment.this.startAddFavoriteAction();
                actionMode.finish();
                return true;
            }
            if (C0877R.id.action_remove_favorite == menuItem.getItemId()) {
                ScreenGrabListFragment.this.startRemoveFavoriteAction();
                actionMode.finish();
                return true;
            }
            if (C0877R.id.action_share == menuItem.getItemId()) {
                ScreenGrabListFragment.this.startShareAction();
                actionMode.finish();
                return true;
            }
            if (C0877R.id.action_delete == menuItem.getItemId()) {
                ScreenGrabListFragment.this.showDeleteDialog();
                return true;
            }
            if (C0877R.id.action_select_all != menuItem.getItemId()) {
                return false;
            }
            ScreenGrabListFragment.this.mItemChoiceHelper.allChoices(ScreenGrabListFragment.this.getAdapter().size(), true);
            ScreenGrabListFragment screenGrabListFragment = ScreenGrabListFragment.this;
            screenGrabListFragment.mSelectedFavorites = screenGrabListFragment.getSelectedFavoriteCount();
            ScreenGrabListFragment.this.mActionMode.invalidate();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public void onDestroyActionMode(ActionMode actionMode) {
            ScreenGrabListFragment.this.mItemChoiceHelper.setChoiceMode(0);
            ScreenGrabListFragment.this.mActionMode = null;
        }
    };
    private ActionMode.Callback mFavoriteActionMode = new ActionMode.Callback() { // from class: com.sonymobile.album.cinema.ui.screengrab.ScreenGrabListFragment.3
        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
            ScreenGrabListFragment.this.mItemChoiceHelper.setChoiceMode(2);
            ScreenGrabListFragment.this.inflateMenu(actionMode, menu, C0877R.menu.action_mode_favorite);
            actionMode.setTag(this);
            ScreenGrabListFragment screenGrabListFragment = ScreenGrabListFragment.this;
            screenGrabListFragment.mSelectedFavorites = screenGrabListFragment.getSelectedFavoriteCount();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
            int checkedItemCount = ScreenGrabListFragment.this.mItemChoiceHelper.getCheckedItemCount();
            actionMode.setTitle(String.valueOf(checkedItemCount));
            boolean z = false;
            boolean z2 = checkedItemCount > 0;
            menu.findItem(C0877R.id.action_add_favorite).setEnabled(z2);
            menu.findItem(C0877R.id.action_remove_favorite).setEnabled(z2);
            if (checkedItemCount != 0 && checkedItemCount == ScreenGrabListFragment.this.mSelectedFavorites) {
                z = true;
            }
            menu.findItem(C0877R.id.action_add_favorite).setVisible(!z);
            menu.findItem(C0877R.id.action_remove_favorite).setVisible(z);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onActionItemClicked(ActionMode actionMode, MenuItem menuItem) {
            if (C0877R.id.action_add_favorite == menuItem.getItemId()) {
                ScreenGrabListFragment.this.startAddFavoriteAction();
            } else if (C0877R.id.action_remove_favorite == menuItem.getItemId()) {
                ScreenGrabListFragment.this.startRemoveFavoriteAction();
            }
            actionMode.finish();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public void onDestroyActionMode(ActionMode actionMode) {
            ScreenGrabListFragment.this.mItemChoiceHelper.setChoiceMode(0);
            ScreenGrabListFragment.this.mActionMode = null;
        }
    };
    private ActionMode.Callback mShareActionMode = new ActionMode.Callback() { // from class: com.sonymobile.album.cinema.ui.screengrab.ScreenGrabListFragment.4
        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
            ScreenGrabListFragment.this.mItemChoiceHelper.setChoiceMode(2);
            ScreenGrabListFragment.this.inflateMenu(actionMode, menu, C0877R.menu.action_mode_share);
            actionMode.setTag(this);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
            int checkedItemCount = ScreenGrabListFragment.this.mItemChoiceHelper.getCheckedItemCount();
            actionMode.setTitle(String.valueOf(checkedItemCount));
            menu.findItem(C0877R.id.action_share).setEnabled(checkedItemCount > 0);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onActionItemClicked(ActionMode actionMode, MenuItem menuItem) {
            ScreenGrabListFragment.this.startShareAction();
            actionMode.finish();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public void onDestroyActionMode(ActionMode actionMode) {
            ScreenGrabListFragment.this.mItemChoiceHelper.setChoiceMode(0);
            ScreenGrabListFragment.this.mActionMode = null;
        }
    };
    private ActionMode.Callback mDeleteActionMode = new ActionMode.Callback() { // from class: com.sonymobile.album.cinema.ui.screengrab.ScreenGrabListFragment.5
        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
            ScreenGrabListFragment.this.mItemChoiceHelper.setChoiceMode(2);
            ScreenGrabListFragment.this.inflateMenu(actionMode, menu, C0877R.menu.action_mode_delete);
            actionMode.setTag(this);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
            int checkedItemCount = ScreenGrabListFragment.this.mItemChoiceHelper.getCheckedItemCount();
            actionMode.setTitle(String.valueOf(checkedItemCount));
            menu.findItem(C0877R.id.action_delete).setEnabled(checkedItemCount > 0);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onActionItemClicked(ActionMode actionMode, MenuItem menuItem) {
            ScreenGrabListFragment.this.showDeleteDialog();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public void onDestroyActionMode(ActionMode actionMode) {
            ScreenGrabListFragment.this.mItemChoiceHelper.setChoiceMode(0);
            ScreenGrabListFragment.this.mActionMode = null;
        }
    };

    public static ScreenGrabListFragment newInstance(String str, StorageType storageType) {
        Bundle bundle = new Bundle();
        bundle.putString("com.sonymobile.album.cinema.intent.extra.PROJECT_NAME", str);
        bundle.putSerializable("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", storageType);
        ScreenGrabListFragment screenGrabListFragment = new ScreenGrabListFragment();
        screenGrabListFragment.setArguments(bundle);
        return screenGrabListFragment;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment
    public int getGridColumns(Context context) {
        return context.getResources().getInteger(C0877R.integer.cine_arch_column_num_screengrab_list);
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setRetainInstance(true);
        setHasOptionsMenu(true);
        this.mProjectName = Bundles.getString(getArguments(), "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME", "");
        this.mStorageType = (StorageType) getArguments().getSerializable("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE");
        setAdapter(new ScreenGrabListAdapter(getLazyLoader(), getCacheManager()));
        getAdapter().setItemChoiceHelper(this.mItemChoiceHelper);
        this.mProgressDialogHelper = new ProgressDialogHelper(getActivity());
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment
    protected int getLayoutId() {
        return C0877R.layout.fragment_screengrab_list;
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
        getLoaderManager().initLoader(101, new Bundle(), this);
        startActionTaskObserver();
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        if (this.mActionMode == null) {
            getLoaderManager().restartLoader(101, new Bundle(), this);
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
        menuInflater.inflate(C0877R.menu.fragment_screengrab_list, menu);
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
        if (!str.equals("REQUEST_CONFIRM_DELETE_ITEMS")) {
            super.onDialogResult(str, i, intent);
            return;
        }
        if (i == -1) {
            ScreenGrabItem[] checkedItems = getCheckedItems();
            this.mDeleteActionTask = new DeleteActionTask(getContext(), this.mStorageType, checkedItems);
            this.mActionExecutor.execute(this.mDeleteActionTask);
            startActionTaskObserver();
            finishActionMode();
            IddScreenName iddScreenName = (IddScreenName) getActivity().getIntent().getSerializableExtra(IddScreenName.EXTRA_SCREEN_NAME, IddScreenName.class);
            IddDeleteActionEvent.create().from(iddScreenName).contents((IddContentType) getActivity().getIntent().getSerializableExtra(IddContentType.EXTRA_CONTENT_TYPE, IddContentType.class), checkedItems.length).send();
        }
    }

    @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
    public Loader<Map<String, ScreenGrabItem>> onCreateLoader(int i, Bundle bundle) {
        if (i == 101) {
            return new ScreenGrabItemLoader(getContext(), this.mProjectName, this.mStorageType);
        }
        throw new IllegalArgumentException();
    }

    @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
    public void onLoadFinished(Loader<Map<String, ScreenGrabItem>> loader, Map<String, ScreenGrabItem> map) {
        if (map.isEmpty()) {
            getActivity().finish();
            return;
        }
        getAdapter().syncTo(map);
        getAdapter().notifyItemRangeChanged(0, Math.min(getGridColumns(getContext()), getAdapter().getItemCount()));
        IddScreenEventDelegate.get(getActivity()).onContentShown(Integer.valueOf(map.size()));
    }

    @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
    public void onLoaderReset(Loader<Map<String, ScreenGrabItem>> loader) {
        getAdapter().clear();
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
        Uri uri = getAdapter().get(viewHolder.getAdapterPosition()).uri;
        IddContentType iddContentType = (IddContentType) getActivity().getIntent().getSerializableExtra(IddContentType.EXTRA_CONTENT_TYPE, IddContentType.class);
        if (iddContentType == IddContentType.CLIP_SCREEN_GRAB) {
            ScreenGrabPagerActivity.startClipScreenGrabPlayerActivity(getContext(), this.mProjectName, uri, getGrabUriList());
            return true;
        }
        if (iddContentType != IddContentType.FINAL_FILM_SCREEN_GRAB) {
            return true;
        }
        ScreenGrabPagerActivity.startCinemaScreenGrabPlayerActivity(getContext(), this.mProjectName, uri, getGrabUriList());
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

    private void doSelectItem(int i) {
        this.mItemChoiceHelper.toggleItemChecked(i);
        if (getAdapter().get(i).flagged) {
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
        ScreenGrabItem[] checkedItems = getCheckedItems();
        this.mActionExecutor.execute(new FavoriteActionTask(getContext(), true, this.mStorageType, checkedItems));
        IddScreenName iddScreenName = (IddScreenName) getActivity().getIntent().getSerializableExtra(IddScreenName.EXTRA_SCREEN_NAME, IddScreenName.class);
        IddFavoriteActionEvent.create().from(iddScreenName).contents((IddContentType) getActivity().getIntent().getSerializableExtra(IddContentType.EXTRA_CONTENT_TYPE, IddContentType.class), checkedItems.length).send();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startRemoveFavoriteAction() {
        this.mActionExecutor.execute(new FavoriteActionTask(getContext(), false, this.mStorageType, getCheckedItems()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startShareAction() {
        AndroidIntents.startSendChooserActivity(getContext(), getCheckedItemUri(), Constants.MIME_TYPE_IMAGES, (IddScreenName) getActivity().getIntent().getSerializableExtra(IddScreenName.EXTRA_SCREEN_NAME, IddScreenName.class), (IddContentType) getActivity().getIntent().getSerializableExtra(IddContentType.EXTRA_CONTENT_TYPE, IddContentType.class));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showDeleteDialog() {
        getDialogManager().showDialogForResult(CinemaDialogs.newDeleteDialog(getContext(), this.mItemChoiceHelper.getCheckedItemCount()), "REQUEST_CONFIRM_DELETE_ITEMS");
    }

    private ArrayList<Uri> getGrabUriList() {
        ArrayList<Uri> arrayList = new ArrayList<>();
        ScreenGrabListAdapter adapter = getAdapter();
        for (int i = 0; i < adapter.getItemCount(); i++) {
            arrayList.add(adapter.get(i).uri);
        }
        return arrayList;
    }

    private ScreenGrabItem[] getCheckedItems() {
        ScreenGrabListAdapter adapter = getAdapter();
        SparseIntArray checkedItems = this.mItemChoiceHelper.getCheckedItems();
        int size = checkedItems.size();
        ScreenGrabItem[] screenGrabItemArr = new ScreenGrabItem[size];
        for (int i = 0; i < size; i++) {
            screenGrabItemArr[checkedItems.valueAt(i)] = adapter.get(checkedItems.keyAt(i));
        }
        return screenGrabItemArr;
    }

    private Uri[] getCheckedItemUri() {
        ScreenGrabListAdapter adapter = getAdapter();
        SparseIntArray checkedItems = this.mItemChoiceHelper.getCheckedItems();
        int size = checkedItems.size();
        Uri[] uriArr = new Uri[size];
        for (int i = 0; i < size; i++) {
            uriArr[checkedItems.valueAt(i)] = adapter.get(checkedItems.keyAt(i)).uri;
        }
        return uriArr;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getSelectedFavoriteCount() {
        ScreenGrabListAdapter adapter = getAdapter();
        SparseIntArray checkedItems = this.mItemChoiceHelper.getCheckedItems();
        int size = checkedItems.size();
        int i = 0;
        for (int i2 = 0; i2 < size; i2++) {
            if (adapter.get(checkedItems.keyAt(i2)).flagged) {
                i++;
            }
        }
        return i;
    }

    private void finishActionMode() {
        ActionMode actionMode = this.mActionMode;
        if (actionMode != null) {
            actionMode.finish();
            this.mActionMode = null;
        }
    }

    private void startActionTaskObserver() {
        DeleteActionTask deleteActionTask = this.mDeleteActionTask;
        if (deleteActionTask != null) {
            deleteActionTask.registerProgressObserver(new ProgressActionTask.ProgressObserver() { // from class: com.sonymobile.album.cinema.ui.screengrab.ScreenGrabListFragment.1
                @Override // com.sonymobile.album.cinema.ui.action.ProgressActionTask.ProgressObserver
                public void onProgress(ProgressActionTask.Status status, int i, int i2) {
                    if (status == ProgressActionTask.Status.RUNNING && i2 >= 10) {
                        if (!ScreenGrabListFragment.this.mProgressDialogHelper.isShowing()) {
                            ScreenGrabListFragment.this.mProgressDialogHelper.showWithHorizontalBar(C0877R.string.cine_arch_dialog_delete_progress_txt);
                        }
                        ScreenGrabListFragment.this.mProgressDialogHelper.setProgress(i, i2);
                    } else if (ScreenGrabListFragment.this.mProgressDialogHelper.isShowing()) {
                        ScreenGrabListFragment.this.mProgressDialogHelper.dismiss();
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
    public void inflateMenu(ActionMode actionMode, Menu menu, int i) {
        if (actionMode instanceof ToolbarActionMode) {
            ((ToolbarActionMode) actionMode).inflateMenu(i);
        } else {
            actionMode.getMenuInflater().inflate(i, menu);
        }
    }
}

package com.sonymobile.album.cinema.p003ui.project;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.SparseIntArray;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.view.ActionMode;
import androidx.appcompat.widget.Toolbar;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.constraintlayout.widget.ConstraintSet;
import androidx.fragment.app.FragmentActivity;
import androidx.loader.app.LoaderManager;
import androidx.loader.content.Loader;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.snackbar.Snackbar;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.common.app.LazyLoader;
import com.sonymobile.album.cinema.common.app.LazyLoaderManager;
import com.sonymobile.album.cinema.common.dialog.ProgressDialogHelper;
import com.sonymobile.album.cinema.common.p002os.Bundles;
import com.sonymobile.album.cinema.common.view.ClickTicker;
import com.sonymobile.album.cinema.common.view.ToolbarActionMode;
import com.sonymobile.album.cinema.common.widget.ItemChoiceHelper;
import com.sonymobile.album.cinema.idd.event.IddDeleteActionEvent;
import com.sonymobile.album.cinema.idd.event.IddEditProjectTitleEvent;
import com.sonymobile.album.cinema.idd.event.IddFavoriteActionEvent;
import com.sonymobile.album.cinema.idd.event.IddScreenEventDelegate;
import com.sonymobile.album.cinema.idd.event.IddSortActionEvent;
import com.sonymobile.album.cinema.p003ui.action.DeleteActionTask;
import com.sonymobile.album.cinema.p003ui.action.DeleteProjectActionTask;
import com.sonymobile.album.cinema.p003ui.action.FavoriteActionTask;
import com.sonymobile.album.cinema.p003ui.action.ProgressActionTask;
import com.sonymobile.album.cinema.p003ui.action.RenameProjectActionTask;
import com.sonymobile.album.cinema.p003ui.common.BaseGridFragment;
import com.sonymobile.album.cinema.p003ui.common.CinemaDialogs;
import com.sonymobile.album.cinema.p003ui.common.ProjectNameInputDialog;
import com.sonymobile.album.cinema.p003ui.common.ReversedOrderClipItemCallback;
import com.sonymobile.album.cinema.p003ui.common.ScreenGrabItem;
import com.sonymobile.album.cinema.p003ui.common.ScreenGrabItemLoader;
import com.sonymobile.album.cinema.p003ui.screengrab.ScreenGrabListActivity;
import com.sonymobile.album.cinema.service.ProjectMigrationService;
import com.sonymobile.album.cinema.service.VideoCombineFormat;
import com.sonymobile.album.cinema.util.AndroidIntents;
import com.sonymobile.album.cinema.util.NotificationUtils;
import com.sonymobile.cinemapro.common.util.ArchiveIntents;
import com.sonymobile.cinemapro.common.util.CinemaProPreferences;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.PermissionUtils;
import com.sonymobile.cinemapro.common.util.idd.value.IddContentType;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import com.sonymobile.cinemapro.common.util.idd.value.IddSortKey;
import com.sonymobile.cinemapro.common.util.project.CinemaProject;
import com.sonymobile.cinemapro.common.util.project.ProjectInfo;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class ProjectFragment extends BaseGridFragment<ClipItemAdapter> {
    private static final int CAPTURE_RATE_LOADER_CAPACITY = 1000;
    private static final int CAPTURE_RATE_LOADER_THREAD_NUM = 10;
    private static final int LOADER_CLIP_ITEM = 101;
    private static final int LOADER_SCREEN_GRAB_ITEM = 102;
    private static final String LOADING_PROGRESS_TAG = "progress";
    private static final String REQUEST_CHECK_COMBINE_ERROR = "REQUEST_CHECK_COMBINE_ERROR";
    private static final String REQUEST_CONFIRM_COMBINE_DESCRIPTION = "REQUEST_CONFIRM_COMBINE_DESCRIPTION";
    private static final String REQUEST_CONFIRM_DELETE_CLIPS = "REQUEST_CONFIRM_DELETE_CLIPS";
    private static final String REQUEST_CONFIRM_DELETE_PROJECT = "REQUEST_CONFIRM_DELETE_PROJECT";
    private static final String REQUEST_INPUT_RENAME_PROJECT = "REQUEST_INPUT_RENAME_PROJECT";
    private static final int THRESHOLD_FOR_FILE_COUNT_IN_DIR = 10;
    private ActionMode mActionMode;
    private LazyLoaderManager mCaptureRateLoader;
    private Map<String, ClipItem> mClipItems;
    private DeleteActionTask mDeleteActionTask;
    private DeleteProjectActionTask mDeleteProjectActionTask;
    private boolean mIsOrderReversed;
    private ProgressDialogHelper mProgressDialogHelper;
    private ProjectInfo mProjectInfo;
    private String mProjectName;
    private RenameProjectActionTask mRenameProjectActionTask;
    private ScreenGrabItem mScreenGrabItem;
    private int mSelectedFavorites;
    private final String CAPTURE_RATE_LOADER_TAG = getClass().getSimpleName();
    private final ItemChoiceHelper mItemChoiceHelper = new ItemChoiceHelper();
    private final ClipCombineDelegate mClipCombineDelegate = new ClipCombineDelegate(this);
    private Map<String, ClipItem> mRemainingLoadClipItems = new HashMap();
    private StorageType mStorageType = StorageType.INTERNAL;
    private boolean mIsRenaming = false;
    private ProgressActionTask.ProgressObserver mDeleteProgressObserver = new ProgressActionTask.ProgressObserver() { // from class: com.sonymobile.album.cinema.ui.project.ProjectFragment.1
        @Override // com.sonymobile.album.cinema.ui.action.ProgressActionTask.ProgressObserver
        public void onProgress(ProgressActionTask.Status status, int i, int i2) {
            if (status == ProgressActionTask.Status.RUNNING && i2 >= 10) {
                if (!ProjectFragment.this.mProgressDialogHelper.isShowing()) {
                    ProjectFragment.this.mProgressDialogHelper.showWithHorizontalBar(C0877R.string.cine_arch_dialog_delete_progress_txt);
                }
                ProjectFragment.this.mProgressDialogHelper.setProgress(i, i2);
            } else if (ProjectFragment.this.mProgressDialogHelper.isShowing()) {
                ProjectFragment.this.mProgressDialogHelper.dismiss();
                ProjectFragment.this.mProgressDialogHelper.release();
            }
        }
    };
    private ProgressActionTask.ProgressObserver mDeleteProjectProgressObserver = new ProgressActionTask.ProgressObserver() { // from class: com.sonymobile.album.cinema.ui.project.ProjectFragment.2
        @Override // com.sonymobile.album.cinema.ui.action.ProgressActionTask.ProgressObserver
        public void onProgress(ProgressActionTask.Status status, int i, int i2) {
            if (status == ProgressActionTask.Status.RUNNING && i2 >= 10) {
                if (!ProjectFragment.this.mProgressDialogHelper.isShowing()) {
                    ProjectFragment.this.mProgressDialogHelper.showWithHorizontalBar(C0877R.string.cine_arch_dialog_delete_progress_txt);
                }
                ProjectFragment.this.mProgressDialogHelper.setProgress(i, i2);
            } else if (ProjectFragment.this.mProgressDialogHelper.isShowing()) {
                ProjectFragment.this.mProgressDialogHelper.dismiss();
                ProjectFragment.this.mProgressDialogHelper.release();
            }
        }
    };
    private final LoaderManager.LoaderCallbacks<Map<String, ClipItem>> mClipItemLoaderCallbacks = new LoaderManager.LoaderCallbacks<Map<String, ClipItem>>() { // from class: com.sonymobile.album.cinema.ui.project.ProjectFragment.3
        @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
        public Loader<Map<String, ClipItem>> onCreateLoader(int i, Bundle bundle) {
            if (i == 101) {
                return new ClipItemLoader(ProjectFragment.this.getContext(), ProjectFragment.this.getCacheManager(), ProjectFragment.this.mStorageType, ProjectFragment.this.mProjectName);
            }
            throw new IllegalArgumentException();
        }

        @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
        public void onLoadFinished(Loader<Map<String, ClipItem>> loader, Map<String, ClipItem> map) {
            ProjectFragment.this.mClipItems = map;
            if (ProjectFragment.this.mIsRenaming) {
                return;
            }
            if (ProjectFragment.this.isDataNotFound()) {
                ProjectFragment.this.getActivity().finish();
                return;
            }
            IddScreenEventDelegate.get(ProjectFragment.this.getActivity()).onContentShown(Integer.valueOf(ProjectFragment.this.mClipItems.size()));
            ProjectFragment.this.updateTitle();
            ProjectFragment.this.syncAdapter();
        }

        @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
        public void onLoaderReset(Loader<Map<String, ClipItem>> loader) {
            ProjectFragment.this.getAdapter().clear();
        }
    };
    private final LoaderManager.LoaderCallbacks<ScreenGrabItem> mScreenGrabItemLoaderCallbacks = new LoaderManager.LoaderCallbacks<ScreenGrabItem>() { // from class: com.sonymobile.album.cinema.ui.project.ProjectFragment.4
        @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
        public Loader<ScreenGrabItem> onCreateLoader(int i, Bundle bundle) {
            if (i == 102) {
                return new ScreenGrabItemLoader(ProjectFragment.this.getContext(), ProjectFragment.this.mStorageType, ProjectFragment.this.mProjectName);
            }
            throw new IllegalArgumentException();
        }

        @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
        public void onLoadFinished(Loader<ScreenGrabItem> loader, ScreenGrabItem screenGrabItem) {
            ProjectFragment.this.mScreenGrabItem = screenGrabItem;
            if (ProjectFragment.this.mIsRenaming) {
                return;
            }
            if (ProjectFragment.this.isDataNotFound()) {
                ProjectFragment.this.getActivity().finish();
            } else {
                ProjectFragment.this.updateTitle();
                ProjectFragment.this.syncAdapter();
            }
        }

        @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
        public void onLoaderReset(Loader<ScreenGrabItem> loader) {
            ProjectFragment.this.getAdapter().setScreenGrabItem(null);
        }
    };
    private ActionMode.Callback mMultiSelectActionMode = new ActionMode.Callback() { // from class: com.sonymobile.album.cinema.ui.project.ProjectFragment.8
        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
            ProjectFragment.this.mItemChoiceHelper.setChoiceMode(2);
            ProjectFragment.this.inflateMenu(actionMode, menu, C0877R.menu.action_mode_clip_list_multi_select);
            actionMode.setTag(this);
            ProjectFragment projectFragment = ProjectFragment.this;
            projectFragment.mSelectedFavorites = projectFragment.getSelectedFavoriteCount();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
            int checkedItemCount = ProjectFragment.this.mItemChoiceHelper.getCheckedItemCount();
            final Toolbar toolbar = (Toolbar) ProjectFragment.this.getAppCompatActivity().findViewById(C0877R.id.action_bar);
            final TextView textView = (TextView) ProjectFragment.this.getAppCompatActivity().findViewById(C0877R.id.toolbar_title);
            boolean z = checkedItemCount > 0;
            MenuItem menuItemFindItem = menu.findItem(C0877R.id.action_combine);
            menuItemFindItem.setVisible(z);
            boolean z2 = checkedItemCount != 0 && checkedItemCount == ProjectFragment.this.mSelectedFavorites;
            menu.findItem(C0877R.id.action_add_favorite).setVisible(!z2 && z);
            menu.findItem(C0877R.id.action_remove_favorite).setVisible(z2 && z);
            menu.findItem(C0877R.id.action_share).setVisible(z);
            menu.findItem(C0877R.id.action_delete).setVisible(z);
            final View viewFindViewById = toolbar.findViewById(menuItemFindItem.getItemId());
            if (viewFindViewById != null && viewFindViewById.getVisibility() == 0 && ProjectFragment.this.getAppCompatActivity().getResources().getConfiguration().orientation == 1) {
                actionMode.setTitle("");
                textView.setVisibility(0);
                textView.setText(String.valueOf(checkedItemCount));
                viewFindViewById.post(new Runnable() { // from class: com.sonymobile.album.cinema.ui.project.ProjectFragment.8.1
                    @Override // java.lang.Runnable
                    public void run() {
                        int[] iArr = new int[2];
                        viewFindViewById.getLocationOnScreen(iArr);
                        int i = iArr[0];
                        int i2 = ProjectFragment.this.getAppCompatActivity().getResources().getDisplayMetrics().widthPixels;
                        ConstraintLayout constraintLayout = (ConstraintLayout) ProjectFragment.this.getAppCompatActivity().findViewById(C0877R.id.action_bar_constraint_layout);
                        ConstraintSet constraintSet = new ConstraintSet();
                        constraintSet.clone(constraintLayout);
                        constraintSet.connect(textView.getId(), 6, 0, 6, toolbar.getNavigationIcon().getIntrinsicWidth() + toolbar.getContentInsetStart());
                        if (ProjectFragment.this.getAppCompatActivity().getResources().getConfiguration().getLayoutDirection() == 1) {
                            constraintSet.connect(textView.getId(), 7, 0, 7, i + viewFindViewById.getMeasuredWidth());
                        } else {
                            constraintSet.connect(textView.getId(), 7, 0, 7, i2 - i);
                        }
                        constraintSet.applyTo(constraintLayout);
                    }
                });
            } else {
                textView.setVisibility(8);
                actionMode.setTitle(String.valueOf(checkedItemCount));
            }
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onActionItemClicked(ActionMode actionMode, MenuItem menuItem) {
            if (C0877R.id.action_combine == menuItem.getItemId()) {
                ProjectFragment.this.checkAndStartCombine();
                return true;
            }
            if (C0877R.id.action_add_favorite == menuItem.getItemId()) {
                ProjectFragment.this.startAddFavoriteAction();
                actionMode.finish();
                return true;
            }
            if (C0877R.id.action_remove_favorite == menuItem.getItemId()) {
                ProjectFragment.this.startRemoveFavoriteAction();
                actionMode.finish();
                return true;
            }
            if (C0877R.id.action_share == menuItem.getItemId()) {
                ProjectFragment.this.startShareAction();
                actionMode.finish();
                return true;
            }
            if (C0877R.id.action_delete == menuItem.getItemId()) {
                ProjectFragment.this.showDeleteDialog();
                return true;
            }
            if (C0877R.id.action_select_all == menuItem.getItemId()) {
                ProjectFragment.this.mItemChoiceHelper.allChoices(ProjectFragment.this.getAdapter().size(), !ProjectFragment.this.mIsOrderReversed);
                ProjectFragment projectFragment = ProjectFragment.this;
                projectFragment.mSelectedFavorites = projectFragment.getSelectedFavoriteCount();
                ProjectFragment.this.mActionMode.invalidate();
                return true;
            }
            if (C0877R.id.action_delete_project != menuItem.getItemId()) {
                return false;
            }
            ProjectFragment.this.showDeleteProjectDialog();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public void onDestroyActionMode(ActionMode actionMode) {
            ProjectFragment.this.mItemChoiceHelper.setChoiceMode(0);
            ProjectFragment.this.hideLoadingProgress();
            ProjectFragment.this.getAppCompatActivity().findViewById(C0877R.id.toolbar_title).setVisibility(8);
            ProjectFragment.this.mActionMode = null;
        }
    };
    private ActionMode.Callback mCombineActionMode = new ActionMode.Callback() { // from class: com.sonymobile.album.cinema.ui.project.ProjectFragment.9
        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
            ProjectFragment.this.mItemChoiceHelper.setChoiceMode(2);
            ProjectFragment.this.inflateMenu(actionMode, menu, C0877R.menu.action_mode_combine);
            actionMode.setTag(this);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
            int checkedItemCount = ProjectFragment.this.mItemChoiceHelper.getCheckedItemCount();
            actionMode.setTitle(String.valueOf(checkedItemCount));
            menu.findItem(C0877R.id.action_combine).setEnabled(checkedItemCount > 0);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onActionItemClicked(ActionMode actionMode, MenuItem menuItem) {
            if (ProjectFragment.this.isSameFpsSelected()) {
                ProjectFragment.this.startCombineAction();
                actionMode.finish();
                return true;
            }
            ProjectFragment.this.showCombineDifferentFpsDialog();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public void onDestroyActionMode(ActionMode actionMode) {
            ProjectFragment.this.mItemChoiceHelper.setChoiceMode(0);
            ProjectFragment.this.mActionMode = null;
        }
    };
    private ActionMode.Callback mFavoriteActionMode = new ActionMode.Callback() { // from class: com.sonymobile.album.cinema.ui.project.ProjectFragment.10
        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
            ProjectFragment.this.mItemChoiceHelper.setChoiceMode(2);
            ProjectFragment.this.inflateMenu(actionMode, menu, C0877R.menu.action_mode_favorite);
            actionMode.setTag(this);
            ProjectFragment projectFragment = ProjectFragment.this;
            projectFragment.mSelectedFavorites = projectFragment.getSelectedFavoriteCount();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
            int checkedItemCount = ProjectFragment.this.mItemChoiceHelper.getCheckedItemCount();
            actionMode.setTitle(String.valueOf(checkedItemCount));
            boolean z = false;
            boolean z2 = checkedItemCount > 0;
            menu.findItem(C0877R.id.action_add_favorite).setEnabled(z2);
            menu.findItem(C0877R.id.action_remove_favorite).setEnabled(z2);
            if (checkedItemCount != 0 && checkedItemCount == ProjectFragment.this.mSelectedFavorites) {
                z = true;
            }
            menu.findItem(C0877R.id.action_add_favorite).setVisible(!z);
            menu.findItem(C0877R.id.action_remove_favorite).setVisible(z);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onActionItemClicked(ActionMode actionMode, MenuItem menuItem) {
            if (C0877R.id.action_add_favorite == menuItem.getItemId()) {
                ProjectFragment.this.startAddFavoriteAction();
            } else if (C0877R.id.action_remove_favorite == menuItem.getItemId()) {
                ProjectFragment.this.startRemoveFavoriteAction();
            }
            actionMode.finish();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public void onDestroyActionMode(ActionMode actionMode) {
            ProjectFragment.this.mItemChoiceHelper.setChoiceMode(0);
            ProjectFragment.this.mActionMode = null;
        }
    };
    private ActionMode.Callback mShareActionMode = new ActionMode.Callback() { // from class: com.sonymobile.album.cinema.ui.project.ProjectFragment.11
        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
            ProjectFragment.this.mItemChoiceHelper.setChoiceMode(2);
            ProjectFragment.this.inflateMenu(actionMode, menu, C0877R.menu.action_mode_share);
            actionMode.setTag(this);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
            int checkedItemCount = ProjectFragment.this.mItemChoiceHelper.getCheckedItemCount();
            actionMode.setTitle(String.valueOf(checkedItemCount));
            menu.findItem(C0877R.id.action_share).setEnabled(checkedItemCount > 0);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onActionItemClicked(ActionMode actionMode, MenuItem menuItem) {
            ProjectFragment.this.startShareAction();
            actionMode.finish();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public void onDestroyActionMode(ActionMode actionMode) {
            ProjectFragment.this.mItemChoiceHelper.setChoiceMode(0);
            ProjectFragment.this.mActionMode = null;
        }
    };
    private ActionMode.Callback mDeleteActionMode = new ActionMode.Callback() { // from class: com.sonymobile.album.cinema.ui.project.ProjectFragment.12
        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
            ProjectFragment.this.mItemChoiceHelper.setChoiceMode(2);
            ProjectFragment.this.inflateMenu(actionMode, menu, C0877R.menu.action_mode_delete);
            actionMode.setTag(this);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
            int checkedItemCount = ProjectFragment.this.mItemChoiceHelper.getCheckedItemCount();
            actionMode.setTitle(String.valueOf(checkedItemCount));
            menu.findItem(C0877R.id.action_delete).setEnabled(checkedItemCount > 0);
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public boolean onActionItemClicked(ActionMode actionMode, MenuItem menuItem) {
            ProjectFragment.this.showDeleteDialog();
            return true;
        }

        @Override // androidx.appcompat.view.ActionMode.Callback
        public void onDestroyActionMode(ActionMode actionMode) {
            ProjectFragment.this.mItemChoiceHelper.setChoiceMode(0);
            ProjectFragment.this.mActionMode = null;
        }
    };

    public static ProjectFragment newInstance(String str, StorageType storageType) {
        Bundle bundle = new Bundle();
        bundle.putString("com.sonymobile.album.cinema.intent.extra.PROJECT_NAME", str);
        bundle.putSerializable("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", storageType);
        ProjectFragment projectFragment = new ProjectFragment();
        projectFragment.setArguments(bundle);
        return projectFragment;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment
    public int getGridColumns(Context context) {
        return context.getResources().getInteger(C0877R.integer.cine_arch_column_num_clip_list);
    }

    @Override // androidx.fragment.app.Fragment
    public void onAttach(Context context) {
        super.onAttach(context);
        this.mClipCombineDelegate.onAttach(context);
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setRetainInstance(true);
        setHasOptionsMenu(true);
        String string = Bundles.getString(getArguments(), "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME", "");
        this.mProjectName = string;
        this.mProjectName = Bundles.getString(bundle, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME", string);
        this.mStorageType = (StorageType) getArguments().getSerializable("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE");
        this.mItemChoiceHelper.addExcludeItemViewType(0);
        this.mCaptureRateLoader = LazyLoaderManager.Factory.newLoaderManager(1000, 10);
        setAdapter(new ClipItemAdapter(getLazyLoader(), this.mCaptureRateLoader, getCacheManager()));
        getAdapter().setCallback(new ClipItemCallback());
        getAdapter().setItemChoiceHelper(this.mItemChoiceHelper);
        this.mProgressDialogHelper = new ProgressDialogHelper(getActivity());
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment
    protected int getLayoutId() {
        return C0877R.layout.fragment_project;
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
        getLoaderManager().initLoader(101, new Bundle(), this.mClipItemLoaderCallbacks);
        getLoaderManager().initLoader(102, new Bundle(), this.mScreenGrabItemLoaderCallbacks);
        startActionTaskObserver();
        this.mClipCombineDelegate.onStart();
        this.mCaptureRateLoader.resume();
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        if (!this.mRemainingLoadClipItems.isEmpty() || this.mIsRenaming) {
            showLoadingProgress(true);
        }
        updateTitle();
        updateProjectInfo();
        getLoaderManager().restartLoader(102, new Bundle(), this.mScreenGrabItemLoaderCallbacks);
        if (this.mActionMode == null) {
            getLoaderManager().restartLoader(101, new Bundle(), this.mClipItemLoaderCallbacks);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putString("com.sonymobile.album.cinema.intent.extra.PROJECT_NAME", this.mProjectName);
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        hideLoadingProgress();
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
        this.mClipCombineDelegate.onStop();
        this.mCaptureRateLoader.pause();
        stopActionTaskObserver();
    }

    @Override // androidx.fragment.app.Fragment
    public void onDetach() {
        this.mClipCombineDelegate.onDetach();
        super.onDetach();
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, androidx.fragment.app.Fragment
    public void onDestroy() {
        this.mCaptureRateLoader.shutdown();
        super.onDestroy();
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        super.onCreateOptionsMenu(menu, menuInflater);
        menuInflater.inflate(C0877R.menu.fragment_project, menu);
    }

    @Override // androidx.fragment.app.Fragment
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        if (ClickTicker.tick() || getActivity() == null) {
            return false;
        }
        if (menuItem.getItemId() == C0877R.id.action_select) {
            this.mActionMode = getAppCompatActivity().startSupportActionMode(this.mMultiSelectActionMode);
            return true;
        }
        if (menuItem.getItemId() == C0877R.id.action_combine) {
            this.mActionMode = getAppCompatActivity().startSupportActionMode(this.mCombineActionMode);
            return true;
        }
        if (menuItem.getItemId() == C0877R.id.action_favorite) {
            this.mActionMode = getAppCompatActivity().startSupportActionMode(this.mFavoriteActionMode);
            return true;
        }
        if (menuItem.getItemId() == C0877R.id.action_share) {
            this.mActionMode = getAppCompatActivity().startSupportActionMode(this.mShareActionMode);
            return true;
        }
        if (menuItem.getItemId() == C0877R.id.action_delete) {
            this.mActionMode = getAppCompatActivity().startSupportActionMode(this.mDeleteActionMode);
            return true;
        }
        if (menuItem.getItemId() == C0877R.id.action_sort) {
            performClipSort(menuItem);
            IddSortActionEvent.create().setSortKey(IddSortKey.DATE).send();
            return true;
        }
        if (menuItem.getItemId() == C0877R.id.action_delete_project) {
            showDeleteProjectDialog();
            return true;
        }
        if (menuItem.getItemId() == C0877R.id.action_rename_project) {
            getDialogManager().showDialogForResult(CinemaDialogs.newRenameProjectDialog(getContext(), this.mProjectName, this.mStorageType), REQUEST_INPUT_RENAME_PROJECT);
            return true;
        }
        return super.onOptionsItemSelected(menuItem);
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        Uri data;
        super.onActivityResult(i, i2, intent);
        if (i != 1000) {
            return;
        }
        if (i2 == -1) {
            if (intent == null || (data = intent.getData()) == null || !Objects.equals(intent.getStringExtra(ClipCombineActivity.EXTRA_PROJECT_KEY), this.mProjectName)) {
                return;
            }
            showCombineCompletedBar(data);
            return;
        }
        if (i2 == 1) {
            getDialogManager().showDialogForResult(CinemaDialogs.newCombineErrorDialog(getContext()), REQUEST_CHECK_COMBINE_ERROR);
        } else if (i2 == 2) {
            getDialogManager().showDialogForResult(CinemaDialogs.newCombineStorageFullErrorDialog(getContext()), REQUEST_CHECK_COMBINE_ERROR);
        }
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, com.sonymobile.album.cinema.common.dialog.OnDialogResultListener
    public void onDialogResult(String str, int i, Intent intent) {
        str.hashCode();
        switch (str) {
            case "REQUEST_CONFIRM_DELETE_PROJECT":
                if (i == -1) {
                    this.mDeleteProjectActionTask = new DeleteProjectActionTask(getContext(), this.mStorageType, this.mProjectName);
                    this.mActionExecutor.execute(this.mDeleteProjectActionTask);
                    this.mDeleteProjectActionTask.registerProgressObserver(this.mDeleteProjectProgressObserver);
                    IddDeleteActionEvent.create().from(IddScreenName.CLIP_LIST).contents(IddContentType.PROJECT, 1).send();
                    break;
                }
                break;
            case "REQUEST_INPUT_RENAME_PROJECT":
                if (i == -1) {
                    final String stringExtra = intent.getStringExtra(ProjectNameInputDialog.EXTRA_RESULT);
                    if (stringExtra != null) {
                        this.mIsRenaming = true;
                        showLoadingProgress(false);
                        this.mRenameProjectActionTask = new RenameProjectActionTask(getContext(), new RenameProjectActionTask.Callback() { // from class: com.sonymobile.album.cinema.ui.project.ProjectFragment.5
                            @Override // com.sonymobile.album.cinema.ui.action.RenameProjectActionTask.Callback
                            public void onFailed() {
                                ProjectFragment.this.mIsRenaming = false;
                                ProjectFragment.this.hideLoadingProgress();
                                ProjectFragment.this.stopActionTaskObserver();
                                ProjectFragment.this.mProgressDialogHelper.release();
                            }

                            @Override // com.sonymobile.album.cinema.ui.action.RenameProjectActionTask.Callback
                            public void onFinished() {
                                String projectRelativePath = ProjectPathUtils.getProjectRelativePath(stringExtra);
                                if (ProjectFragment.this.getContext() == null || !FileUtils.exists(ProjectFragment.this.getContext(), ProjectFragment.this.mStorageType, projectRelativePath)) {
                                    return;
                                }
                                if (TextUtils.equals(ProjectFragment.this.mProjectName, CinemaProPreferences.getLastProjectName(ProjectFragment.this.getContext()))) {
                                    CinemaProPreferences.setLastProjectName(ProjectFragment.this.getContext(), stringExtra);
                                }
                                ProjectFragment.this.mIsRenaming = false;
                                ProjectFragment.this.mProjectName = stringExtra;
                                ProjectFragment.this.updateTitle();
                                ProjectFragment.this.updateProjectInfo();
                                ProjectFragment.this.getLoaderManager().restartLoader(102, new Bundle(), ProjectFragment.this.mScreenGrabItemLoaderCallbacks);
                                ProjectFragment.this.getLoaderManager().restartLoader(101, new Bundle(), ProjectFragment.this.mClipItemLoaderCallbacks);
                                ProjectFragment.this.hideLoadingProgress();
                                ProjectFragment.this.stopActionTaskObserver();
                                ProjectFragment.this.mProgressDialogHelper.release();
                            }
                        }, this.mStorageType, this.mProjectName, stringExtra);
                        this.mActionExecutor.execute(this.mRenameProjectActionTask);
                    }
                }
                IddEditProjectTitleEvent.create().isEditCompleted(i == -1).send();
                break;
            case "REQUEST_CONFIRM_DELETE_CLIPS":
                if (i == -1) {
                    ClipItem[] checkedItems = getCheckedItems();
                    this.mDeleteActionTask = new DeleteActionTask(getContext(), this.mStorageType, checkedItems);
                    this.mActionExecutor.execute(this.mDeleteActionTask);
                    this.mDeleteActionTask.registerProgressObserver(this.mDeleteProgressObserver);
                    finishActionMode();
                    IddDeleteActionEvent.create().from(IddScreenName.CLIP_LIST).contents(IddContentType.CLIP, checkedItems.length).send();
                    break;
                }
                break;
            case "REQUEST_CHECK_COMBINE_ERROR":
                if (i == -1) {
                    NotificationUtils.cancel(getContext(), 1);
                    break;
                }
                break;
            default:
                super.onDialogResult(str, i, intent);
                break;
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
            ScreenGrabListActivity.startClipScreenGrabListActivity(getActivity(), this.mProjectName);
            return true;
        }
        if (itemViewType != 1) {
            return false;
        }
        ClipItem clipItem = (ClipItem) getAdapter().get(viewHolder.getAdapterPosition());
        ArchiveIntents.startPlayerActivity(getActivity(), clipItem.uri, getClipUriList(), this.mProjectName, this.mStorageType, getSortOrder(), clipItem.mimeType, CinemaProPreferences.getPrivacyPolicyValue(getActivity()));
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
        if (((ClipItem) getAdapter().get(i)).flagged) {
            if (this.mItemChoiceHelper.isItemChecked(i)) {
                this.mSelectedFavorites++;
            } else {
                this.mSelectedFavorites--;
            }
        }
        this.mActionMode.invalidate();
    }

    private void performClipSort(MenuItem menuItem) {
        boolean z = !this.mIsOrderReversed;
        this.mIsOrderReversed = z;
        if (z) {
            getAdapter().setCallback(new ReversedOrderClipItemCallback(new ClipItemCallback()));
            menuItem.setIcon(C0877R.drawable.cine_arch_clip_sort_ascending_icn);
            Toast.makeText(getContext(), C0877R.string.cine_arch_menu_sort_ascend_txt, 1).show();
        } else {
            getAdapter().setCallback(new ClipItemCallback());
            menuItem.setIcon(C0877R.drawable.cine_arch_clip_sort_descending_icn);
            Toast.makeText(getContext(), C0877R.string.cine_arch_menu_sort_descend_txt, 1).show();
        }
        getAdapter().notifyDataSetChanged();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateTitle() {
        if (this.mProjectName != null) {
            getActivity().setTitle(getString(C0877R.string.cine_arch_actionbar_title_clip_txt, this.mProjectName));
        } else {
            getActivity().setTitle(getString(C0877R.string.cine_arch_actionbar_title_clip_txt, ""));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateProjectInfo() {
        View view;
        if (PermissionUtils.hasStoragePermission(getContext()) && (view = getView()) != null) {
            this.mProjectInfo = CinemaProject.loadProjectInfo(getContext(), this.mStorageType, this.mProjectName);
            ProjectMigrationService.migrateProject(getContext(), this.mProjectName, this.mStorageType);
            getAdapter().setProjectInfo(this.mProjectInfo);
            if (this.mProjectInfo != null) {
                ((ViewGroup) view.findViewById(C0877R.id.layout_project_info)).setVisibility(0);
                ((TextView) view.findViewById(C0877R.id.txt_resolution)).setText(this.mProjectInfo.videoSizeText);
                ((TextView) view.findViewById(C0877R.id.txt_fps)).setText(this.mProjectInfo.fpsText);
                return;
            }
            ((ViewGroup) view.findViewById(C0877R.id.layout_project_info)).setVisibility(8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void checkAndStartCombine() {
        if (needToLoadUnacquiredCaptureRate()) {
            showLoadingProgress(true);
            loadUnacquiredCaptureRate();
            return;
        }
        hideLoadingProgress();
        if (isSameFpsSelected()) {
            startCombineAction();
            finishActionMode();
        } else {
            showCombineDifferentFpsDialog();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startCombineAction() {
        if (NotificationUtils.createNotificationChannel(getContext())) {
            Bundle bundle = new Bundle();
            if (this.mProjectInfo != null) {
                bundle.putString(VideoCombineFormat.KEY_MIME, "video/mp4");
                if (this.mProjectInfo.videoSizeWidth > 0 && this.mProjectInfo.videoSizeHeight > 0) {
                    bundle.putInt("width", this.mProjectInfo.videoSizeWidth);
                    bundle.putInt("height", this.mProjectInfo.videoSizeHeight);
                }
            } else {
                bundle.putString(VideoCombineFormat.KEY_MIME, "video/mp4");
            }
            ArrayList<Uri> arrayList = new ArrayList<>();
            Collections.addAll(arrayList, getCheckedItemUri());
            this.mClipCombineDelegate.startCombineAction(this.mProjectName, bundle, arrayList, this.mStorageType);
            return;
        }
        getDialogManager().showDialogForResult(CinemaDialogs.newCombineErrorDialog(getContext()), REQUEST_CHECK_COMBINE_ERROR);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startAddFavoriteAction() {
        ClipItem[] checkedItems = getCheckedItems();
        this.mActionExecutor.execute(new FavoriteActionTask(getContext(), true, this.mStorageType, checkedItems));
        IddFavoriteActionEvent.create().from(IddScreenName.CLIP_LIST).contents(IddContentType.CLIP, checkedItems.length).send();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startRemoveFavoriteAction() {
        this.mActionExecutor.execute(new FavoriteActionTask(getContext(), false, this.mStorageType, getCheckedItems()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startShareAction() {
        AndroidIntents.startSendChooserActivity(getContext(), getCheckedItemUri(), Constants.MIME_TYPE_VIDEOS, IddScreenName.CLIP_LIST, IddContentType.CLIP);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showDeleteDialog() {
        getDialogManager().showDialogForResult(CinemaDialogs.newDeleteDialog(getContext(), this.mItemChoiceHelper.getCheckedItemCount()), REQUEST_CONFIRM_DELETE_CLIPS);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showDeleteProjectDialog() {
        getDialogManager().showDialogForResult(CinemaDialogs.newDeleteProjectDialog(getContext()), REQUEST_CONFIRM_DELETE_PROJECT);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showCombineDifferentFpsDialog() {
        getDialogManager().showDialog(CinemaDialogs.newCombineDifferentFpsDescriptionDialog(getContext()), REQUEST_CONFIRM_COMBINE_DESCRIPTION);
    }

    private void showCombineCompletedBar(final Uri uri) {
        View view = getView();
        if (view == null) {
            return;
        }
        Snackbar.make(view, C0877R.string.cine_arch_message_creation_complete_txt, 0).setAction(C0877R.string.cine_arch_button_play_txt, new View.OnClickListener() { // from class: com.sonymobile.album.cinema.ui.project.ProjectFragment.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                FragmentActivity activity = ProjectFragment.this.getActivity();
                if (activity == null) {
                    return;
                }
                ArchiveIntents.startPlayerActivity(activity, uri, null, ProjectFragment.this.mProjectName, ProjectFragment.this.mStorageType, null, Constants.MIME_TYPE_VIDEOS, CinemaProPreferences.getPrivacyPolicyValue(ProjectFragment.this.getActivity()));
            }
        }).show();
    }

    private ArrayList<Uri> getClipUriList() {
        ArrayList<Uri> arrayList = new ArrayList<>();
        ClipItemAdapter adapter = getAdapter();
        for (int i = 0; i < adapter.getItemCount(); i++) {
            if (adapter.get(i) instanceof ClipItem) {
                arrayList.add(((ClipItem) getAdapter().get(i)).uri);
            }
        }
        return arrayList;
    }

    private ClipItem[] getCheckedItems() {
        ClipItemAdapter adapter = getAdapter();
        SparseIntArray checkedItems = this.mItemChoiceHelper.getCheckedItems();
        int size = checkedItems.size();
        ClipItem[] clipItemArr = new ClipItem[size];
        for (int i = 0; i < size; i++) {
            clipItemArr[checkedItems.valueAt(i)] = (ClipItem) adapter.get(checkedItems.keyAt(i));
        }
        return clipItemArr;
    }

    private Uri[] getCheckedItemUri() {
        ClipItemAdapter adapter = getAdapter();
        SparseIntArray checkedItems = this.mItemChoiceHelper.getCheckedItems();
        int size = checkedItems.size();
        Uri[] uriArr = new Uri[size];
        for (int i = 0; i < size; i++) {
            uriArr[checkedItems.valueAt(i)] = ((ClipItem) adapter.get(checkedItems.keyAt(i))).uri;
        }
        return uriArr;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getSelectedFavoriteCount() {
        ClipItemAdapter adapter = getAdapter();
        SparseIntArray checkedItems = this.mItemChoiceHelper.getCheckedItems();
        int size = checkedItems.size();
        int i = 0;
        for (int i2 = 0; i2 < size; i2++) {
            if (((ClipItem) adapter.get(checkedItems.keyAt(i2))).flagged) {
                i++;
            }
        }
        return i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void finishActionMode() {
        ActionMode actionMode = this.mActionMode;
        if (actionMode != null) {
            actionMode.finish();
            this.mActionMode = null;
        }
    }

    private void startActionTaskObserver() {
        DeleteActionTask deleteActionTask = this.mDeleteActionTask;
        if (deleteActionTask != null) {
            deleteActionTask.registerProgressObserver(this.mDeleteProgressObserver);
        }
        DeleteProjectActionTask deleteProjectActionTask = this.mDeleteProjectActionTask;
        if (deleteProjectActionTask != null) {
            deleteProjectActionTask.registerProgressObserver(this.mDeleteProjectProgressObserver);
        }
        ProgressDialogHelper progressDialogHelper = this.mProgressDialogHelper;
        if (progressDialogHelper == null || progressDialogHelper.isShowing()) {
            return;
        }
        this.mProgressDialogHelper.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopActionTaskObserver() {
        DeleteActionTask deleteActionTask = this.mDeleteActionTask;
        if (deleteActionTask != null) {
            deleteActionTask.unregisterProgressObserver();
        }
        DeleteProjectActionTask deleteProjectActionTask = this.mDeleteProjectActionTask;
        if (deleteProjectActionTask != null) {
            deleteProjectActionTask.unregisterProgressObserver();
        }
        ProgressDialogHelper progressDialogHelper = this.mProgressDialogHelper;
        if (progressDialogHelper == null || !progressDialogHelper.isShowing()) {
            return;
        }
        this.mProgressDialogHelper.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isDataNotFound() {
        ScreenGrabItem screenGrabItem;
        Map<String, ClipItem> map = this.mClipItems;
        return (map == null || !map.isEmpty() || (screenGrabItem = this.mScreenGrabItem) == null || screenGrabItem.numberOfScreenGrabs != 0 || projectInfoExists()) ? false : true;
    }

    private boolean projectInfoExists() {
        if (this.mProjectName == null) {
            return false;
        }
        return FileUtils.exists(getContext(), this.mStorageType, ProjectPathUtils.getProjectRelativePath(this.mProjectName) + Constants.FILE_PROJECT_INFO);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void syncAdapter() {
        ScreenGrabItem screenGrabItem;
        if (getContext() == null || (screenGrabItem = this.mScreenGrabItem) == null || this.mClipItems == null) {
            return;
        }
        if (screenGrabItem.numberOfScreenGrabs == 0) {
            getAdapter().setScreenGrabItem(null);
        } else {
            getAdapter().setScreenGrabItem(this.mScreenGrabItem);
        }
        getAdapter().syncTo(this.mClipItems);
        getAdapter().notifyItemRangeChanged(0, Math.min(getGridColumns(getContext()), getAdapter().getItemCount()));
    }

    private boolean needToLoadUnacquiredCaptureRate() {
        ClipItem[] checkedItems = getCheckedItems();
        this.mRemainingLoadClipItems.clear();
        boolean z = false;
        for (ClipItem clipItem : checkedItems) {
            if (this.mRemainingLoadClipItems.size() >= 1000) {
                break;
            }
            if (getCacheManager().get(clipItem.getCaptureRateCacheKey()) == null) {
                this.mRemainingLoadClipItems.put(clipItem.getContentKey(), clipItem);
                z = true;
            }
        }
        return z;
    }

    private void loadUnacquiredCaptureRate() {
        this.mCaptureRateLoader.resume();
        for (ClipItem clipItem : new ArrayList(this.mRemainingLoadClipItems.values())) {
            clipItem.loadCaptureRate(this.mCaptureRateLoader, clipItem.createCaptureRateLoader(getContext()), getCaptureRateLoaderCallbacks(), this.CAPTURE_RATE_LOADER_TAG);
        }
    }

    private LazyLoaderManager.LazyLoaderCallbacks<ClipItem> getCaptureRateLoaderCallbacks() {
        return new LazyLoaderManager.LazyLoaderCallbacks<ClipItem>() { // from class: com.sonymobile.album.cinema.ui.project.ProjectFragment.7
            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCompleted(LazyLoader lazyLoader, ClipItem clipItem) {
                ProjectFragment.this.getCacheManager().put(clipItem.getCaptureRateCacheKey(), new ClipItemCaptureRate(clipItem.captureRate));
                ProjectFragment.this.mClipItems.put(clipItem.getContentKey(), clipItem);
                ProjectFragment.this.mRemainingLoadClipItems.remove(clipItem.getContentKey());
                if (!ProjectFragment.this.mRemainingLoadClipItems.isEmpty() || ProjectFragment.this.mActionMode == null) {
                    return;
                }
                ProjectFragment.this.syncAdapter();
                ProjectFragment.this.checkAndStartCombine();
            }

            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCanceled() {
                ProjectFragment.this.mCaptureRateLoader.pause();
                ProjectFragment.this.hideLoadingProgress();
                ProjectFragment.this.showCombineDifferentFpsDialog();
                ProjectFragment.this.finishActionMode();
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isSameFpsSelected() {
        ClipItem[] checkedItems = getCheckedItems();
        for (int i = 0; i < checkedItems.length; i++) {
            if (i > 0 && !TextUtils.equals(checkedItems[0].captureRate, checkedItems[i].captureRate)) {
                return false;
            }
        }
        return true;
    }

    private String getSortOrder() {
        if (this.mIsOrderReversed) {
            return "datetaken ASC , _data ASC ";
        }
        return "datetaken DESC , _data DESC ";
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

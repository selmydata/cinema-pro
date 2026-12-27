package com.sonymobile.album.cinema.p003ui.screengrab;

import android.R;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentSender;
import android.net.Uri;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import androidx.appcompat.widget.ActionMenuView;
import androidx.core.util.Pair;
import androidx.fragment.app.Fragment;
import androidx.loader.app.LoaderManager;
import androidx.loader.content.Loader;
import androidx.recyclerview.widget.DefaultItemAnimator;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.PagerSnapHelper;
import androidx.recyclerview.widget.RecyclerView;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.common.dialog.DialogManager;
import com.sonymobile.album.cinema.common.dialog.OnDialogResultListener;
import com.sonymobile.album.cinema.common.p002os.Bundles;
import com.sonymobile.album.cinema.common.widget.ActionMenuViewWrapper;
import com.sonymobile.album.cinema.common.widget.ItemClickHelper;
import com.sonymobile.album.cinema.common.widget.ItemSnapHelper;
import com.sonymobile.album.cinema.common.widget.OffsetItemDecoration;
import com.sonymobile.album.cinema.common.widget.ScreenGrabCustomImageView;
import com.sonymobile.album.cinema.idd.event.IddActionRotateEvent;
import com.sonymobile.album.cinema.idd.event.IddDeleteActionEvent;
import com.sonymobile.album.cinema.idd.event.IddFavoriteActionEvent;
import com.sonymobile.album.cinema.idd.event.IddPlayEvent;
import com.sonymobile.album.cinema.idd.event.IddPlayerClosedEvent;
import com.sonymobile.album.cinema.idd.event.IddScreenEventDelegate;
import com.sonymobile.album.cinema.p003ui.action.DeleteActionTask;
import com.sonymobile.album.cinema.p003ui.action.FavoriteActionTask;
import com.sonymobile.album.cinema.p003ui.action.ProgressActionTask;
import com.sonymobile.album.cinema.p003ui.action.RotateActionTask;
import com.sonymobile.album.cinema.p003ui.common.CinemaDialogs;
import com.sonymobile.album.cinema.util.AndroidIntents;
import com.sonymobile.album.cinema.util.CinemaArchivePreferences;
import com.sonymobile.album.cinema.util.PackageUtils;
import com.sonymobile.album.cinema.util.ViewAnimatorUtils;
import com.sonymobile.cinemapro.common.util.ArchiveIntents;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.common.util.idd.IddUtilCommon;
import com.sonymobile.cinemapro.common.util.idd.value.IddContentType;
import com.sonymobile.cinemapro.common.util.idd.value.IddRotateDirection;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ExecutorService;

/* JADX INFO: loaded from: classes.dex */
public class ScreenGrabPagerFragment extends Fragment implements LoaderManager.LoaderCallbacks<Map<String, ScreenGrabItem>>, ItemSnapHelper.OnSnapItemChangedListener, ActionMenuView.OnMenuItemClickListener, OnDialogResultListener {
    private static final String EXTRA_IS_SHOW_OTHER_CONTENT = "com.sonymobile.album.cinema.intent.extra.is_show_other_content";
    private static final String EXTRA_SCREEN_GRAB_DIR = "com.sonymobile.album.cinema.intent.extra.screen_grab_dir";
    private static final int LOADER = 101;
    private static final String REQUEST_CONFIRM_DELETE_ITEMS = "REQUEST_CONFIRM_DELETE_ITEMS";
    private static final String REQUEST_VIEW_ITEM_DETAILS = "REQUEST_VIEW_ITEM_DETAILS";
    private static final String THREAD_NAME = "ActionTask";
    private ExecutorService mActionExecutor;
    private ScreenGrabPagerAdapter mAdapter;
    private Uri mContentUri;
    private DialogManager mDialogManager;
    private View mEmptyView;
    private String mProjectName;
    private RecyclerView mRecyclerView;
    private int mRotate;
    private RotateActionTask mRotateActionTask;
    private StorageType mStorageType;
    private List<Uri> mGrabUriList = new ArrayList();
    private boolean mIsOtherShowContent = false;
    private final ItemSnapHelper mItemSnapHelper = new ItemSnapHelper(new PagerSnapHelper(), this);
    private final ItemClickHelper mItemClickHelper = new ItemClickHelper(new ItemClickHelper.SimpleOnItemClickListener() { // from class: com.sonymobile.album.cinema.ui.screengrab.ScreenGrabPagerFragment.1
        @Override // com.sonymobile.album.cinema.common.widget.ItemClickHelper.SimpleOnItemClickListener, com.sonymobile.album.cinema.common.widget.ItemClickHelper.OnItemClickListener
        public boolean onItemClick(RecyclerView recyclerView, RecyclerView.ViewHolder viewHolder, View view) {
            if (ScreenGrabPagerFragment.this.getActivity() == null) {
                return false;
            }
            WindowInsetsController windowInsetsController = ScreenGrabPagerFragment.this.getActivity().getWindow().getDecorView().getWindowInsetsController();
            WindowInsets windowInsets = ((WindowManager) ScreenGrabPagerFragment.this.getActivity().getSystemService("window")).getCurrentWindowMetrics().getWindowInsets();
            boolean zIsVisible = windowInsets.isVisible(WindowInsets.Type.statusBars());
            boolean zIsVisible2 = windowInsets.isVisible(WindowInsets.Type.navigationBars());
            if (windowInsetsController == null) {
                return true;
            }
            if (!zIsVisible && !zIsVisible2) {
                windowInsetsController.show(WindowInsets.Type.statusBars());
                windowInsetsController.show(WindowInsets.Type.navigationBars());
                return true;
            }
            windowInsetsController.hide(WindowInsets.Type.statusBars());
            windowInsetsController.hide(WindowInsets.Type.navigationBars());
            return true;
        }
    });
    private final RecyclerView.AdapterDataObserver mAdapterDataObserver = new RecyclerView.AdapterDataObserver() { // from class: com.sonymobile.album.cinema.ui.screengrab.ScreenGrabPagerFragment.2
        @Override // androidx.recyclerview.widget.RecyclerView.AdapterDataObserver
        public void onChanged() {
            ScreenGrabPagerFragment.this.setEmptyViewVisibility();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.AdapterDataObserver
        public void onItemRangeChanged(int i, int i2, Object obj) {
            ScreenGrabPagerFragment.this.setEmptyViewVisibility();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.AdapterDataObserver
        public void onItemRangeInserted(int i, int i2) {
            ScreenGrabPagerFragment.this.setEmptyViewVisibility();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.AdapterDataObserver
        public void onItemRangeRemoved(int i, int i2) {
            ScreenGrabPagerFragment.this.setEmptyViewVisibility();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.AdapterDataObserver
        public void onItemRangeMoved(int i, int i2, int i3) {
            ScreenGrabPagerFragment.this.setEmptyViewVisibility();
        }
    };
    private final ScreenGrabCustomImageView.OnStateChangedListener mStateChangedListener = new ScreenGrabCustomImageView.OnStateChangedListener() { // from class: com.sonymobile.album.cinema.ui.screengrab.ScreenGrabPagerFragment.3
        @Override // com.sonymobile.album.cinema.common.widget.ScreenGrabCustomImageView.OnStateChangedListener
        public void onStateChanged(ScreenGrabCustomImageView.ImageState imageState) {
            if (imageState == ScreenGrabCustomImageView.ImageState.TRANSLATING) {
                ScreenGrabPagerFragment.this.mRecyclerView.setLayoutFrozen(true);
            } else {
                ScreenGrabPagerFragment.this.mRecyclerView.setLayoutFrozen(false);
            }
        }

        @Override // com.sonymobile.album.cinema.common.widget.ScreenGrabCustomImageView.OnStateChangedListener
        public void onSwipeDownFinished() {
            IddPlayerClosedEvent.create().closedBy(IddUtilCommon.ClosedBy.SWIPE).contentType(ScreenGrabPagerFragment.this.getContentType()).send();
            ScreenGrabPagerFragment.this.getActivity().finish();
        }

        @Override // com.sonymobile.album.cinema.common.widget.ScreenGrabCustomImageView.OnStateChangedListener
        public void onSwipeDownStarted() {
            WindowInsetsController windowInsetsController = ScreenGrabPagerFragment.this.getActivity().getWindow().getDecorView().getWindowInsetsController();
            windowInsetsController.hide(WindowInsets.Type.statusBars());
            windowInsetsController.hide(WindowInsets.Type.navigationBars());
        }
    };
    private final ProgressActionTask.ProgressObserver mRotateProgressObserver = new ProgressActionTask.ProgressObserver() { // from class: com.sonymobile.album.cinema.ui.screengrab.ScreenGrabPagerFragment.4
        @Override // com.sonymobile.album.cinema.ui.action.ProgressActionTask.ProgressObserver
        public void onProgress(ProgressActionTask.Status status, int i, int i2) {
            RecyclerView.ViewHolder snapItemViewHolder;
            if (status != ProgressActionTask.Status.FINISHED || (snapItemViewHolder = ScreenGrabPagerFragment.this.mItemSnapHelper.getSnapItemViewHolder()) == null) {
                return;
            }
            int adapterPosition = snapItemViewHolder.getAdapterPosition();
            ScreenGrabPagerFragment screenGrabPagerFragment = ScreenGrabPagerFragment.this;
            screenGrabPagerFragment.initRecyclerView(screenGrabPagerFragment.mRecyclerView);
            ScreenGrabPagerFragment.this.mRecyclerView.scrollToPosition(adapterPosition);
            if (ScreenGrabPagerFragment.this.mRotateActionTask != null) {
                ScreenGrabPagerFragment.this.mRotateActionTask.unregisterProgressObserver();
                ScreenGrabPagerFragment.this.mRotateActionTask = null;
            }
        }
    };

    public static ScreenGrabPagerFragment newInstance(String str, Uri uri, ArrayList<Uri> arrayList, StorageType storageType) {
        Bundle bundle = new Bundle();
        bundle.putString("com.sonymobile.album.cinema.intent.extra.PROJECT_NAME", str);
        bundle.putParcelable(EXTRA_SCREEN_GRAB_DIR, uri);
        bundle.putParcelableArrayList(ArchiveIntents.EXTRA_PLAY_LIST_KEY, arrayList);
        bundle.putSerializable("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", storageType);
        ScreenGrabPagerFragment screenGrabPagerFragment = new ScreenGrabPagerFragment();
        screenGrabPagerFragment.setArguments(bundle);
        return screenGrabPagerFragment;
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setHasOptionsMenu(true);
        setRetainInstance(true);
        setAdapter(new ScreenGrabPagerAdapter(this.mStateChangedListener));
        this.mProjectName = Bundles.getString(getArguments(), "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME");
        this.mGrabUriList = Bundles.getParcelableArrayList(getArguments(), Uri.class, ArchiveIntents.EXTRA_PLAY_LIST_KEY);
        this.mContentUri = (Uri) Bundles.getParcelable(getArguments(), EXTRA_SCREEN_GRAB_DIR, Uri.class, null);
        this.mStorageType = (StorageType) getArguments().getSerializable("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE");
        this.mIsOtherShowContent = Bundles.getBoolean(getArguments(), EXTRA_IS_SHOW_OTHER_CONTENT, false);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        if (this.mActionExecutor == null) {
            this.mActionExecutor = ThreadUtil.buildExecutor(getActivity().getApplicationContext(), THREAD_NAME);
        }
        return layoutInflater.inflate(C0877R.layout.fragment_screengrab_pager, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        this.mRecyclerView = (RecyclerView) view.findViewById(R.id.list);
        this.mEmptyView = view.findViewById(R.id.empty);
        initRecyclerView(this.mRecyclerView);
        this.mRecyclerView.setAdapter(this.mAdapter);
        this.mItemSnapHelper.attachToRecyclerView(this.mRecyclerView);
        this.mItemClickHelper.attachToRecyclerView(this.mRecyclerView);
        view.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: com.sonymobile.album.cinema.ui.screengrab.ScreenGrabPagerFragment.5
            @Override // android.view.View.OnApplyWindowInsetsListener
            public WindowInsets onApplyWindowInsets(View view2, WindowInsets windowInsets) {
                boolean zIsVisible = windowInsets.isVisible(WindowInsets.Type.statusBars());
                boolean zIsVisible2 = windowInsets.isVisible(WindowInsets.Type.navigationBars());
                if (!zIsVisible && !zIsVisible2) {
                    ViewAnimatorUtils.createFadeOutAnimator(ScreenGrabPagerFragment.this.getView().findViewById(C0877R.id.action_menu_wrapper), 8).start();
                } else {
                    ViewAnimatorUtils.createFadeInAnimator(ScreenGrabPagerFragment.this.getView().findViewById(C0877R.id.action_menu_wrapper)).start();
                }
                return windowInsets;
            }
        });
        ((ActionMenuViewWrapper) getView().findViewById(C0877R.id.action_menu_wrapper)).getActionMenuView().setOnMenuItemClickListener(this);
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        DialogManager dialogManagerFrom = DialogManager.from(getChildFragmentManager());
        this.mDialogManager = dialogManagerFrom;
        dialogManagerFrom.setOnDialogResultListener(this);
    }

    @Override // androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
        getLoaderManager().initLoader(101, new Bundle(), this);
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        setEmptyViewVisibility();
        getLoaderManager().restartLoader(101, new Bundle(), this);
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
        RotateActionTask rotateActionTask = this.mRotateActionTask;
        if (rotateActionTask != null) {
            rotateActionTask.unregisterProgressObserver();
            this.mRotateActionTask = null;
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        RecyclerView recyclerView = this.mRecyclerView;
        if (recyclerView != null) {
            recyclerView.setAdapter(null);
            this.mRecyclerView = null;
        }
        this.mEmptyView = null;
        this.mItemSnapHelper.detachFromRecyclerView();
        this.mItemClickHelper.detachFromRecyclerView();
        ExecutorService executorService = this.mActionExecutor;
        if (executorService != null) {
            executorService.shutdown();
            this.mActionExecutor = null;
        }
        super.onDestroyView();
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreateOptionsMenu(Menu menu, MenuInflater menuInflater) {
        super.onCreateOptionsMenu(menu, menuInflater);
        menuInflater.inflate(C0877R.menu.fragment_screengrab_pager, menu);
        menu.removeGroup(C0877R.id.menu_group_action);
        Menu menu2 = ((ActionMenuViewWrapper) getView().findViewById(C0877R.id.action_menu_wrapper)).getActionMenuView().getMenu();
        menu2.clear();
        menuInflater.inflate(C0877R.menu.fragment_screengrab_pager, menu2);
        menu2.removeGroup(C0877R.id.menu_group_option);
    }

    @Override // androidx.fragment.app.Fragment
    public void onPrepareOptionsMenu(Menu menu) {
        super.onPrepareOptionsMenu(menu);
        ActionMenuViewWrapper actionMenuViewWrapper = (ActionMenuViewWrapper) getView().findViewById(C0877R.id.action_menu_wrapper);
        Menu menu2 = actionMenuViewWrapper.getActionMenuView().getMenu();
        RecyclerView.ViewHolder snapItemViewHolder = this.mItemSnapHelper.getSnapItemViewHolder();
        if (snapItemViewHolder != null) {
            ScreenGrabItem screenGrabItem = this.mAdapter.get(snapItemViewHolder.getAdapterPosition());
            menu2.findItem(C0877R.id.action_add_favorite).setVisible(!screenGrabItem.flagged);
            menu2.findItem(C0877R.id.action_remove_favorite).setVisible(screenGrabItem.flagged);
        }
        ComponentName latestSendActionDestination = CinemaArchivePreferences.getLatestSendActionDestination(getContext());
        Intent component = AndroidIntents.createSendActionIntent(null, Constants.MIME_TYPE_IMAGES).setComponent(latestSendActionDestination);
        int dimensionPixelSize = getResources().getDimensionPixelSize(C0877R.dimen.cine_arch_action_bar_icon_size);
        if (latestSendActionDestination != null && PackageUtils.isActivityAvailable(getContext(), component)) {
            menu2.findItem(C0877R.id.action_latest_share).setVisible(true);
            menu2.findItem(C0877R.id.action_latest_share).setIcon(PackageUtils.getActivityIcon(getContext(), latestSendActionDestination, dimensionPixelSize));
        } else {
            menu2.findItem(C0877R.id.action_latest_share).setVisible(false);
        }
        actionMenuViewWrapper.relayout();
    }

    @Override // androidx.appcompat.widget.ActionMenuView.OnMenuItemClickListener
    public boolean onMenuItemClick(MenuItem menuItem) {
        return onOptionsItemSelected(menuItem);
    }

    @Override // androidx.fragment.app.Fragment
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        if (getActivity() == null) {
            return false;
        }
        if (C0877R.id.action_share == menuItem.getItemId()) {
            startShareAction();
            return true;
        }
        if (C0877R.id.action_latest_share == menuItem.getItemId()) {
            startLatestShareAction();
            return true;
        }
        if (C0877R.id.action_add_favorite == menuItem.getItemId()) {
            startAddFavoriteAction();
            return true;
        }
        if (C0877R.id.action_remove_favorite == menuItem.getItemId()) {
            startRemoveFavoriteAction();
            return true;
        }
        if (C0877R.id.action_delete == menuItem.getItemId()) {
            this.mDialogManager.showDialogForResult(CinemaDialogs.newDeleteDialog(getContext(), 1), "REQUEST_CONFIRM_DELETE_ITEMS");
            return true;
        }
        if (C0877R.id.action_use_as == menuItem.getItemId()) {
            startUseAsAction();
            return true;
        }
        if (C0877R.id.action_rotate_right == menuItem.getItemId()) {
            startRotateAction(90, IddRotateDirection.RIGHT);
            return true;
        }
        if (C0877R.id.action_rotate_180 == menuItem.getItemId()) {
            startRotateAction(180, IddRotateDirection.UPSIDE_DOWN);
            return true;
        }
        if (C0877R.id.action_rotate_left == menuItem.getItemId()) {
            startRotateAction(270, IddRotateDirection.LEFT);
            return true;
        }
        if (C0877R.id.action_detail == menuItem.getItemId()) {
            RecyclerView.ViewHolder snapItemViewHolder = this.mItemSnapHelper.getSnapItemViewHolder();
            if (snapItemViewHolder != null) {
                ScreenGrabItem screenGrabItem = this.mAdapter.get(snapItemViewHolder.getAdapterPosition());
                this.mDialogManager.showDialog(CinemaDialogs.newDetailDialog(getContext(), screenGrabItem.dateTaken, screenGrabItem.size, screenGrabItem.uri, screenGrabItem.width, screenGrabItem.height, screenGrabItem.contentRecordSettingsItem), REQUEST_VIEW_ITEM_DETAILS);
            }
            return true;
        }
        return super.onOptionsItemSelected(menuItem);
    }

    @Override // com.sonymobile.album.cinema.common.widget.ItemSnapHelper.OnSnapItemChangedListener
    public void onSnapItemChanged(RecyclerView recyclerView, RecyclerView.ViewHolder viewHolder, int i) {
        if (getActivity() == null) {
            return;
        }
        Menu menu = ((ActionMenuViewWrapper) getView().findViewById(C0877R.id.action_menu_wrapper)).getActionMenuView().getMenu();
        if (i == 0) {
            int size = menu.size();
            for (int i2 = 0; i2 < size; i2++) {
                menu.getItem(i2).setEnabled(true);
            }
            getActivity().invalidateOptionsMenu();
            IddPlayEvent.create().contentType(getContentType()).destinationToSave(this.mStorageType).send();
            return;
        }
        if (i != 2) {
            return;
        }
        int size2 = menu.size();
        for (int i3 = 0; i3 < size2; i3++) {
            menu.getItem(i3).setEnabled(false);
        }
    }

    @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
    public Loader<Map<String, ScreenGrabItem>> onCreateLoader(int i, Bundle bundle) {
        if (i == 101) {
            return new ScreenGrabItemLoader(getContext(), this.mProjectName, this.mGrabUriList, this.mStorageType);
        }
        throw new IllegalArgumentException();
    }

    @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
    public void onLoadFinished(Loader<Map<String, ScreenGrabItem>> loader, Map<String, ScreenGrabItem> map) {
        if (map.isEmpty()) {
            getActivity().finish();
            return;
        }
        RecyclerView.ViewHolder snapItemViewHolder = this.mItemSnapHelper.getSnapItemViewHolder();
        boolean zIsEmpty = this.mAdapter.isEmpty();
        this.mAdapter.syncTo(map);
        RecyclerView recyclerView = this.mRecyclerView;
        if (recyclerView != null) {
            if (zIsEmpty) {
                recyclerView.scrollToPosition(this.mAdapter.indexOfKey(this.mContentUri.getPath()));
            } else if (snapItemViewHolder != null && snapItemViewHolder.getAdapterPosition() >= this.mAdapter.getItemCount()) {
                this.mRecyclerView.scrollToPosition(this.mAdapter.getItemCount() - 1);
            }
        }
        getActivity().invalidateOptionsMenu();
        IddScreenEventDelegate.get(getActivity()).onContentShown(Integer.valueOf(map.size()));
    }

    @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
    public void onLoaderReset(Loader<Map<String, ScreenGrabItem>> loader) {
        this.mAdapter.clear();
    }

    @Override // com.sonymobile.album.cinema.common.dialog.OnDialogResultListener
    public void onDialogResult(String str, int i, Intent intent) {
        str.hashCode();
        if (str.equals("REQUEST_CONFIRM_DELETE_ITEMS") && i == -1) {
            RecyclerView.ViewHolder snapItemViewHolder = this.mItemSnapHelper.getSnapItemViewHolder();
            this.mRecyclerView.setLayoutFrozen(false);
            if (snapItemViewHolder != null) {
                this.mActionExecutor.submit(new DeleteActionTask(getContext(), this.mStorageType, this.mAdapter.get(snapItemViewHolder.getAdapterPosition())));
                IddScreenName iddScreenName = (IddScreenName) getActivity().getIntent().getSerializableExtra(IddScreenName.EXTRA_SCREEN_NAME, IddScreenName.class);
                IddDeleteActionEvent.create().from(iddScreenName).contents((IddContentType) getActivity().getIntent().getSerializableExtra(IddContentType.EXTRA_CONTENT_TYPE, IddContentType.class), 1).send();
            }
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i == 1000 && i2 == -1) {
            IddRotateDirection iddRotateDirection = IddRotateDirection.UNKNOWN;
            int i3 = this.mRotate;
            if (i3 == 90) {
                iddRotateDirection = IddRotateDirection.RIGHT;
            } else if (i3 == 180) {
                iddRotateDirection = IddRotateDirection.UPSIDE_DOWN;
            } else if (i3 == 270) {
                iddRotateDirection = IddRotateDirection.LEFT;
            }
            startRotateAction(this.mRotate, iddRotateDirection);
        }
    }

    private void startShareAction() {
        RecyclerView.ViewHolder snapItemViewHolder = this.mItemSnapHelper.getSnapItemViewHolder();
        if (snapItemViewHolder != null) {
            AndroidIntents.startSendChooserActivity(getContext(), this.mAdapter.get(snapItemViewHolder.getAdapterPosition()).uri, Constants.MIME_TYPE_IMAGES, (IddScreenName) getActivity().getIntent().getSerializableExtra(IddScreenName.EXTRA_SCREEN_NAME, IddScreenName.class), (IddContentType) getActivity().getIntent().getSerializableExtra(IddContentType.EXTRA_CONTENT_TYPE, IddContentType.class));
        }
    }

    private void startLatestShareAction() {
        RecyclerView.ViewHolder snapItemViewHolder = this.mItemSnapHelper.getSnapItemViewHolder();
        if (snapItemViewHolder != null) {
            AndroidIntents.startSendActivity(getActivity(), CinemaArchivePreferences.getLatestSendActionDestination(getContext()), this.mAdapter.get(snapItemViewHolder.getAdapterPosition()).uri, Constants.MIME_TYPE_IMAGES, (IddScreenName) getActivity().getIntent().getSerializableExtra(IddScreenName.EXTRA_SCREEN_NAME, IddScreenName.class), (IddContentType) getActivity().getIntent().getSerializableExtra(IddContentType.EXTRA_CONTENT_TYPE, IddContentType.class));
        }
    }

    private void startAddFavoriteAction() {
        RecyclerView.ViewHolder snapItemViewHolder = this.mItemSnapHelper.getSnapItemViewHolder();
        if (snapItemViewHolder != null) {
            this.mActionExecutor.submit(new FavoriteActionTask(getContext(), true, this.mStorageType, this.mAdapter.get(snapItemViewHolder.getAdapterPosition())));
            IddScreenName iddScreenName = (IddScreenName) getActivity().getIntent().getSerializableExtra(IddScreenName.EXTRA_SCREEN_NAME, IddScreenName.class);
            IddFavoriteActionEvent.create().from(iddScreenName).contents((IddContentType) getActivity().getIntent().getSerializableExtra(IddContentType.EXTRA_CONTENT_TYPE, IddContentType.class), 1).send();
        }
    }

    private void startRemoveFavoriteAction() {
        RecyclerView.ViewHolder snapItemViewHolder = this.mItemSnapHelper.getSnapItemViewHolder();
        if (snapItemViewHolder != null) {
            this.mActionExecutor.submit(new FavoriteActionTask(getContext(), false, this.mStorageType, this.mAdapter.get(snapItemViewHolder.getAdapterPosition())));
        }
    }

    private void startUseAsAction() {
        RecyclerView.ViewHolder snapItemViewHolder = this.mItemSnapHelper.getSnapItemViewHolder();
        if (snapItemViewHolder != null) {
            AndroidIntents.startAttachDataChooserActivity(getContext(), getContext().getResources().getText(C0877R.string.cinema_arch_menu_use_as_txt), this.mAdapter.get(snapItemViewHolder.getAdapterPosition()).uri, Constants.MIME_TYPE_IMAGES, (IddScreenName) getActivity().getIntent().getSerializableExtra(IddScreenName.EXTRA_SCREEN_NAME, IddScreenName.class), (IddContentType) getActivity().getIntent().getSerializableExtra(IddContentType.EXTRA_CONTENT_TYPE, IddContentType.class));
        }
    }

    private void startRotateAction(int i, IddRotateDirection iddRotateDirection) {
        if (this.mRotateActionTask != null) {
            return;
        }
        this.mRecyclerView.setLayoutFrozen(false);
        RecyclerView.ViewHolder snapItemViewHolder = this.mItemSnapHelper.getSnapItemViewHolder();
        if (snapItemViewHolder == null || getContext() == null) {
            return;
        }
        this.mRotate = i;
        RotateActionTask rotateActionTask = new RotateActionTask(getContext(), new RotateActionTask.Callback() { // from class: com.sonymobile.album.cinema.ui.screengrab.ScreenGrabPagerFragment.6
            @Override // com.sonymobile.album.cinema.ui.action.RotateActionTask.Callback
            public void onContentsAccessFailed(IntentSender intentSender) {
                try {
                    ScreenGrabPagerFragment.this.startIntentSenderForResult(intentSender, 1000, null, 0, 0, 0, null);
                } catch (IntentSender.SendIntentException e) {
                    CamLog.m79e("Failed to rotate the contents. message:" + e);
                }
            }
        }, Pair.create(this.mAdapter.get(snapItemViewHolder.getAdapterPosition()).uri, Integer.valueOf(i)));
        this.mRotateActionTask = rotateActionTask;
        rotateActionTask.registerProgressObserver(this.mRotateProgressObserver);
        this.mActionExecutor.execute(this.mRotateActionTask);
        IddActionRotateEvent.create().setDirection(iddRotateDirection).send();
    }

    private void setAdapter(ScreenGrabPagerAdapter screenGrabPagerAdapter) {
        ScreenGrabPagerAdapter screenGrabPagerAdapter2 = this.mAdapter;
        if (screenGrabPagerAdapter2 != null) {
            screenGrabPagerAdapter2.unregisterAdapterDataObserver(this.mAdapterDataObserver);
        }
        this.mAdapter = screenGrabPagerAdapter;
        if (screenGrabPagerAdapter != null) {
            screenGrabPagerAdapter.registerAdapterDataObserver(this.mAdapterDataObserver);
        }
        RecyclerView recyclerView = this.mRecyclerView;
        if (recyclerView != null) {
            recyclerView.setAdapter(this.mAdapter);
        }
        setEmptyViewVisibility();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void initRecyclerView(RecyclerView recyclerView) {
        Context context = recyclerView.getContext();
        recyclerView.setLayoutManager(new LinearLayoutManager(context, 0, false));
        recyclerView.addItemDecoration(new OffsetItemDecoration(context, 0));
        DefaultItemAnimator defaultItemAnimator = new DefaultItemAnimator();
        defaultItemAnimator.setSupportsChangeAnimations(false);
        recyclerView.setItemAnimator(defaultItemAnimator);
        RecyclerView.RecycledViewPool recycledViewPool = new RecyclerView.RecycledViewPool();
        recycledViewPool.setMaxRecycledViews(0, 0);
        recyclerView.setRecycledViewPool(recycledViewPool);
        recyclerView.setHasFixedSize(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setEmptyViewVisibility() {
        if (this.mEmptyView != null) {
            ScreenGrabPagerAdapter screenGrabPagerAdapter = this.mAdapter;
            if (screenGrabPagerAdapter != null && screenGrabPagerAdapter.getItemCount() > 0) {
                this.mEmptyView.setVisibility(4);
            } else {
                this.mEmptyView.setVisibility(0);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public IddContentType getContentType() {
        if (getActivity() != null) {
            return ((ScreenGrabPagerActivity) getActivity()).getContentType();
        }
        return null;
    }
}

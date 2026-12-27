package com.sonymobile.album.cinema.p003ui.common;

import android.R;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.app.AppCompatActivity;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import androidx.recyclerview.widget.DefaultItemAnimator;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.RecyclerView.Adapter;
import com.sonymobile.album.cinema.common.app.LazyLoaderManager;
import com.sonymobile.album.cinema.common.dialog.DialogManager;
import com.sonymobile.album.cinema.common.dialog.LoadingProgressFragment;
import com.sonymobile.album.cinema.common.dialog.OnDialogResultListener;
import com.sonymobile.album.cinema.common.view.Dimensions;
import com.sonymobile.album.cinema.common.widget.GridOffsetItemDecoration;
import com.sonymobile.album.cinema.common.widget.ItemClickHelper;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.common.util.project.MemoryCacheManager;
import com.sonymobile.cinemapro.common.util.project.ProjectDatabaseCopyResultNotifier;
import java.util.Objects;
import java.util.concurrent.ExecutorService;

/* JADX INFO: loaded from: classes.dex */
public class BaseGridFragment<A extends RecyclerView.Adapter> extends Fragment implements OnDialogResultListener, ItemClickHelper.OnItemClickListener {
    private static final String CACHE_TAG = "com.sonymobile.album.cinema.ui.common.BaseGridFragment:cache";
    private static final int GRID_COLUMNS = 2;
    private static final int LOADER_CAPACITY_FACTOR = 15;
    private static final int LOADER_PARALLEL = 5;
    private static final String LOADING_PROGRESS_TAG = "progress";
    public static final String REQUEST_MEMORY_ERROR = "REQUEST_MEMORY_ERROR";
    protected static final String THREAD_NAME = "ActionTask";
    protected ExecutorService mActionExecutor;
    private A mAdapter;
    private MemoryCacheManager mCacheManager;
    private DialogManager mDialogManager;
    protected View mEmptyView;
    private LazyLoaderManager mLazyLoader;
    private RecyclerView mRecyclerView;
    private final ItemClickHelper mItemClickHelper = new ItemClickHelper(this);
    private ProjectDatabaseCopyResultNotifier.DatabaseCopyResultListener mDatabaseCopyResultListener = new ProjectDatabaseCopyResultNotifier.DatabaseCopyResultListener() { // from class: com.sonymobile.album.cinema.ui.common.BaseGridFragment.1
        @Override // com.sonymobile.cinemapro.common.util.project.ProjectDatabaseCopyResultNotifier.DatabaseCopyResultListener
        public void onError() {
            FragmentActivity activity = BaseGridFragment.this.getActivity();
            if (activity == null) {
                return;
            }
            activity.runOnUiThread(new Runnable() { // from class: com.sonymobile.album.cinema.ui.common.BaseGridFragment.1.1
                @Override // java.lang.Runnable
                public void run() {
                    BaseGridFragment.this.getDialogManager().showDialog(CinemaDialogs.newMemoryErrorDialog(BaseGridFragment.this.getContext()), BaseGridFragment.REQUEST_MEMORY_ERROR);
                }
            });
        }
    };
    private final RecyclerView.AdapterDataObserver mAdapterDataObserver = new RecyclerView.AdapterDataObserver() { // from class: com.sonymobile.album.cinema.ui.common.BaseGridFragment.2
        @Override // androidx.recyclerview.widget.RecyclerView.AdapterDataObserver
        public void onChanged() {
            BaseGridFragment.this.setEmptyViewVisibility();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.AdapterDataObserver
        public void onItemRangeChanged(int i, int i2, Object obj) {
            BaseGridFragment.this.setEmptyViewVisibility();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.AdapterDataObserver
        public void onItemRangeInserted(int i, int i2) {
            BaseGridFragment.this.setEmptyViewVisibility();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.AdapterDataObserver
        public void onItemRangeRemoved(int i, int i2) {
            BaseGridFragment.this.setEmptyViewVisibility();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.AdapterDataObserver
        public void onItemRangeMoved(int i, int i2, int i3) {
            BaseGridFragment.this.setEmptyViewVisibility();
        }
    };

    public int getGridColumns(Context context) {
        return 2;
    }

    protected int getLayoutId() {
        return 0;
    }

    public void onDialogResult(String str, int i, Intent intent) {
    }

    public boolean onItemClick(RecyclerView recyclerView, RecyclerView.ViewHolder viewHolder, View view) {
        return false;
    }

    public boolean onItemLongClick(RecyclerView recyclerView, RecyclerView.ViewHolder viewHolder, View view) {
        return false;
    }

    @Override // com.sonymobile.album.cinema.common.widget.ItemClickHelper.OnItemClickListener
    public boolean onItemTouch(RecyclerView recyclerView, RecyclerView.ViewHolder viewHolder, View view, MotionEvent motionEvent) {
        return false;
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.mLazyLoader = LazyLoaderManager.Factory.newLoaderManager(getGridColumns(getContext()) * 15, 5);
        this.mCacheManager = MemoryCacheManager.getInstance(getActivity(), CACHE_TAG);
        ProjectDatabaseCopyResultNotifier.registerListener(this.mDatabaseCopyResultListener);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        if (this.mActionExecutor == null) {
            this.mActionExecutor = ThreadUtil.buildExecutor(getActivity().getApplicationContext(), THREAD_NAME);
        }
        return layoutInflater.inflate(getLayoutId(), viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        RecyclerView recyclerView = (RecyclerView) view.findViewById(R.id.list);
        this.mRecyclerView = recyclerView;
        recyclerView.setLayoutManager(new GridLayoutManager(getContext(), getGridColumns(getContext())));
        GridOffsetItemDecoration gridOffsetItemDecoration = new GridOffsetItemDecoration(getContext(), getGridColumns(getContext()));
        gridOffsetItemDecoration.setFirstColumnOffset(Dimensions.m72dp(2.0f));
        this.mRecyclerView.addItemDecoration(gridOffsetItemDecoration);
        DefaultItemAnimator defaultItemAnimator = new DefaultItemAnimator();
        defaultItemAnimator.setSupportsChangeAnimations(false);
        this.mRecyclerView.setItemAnimator(defaultItemAnimator);
        this.mEmptyView = view.findViewById(R.id.empty);
        this.mRecyclerView.setAdapter(this.mAdapter);
        this.mItemClickHelper.attachToRecyclerView(this.mRecyclerView);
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
        this.mLazyLoader.resume();
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        this.mLazyLoader.pause();
        super.onStop();
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        this.mRecyclerView.setAdapter(null);
        this.mItemClickHelper.detachFromRecyclerView();
        this.mRecyclerView = null;
        this.mEmptyView = null;
        ExecutorService executorService = this.mActionExecutor;
        if (executorService != null) {
            executorService.shutdown();
            this.mActionExecutor = null;
        }
        super.onDestroyView();
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroy() {
        this.mLazyLoader.shutdown();
        if (!((FragmentActivity) Objects.requireNonNull(getActivity())).isChangingConfigurations()) {
            this.mCacheManager.clear();
        }
        ProjectDatabaseCopyResultNotifier.unregisterListener(this.mDatabaseCopyResultListener);
        super.onDestroy();
    }

    public AppCompatActivity getAppCompatActivity() {
        return (AppCompatActivity) getActivity();
    }

    public DialogManager getDialogManager() {
        return this.mDialogManager;
    }

    public void setAdapter(A a) {
        A a2 = this.mAdapter;
        if (a2 != null) {
            a2.unregisterAdapterDataObserver(this.mAdapterDataObserver);
        }
        this.mAdapter = a;
        if (a != null) {
            a.registerAdapterDataObserver(this.mAdapterDataObserver);
        }
        RecyclerView recyclerView = this.mRecyclerView;
        if (recyclerView != null) {
            recyclerView.setAdapter(this.mAdapter);
        }
    }

    public A getAdapter() {
        return this.mAdapter;
    }

    public LazyLoaderManager getLazyLoader() {
        return this.mLazyLoader;
    }

    public MemoryCacheManager getCacheManager() {
        return this.mCacheManager;
    }

    protected void setEmptyViewVisibility() {
        A a = this.mAdapter;
        if (a != null && a.getItemCount() > 0) {
            setEmptyViewVisibility(8);
        } else {
            setEmptyViewVisibility(0);
        }
    }

    protected void setEmptyViewVisibility(int i) {
        View view = this.mEmptyView;
        if (view != null) {
            view.setVisibility(i);
        }
    }

    protected void showLoadingProgress(boolean z) {
        if (isResumed()) {
            hideLoadingProgress();
            FragmentManager childFragmentManager = getChildFragmentManager();
            LoadingProgressFragment loadingProgressFragmentNewInstance = LoadingProgressFragment.newInstance();
            loadingProgressFragmentNewInstance.setCancelable(z);
            loadingProgressFragmentNewInstance.showNow(childFragmentManager, "progress");
        }
    }

    protected void hideLoadingProgress() {
        LoadingProgressFragment loadingProgressFragment = (LoadingProgressFragment) getChildFragmentManager().findFragmentByTag("progress");
        if (loadingProgressFragment != null) {
            loadingProgressFragment.dismiss();
        }
    }
}

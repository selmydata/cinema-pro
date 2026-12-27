package com.sonymobile.album.cinema.p003ui.projectlist;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import androidx.fragment.app.FragmentActivity;
import androidx.loader.app.LoaderManager;
import androidx.loader.content.Loader;
import androidx.recyclerview.widget.RecyclerView;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.common.view.ClickTicker;
import com.sonymobile.album.cinema.idd.event.IddScreenEvent;
import com.sonymobile.album.cinema.idd.event.IddScreenEventDelegate;
import com.sonymobile.album.cinema.p003ui.common.BaseGridFragment;
import com.sonymobile.album.cinema.p003ui.project.ProjectActivity;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class ProjectListFragment extends BaseGridFragment<ProjectListItemAdapter> implements LoaderManager.LoaderCallbacks<Map<String, ProjectListItem>>, View.OnClickListener {
    private static final int LOADER = 101;
    private StorageType mStorageType = StorageType.INTERNAL;

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment
    public int getGridColumns(Context context) {
        return context.getResources().getInteger(C0877R.integer.cine_arch_column_num_project_list);
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setAdapter(new ProjectListItemAdapter(getLazyLoader(), getCacheManager(), this.mStorageType));
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment
    protected int getLayoutId() {
        return C0877R.layout.fragment_project_list;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        view.findViewById(C0877R.id.btn_launcher).setOnClickListener(this);
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        reloadListItems();
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        getAdapter().doPause();
        hideLoadingProgress();
    }

    @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
    public Loader<Map<String, ProjectListItem>> onCreateLoader(int i, Bundle bundle) {
        if (i == 101) {
            return new ProjectListItemLoader(getContext(), this.mStorageType);
        }
        throw new IllegalArgumentException();
    }

    @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
    public void onLoadFinished(Loader<Map<String, ProjectListItem>> loader, Map<String, ProjectListItem> map) {
        getAdapter().syncTo(map);
        hideLoadingProgress();
        IddScreenEventDelegate.get(getActivity()).onContentShown(Integer.valueOf(map.size()));
    }

    @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
    public void onLoaderReset(Loader<Map<String, ProjectListItem>> loader) {
        getAdapter().clear();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, com.sonymobile.album.cinema.common.widget.ItemClickHelper.OnItemClickListener
    public boolean onItemClick(RecyclerView recyclerView, RecyclerView.ViewHolder viewHolder, View view) {
        if (ClickTicker.tick() || getActivity() == null || viewHolder.getAdapterPosition() <= -1) {
            return false;
        }
        String str = ((ProjectListItem) getAdapter().get(viewHolder.getAdapterPosition())).projectDirectoryName;
        if (str == null) {
            return true;
        }
        Intent intent = new Intent(getActivity(), (Class<?>) ProjectActivity.class);
        intent.putExtra("com.sonymobile.album.cinema.intent.extra.PROJECT_NAME", str);
        startActivity(intent);
        return true;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        FragmentActivity activity = getActivity();
        int id = view.getId();
        if (activity == null || id != C0877R.id.btn_launcher) {
            return;
        }
        ((ProjectListActivity) activity).startCinemaProActivity();
        IddScreenEvent.create().m74to(IddScreenName.CAMERA).send();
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
        setEmptyViewVisibility(8);
        setAdapter(new ProjectListItemAdapter(getLazyLoader(), getCacheManager(), this.mStorageType));
        getLoaderManager().restartLoader(101, new Bundle(), this);
        showLoadingProgress(true);
    }

    public void setStorageType(StorageType storageType) {
        this.mStorageType = storageType;
    }
}

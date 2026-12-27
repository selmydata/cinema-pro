package com.sonymobile.album.cinema.p003ui.projectlist;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import androidx.loader.app.LoaderManager;
import androidx.loader.content.Loader;
import androidx.recyclerview.widget.RecyclerView;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.common.view.ClickTicker;
import com.sonymobile.album.cinema.idd.event.IddScreenEventDelegate;
import com.sonymobile.album.cinema.p003ui.common.BaseGridFragment;
import com.sonymobile.album.cinema.p003ui.common.CinemaDialogs;
import com.sonymobile.album.cinema.p003ui.common.ProjectNameInputDialog;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class ProjectPickerFragment extends BaseGridFragment<ProjectPickerItemAdapter> implements LoaderManager.LoaderCallbacks<Map<String, ProjectPickerItem>> {
    private static final String DEFAULT_PROJECT_NAME_TIME_FORMAT = "yyyy-MM-dd_HH-mm-ss";
    private static final int LOADER = 101;
    private static final String REQUEST_INPUT_PROJECT_NAME = "REQUEST_INPUT_PROJECT_NAME";
    private StorageType mStorageType = StorageType.INTERNAL;

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment
    public int getGridColumns(Context context) {
        return context.getResources().getInteger(C0877R.integer.cine_arch_column_num_project_list);
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setAdapter(new ProjectPickerItemAdapter(getLazyLoader(), getCacheManager(), this.mStorageType));
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment
    protected int getLayoutId() {
        return C0877R.layout.fragment_project_picker;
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
    public Loader<Map<String, ProjectPickerItem>> onCreateLoader(int i, Bundle bundle) {
        if (i == 101) {
            return new ProjectPickerItemLoader(getContext(), this.mStorageType);
        }
        throw new IllegalArgumentException();
    }

    @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
    public void onLoadFinished(Loader<Map<String, ProjectPickerItem>> loader, Map<String, ProjectPickerItem> map) {
        getAdapter().syncTo(map);
        getAdapter().notifyItemRangeChanged(0, Math.min(getGridColumns(getContext()), getAdapter().getItemCount()));
        hideLoadingProgress();
        IddScreenEventDelegate.get(getActivity()).onContentShown(Integer.valueOf(map.size() - 1));
    }

    @Override // androidx.loader.app.LoaderManager.LoaderCallbacks
    public void onLoaderReset(Loader<Map<String, ProjectPickerItem>> loader) {
        getAdapter().clear();
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, com.sonymobile.album.cinema.common.dialog.OnDialogResultListener
    public void onDialogResult(String str, int i, Intent intent) {
        str.hashCode();
        if (!str.equals(REQUEST_INPUT_PROJECT_NAME)) {
            super.onDialogResult(str, i, intent);
        } else {
            if (i != -1 || intent == null) {
                return;
            }
            finish(intent.getStringExtra(ProjectNameInputDialog.EXTRA_RESULT), this.mStorageType);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment, com.sonymobile.album.cinema.common.widget.ItemClickHelper.OnItemClickListener
    public boolean onItemClick(RecyclerView recyclerView, RecyclerView.ViewHolder viewHolder, View view) {
        if (ClickTicker.tick() || getActivity() == null) {
            return false;
        }
        ProjectPickerItem projectPickerItem = (ProjectPickerItem) getAdapter().get(viewHolder.getAdapterPosition());
        if (projectPickerItem.isNewProjectPickerItem) {
            showProjectCreateDialog();
            return true;
        }
        finish(projectPickerItem.projectDirectoryName, StorageUtil.getStorageTypeFromVolumeName(projectPickerItem.projectVolumeName));
        return true;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseGridFragment
    protected void setEmptyViewVisibility() {
        super.setEmptyViewVisibility();
        if (getContext() == null || this.mEmptyView == null) {
            return;
        }
        if (!StorageUtil.isStorageMounted(getContext(), this.mStorageType)) {
            this.mEmptyView.setVisibility(0);
        } else {
            this.mEmptyView.setVisibility(8);
        }
    }

    public void reloadListItems() {
        setEmptyViewVisibility(8);
        setAdapter(new ProjectPickerItemAdapter(getLazyLoader(), getCacheManager(), this.mStorageType));
        getLoaderManager().restartLoader(101, new Bundle(), this);
        showLoadingProgress(true);
    }

    public void setStorageType(StorageType storageType) {
        this.mStorageType = storageType;
    }

    private void showProjectCreateDialog() {
        getDialogManager().showDialogForResult(CinemaDialogs.newProjectCreateDialog(getContext(), getDefaultCreateProjectName(), this.mStorageType), REQUEST_INPUT_PROJECT_NAME);
    }

    private String getDefaultCreateProjectName() {
        return DateTimeFormatter.ofPattern(DEFAULT_PROJECT_NAME_TIME_FORMAT).format(LocalDateTime.now());
    }

    private void finish(String str, StorageType storageType) {
        Intent intent = new Intent();
        intent.putExtra("com.sonymobile.album.cinema.intent.extra.PROJECT_NAME", str);
        intent.putExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", storageType);
        getActivity().setResult(-1, intent);
        getActivity().finish();
    }
}

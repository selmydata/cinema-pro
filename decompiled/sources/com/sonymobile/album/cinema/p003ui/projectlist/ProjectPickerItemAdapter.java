package com.sonymobile.album.cinema.p003ui.projectlist;

import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.core.content.MimeTypeFilter;
import androidx.recyclerview.widget.RecyclerView;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.common.app.LazyLoader;
import com.sonymobile.album.cinema.common.app.LazyLoaderManager;
import com.sonymobile.album.cinema.common.widget.ItemClickHelper;
import com.sonymobile.album.cinema.common.widget.SortedMapAdapter;
import com.sonymobile.album.cinema.p003ui.common.ImageThumbnailLoader;
import com.sonymobile.album.cinema.p003ui.common.Thumbnail;
import com.sonymobile.album.cinema.p003ui.common.VideoThumbnailLoader;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.project.MemoryCacheManager;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;

/* JADX INFO: loaded from: classes.dex */
class ProjectPickerItemAdapter extends ProjectItemAdapter<String, ProjectPickerItem, ProjectPickerItemViewHolder> implements SortedMapAdapter.Callback<ProjectPickerItem> {
    private static final int THUMBNAIL_SIZE = 1024;
    private final MemoryCacheManager mCacheManager;
    private final StorageType mStorageType;
    private final LazyLoaderManager mThumbnailLoaderManager;

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public void onChange(int i, int i2) {
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public void onInsert(int i, int i2) {
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public void onMove(int i, int i2) {
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public void onRemove(int i, int i2) {
    }

    public ProjectPickerItemAdapter(LazyLoaderManager lazyLoaderManager, MemoryCacheManager memoryCacheManager, StorageType storageType) {
        super(ProjectPickerItem.class);
        setCallback(this);
        this.mThumbnailLoaderManager = lazyLoaderManager;
        this.mCacheManager = memoryCacheManager;
        this.mStorageType = storageType;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.sonymobile.album.cinema.p003ui.projectlist.ProjectItemAdapter
    public boolean checkProjectItem(ProjectPickerItem projectPickerItem) {
        if (projectPickerItem.isNewProjectPickerItem) {
            return true;
        }
        return FileUtils.exists(getContext(), this.mStorageType, ProjectPathUtils.getProjectInfoRelativePath(projectPickerItem.projectDirectoryName));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ProjectPickerItemViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return ProjectPickerItemViewHolder.inflate(LayoutInflater.from(getContext()), viewGroup);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ProjectPickerItemViewHolder projectPickerItemViewHolder, int i) {
        ProjectPickerItem projectPickerItem = (ProjectPickerItem) get(i);
        Thumbnail thumbnail = (Thumbnail) this.mCacheManager.get(getThumbnailCacheKey(projectPickerItem));
        projectPickerItemViewHolder.thumbnail.setImageDrawable(thumbnail);
        projectPickerItemViewHolder.thumbnailLoader = null;
        if (thumbnail == null) {
            projectPickerItemViewHolder.thumbnailLoader = getLoader(projectPickerItem);
            if (projectPickerItemViewHolder.thumbnailLoader != null) {
                this.mThumbnailLoaderManager.submit(getThumbnailCacheKey(projectPickerItem), projectPickerItemViewHolder.thumbnailLoader, getLoaderCallbacks(projectPickerItem));
            }
        } else {
            projectPickerItemViewHolder.thumbnail.setScaleType(thumbnail.corrupted ? ImageView.ScaleType.CENTER : ImageView.ScaleType.CENTER_CROP);
        }
        if (projectPickerItem.isNewProjectPickerItem) {
            projectPickerItemViewHolder.project_layout.setVisibility(8);
            projectPickerItemViewHolder.new_project_layout.setVisibility(0);
        } else {
            projectPickerItemViewHolder.new_project_layout.setVisibility(8);
            projectPickerItemViewHolder.project_layout.setVisibility(0);
            projectPickerItemViewHolder.project_name.setText(projectPickerItem.projectDirectoryName);
            projectPickerItemViewHolder.number_of_clips.setText(getContext().getResources().getQuantityString(C0877R.plurals.cine_arch_panel_number_clip_txt, projectPickerItem.numberOfClips, Integer.valueOf(projectPickerItem.numberOfClips)));
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewRecycled(ProjectPickerItemViewHolder projectPickerItemViewHolder) {
        super.onViewRecycled(projectPickerItemViewHolder);
        if (projectPickerItemViewHolder.thumbnailLoader != null) {
            projectPickerItemViewHolder.thumbnailLoader.cancelLoading(false);
            projectPickerItemViewHolder.thumbnailLoader = null;
        }
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public int compare(ProjectPickerItem projectPickerItem, ProjectPickerItem projectPickerItem2) {
        int iCompare = Long.compare(projectPickerItem2.latestDataTimestamp, projectPickerItem.latestDataTimestamp);
        return iCompare != 0 ? iCompare : projectPickerItem.projectDirectoryName.compareTo(projectPickerItem2.projectDirectoryName);
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public boolean areContentsTheSame(ProjectPickerItem projectPickerItem, ProjectPickerItem projectPickerItem2) {
        return projectPickerItem.latestDataId == projectPickerItem2.latestDataId && projectPickerItem.numberOfClips == projectPickerItem2.numberOfClips && projectPickerItem.isNewProjectPickerItem == projectPickerItem2.isNewProjectPickerItem;
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public boolean areItemsTheSame(ProjectPickerItem projectPickerItem, ProjectPickerItem projectPickerItem2) {
        return TextUtils.equals(projectPickerItem.projectRelativePath, projectPickerItem2.projectRelativePath);
    }

    private LazyLoader<Thumbnail> getLoader(ProjectPickerItem projectPickerItem) {
        if (MimeTypeFilter.matches(projectPickerItem.latestDataType, Constants.MIME_TYPE_VIDEOS)) {
            return new VideoThumbnailLoader(getContext(), projectPickerItem.latestDataId, 1024);
        }
        if (MimeTypeFilter.matches(projectPickerItem.latestDataType, Constants.MIME_TYPE_IMAGES)) {
            return new ImageThumbnailLoader(getContext(), projectPickerItem.latestDataId, 1024);
        }
        return null;
    }

    private LazyLoaderManager.LazyLoaderCallbacks<Thumbnail> getLoaderCallbacks(final ProjectPickerItem projectPickerItem) {
        return new LazyLoaderManager.LazyLoaderCallbacks<Thumbnail>() { // from class: com.sonymobile.album.cinema.ui.projectlist.ProjectPickerItemAdapter.1
            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCanceled() {
            }

            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCompleted(LazyLoader lazyLoader, Thumbnail thumbnail) {
                ProjectPickerItemAdapter.this.mCacheManager.put(ProjectPickerItemAdapter.this.getThumbnailCacheKey(projectPickerItem), thumbnail);
                ProjectPickerItemAdapter projectPickerItemAdapter = ProjectPickerItemAdapter.this;
                projectPickerItemAdapter.notifyItemChanged(projectPickerItemAdapter.indexOfValue(projectPickerItem));
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String getThumbnailCacheKey(ProjectPickerItem projectPickerItem) {
        return String.valueOf(projectPickerItem.latestDataId);
    }

    protected static class ProjectPickerItemViewHolder extends RecyclerView.ViewHolder implements ItemClickHelper.Clickable {
        public final View new_project_layout;
        public final TextView number_of_clips;
        public final View project_layout;
        public final TextView project_name;
        public final ImageView thumbnail;
        private LazyLoader<Thumbnail> thumbnailLoader;

        public static ProjectPickerItemViewHolder inflate(LayoutInflater layoutInflater, ViewGroup viewGroup) {
            return new ProjectPickerItemViewHolder(layoutInflater.inflate(C0877R.layout.list_item_project_picker, viewGroup, false));
        }

        private ProjectPickerItemViewHolder(View view) {
            super(view);
            this.thumbnail = (ImageView) view.findViewById(C0877R.id.img_thumbnail);
            this.project_name = (TextView) view.findViewById(C0877R.id.txt_project_name);
            this.number_of_clips = (TextView) view.findViewById(C0877R.id.txt_number_of_clips);
            this.project_layout = view.findViewById(C0877R.id.project_layout);
            this.new_project_layout = view.findViewById(C0877R.id.new_project_layout);
        }

        @Override // com.sonymobile.album.cinema.common.widget.ItemClickHelper.Clickable
        public void onBindListener(View.OnTouchListener onTouchListener, View.OnClickListener onClickListener, View.OnLongClickListener onLongClickListener) {
            this.itemView.setOnClickListener(onClickListener);
        }

        @Override // com.sonymobile.album.cinema.common.widget.ItemClickHelper.Clickable
        public void onUnbindListener() {
            this.itemView.setOnClickListener(null);
        }
    }
}

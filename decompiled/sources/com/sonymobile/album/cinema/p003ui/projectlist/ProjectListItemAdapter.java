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
class ProjectListItemAdapter extends ProjectItemAdapter<String, ProjectListItem, ProjectListItemViewHolder> implements SortedMapAdapter.Callback<ProjectListItem> {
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

    public ProjectListItemAdapter(LazyLoaderManager lazyLoaderManager, MemoryCacheManager memoryCacheManager, StorageType storageType) {
        super(ProjectListItem.class);
        setCallback(this);
        this.mThumbnailLoaderManager = lazyLoaderManager;
        this.mCacheManager = memoryCacheManager;
        this.mStorageType = storageType;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.sonymobile.album.cinema.p003ui.projectlist.ProjectItemAdapter
    public boolean checkProjectItem(ProjectListItem projectListItem) {
        return (projectListItem.numberOfClips == 0 && projectListItem.numberOfScreenGrabs == 0 && !FileUtils.exists(getContext(), this.mStorageType, ProjectPathUtils.getProjectInfoRelativePath(projectListItem.projectDirectoryName))) ? false : true;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ProjectListItemViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return ProjectListItemViewHolder.inflate(LayoutInflater.from(getContext()), viewGroup);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(ProjectListItemViewHolder projectListItemViewHolder, int i) {
        ProjectListItem projectListItem = (ProjectListItem) get(i);
        String thumbnailCacheKey = getThumbnailCacheKey(projectListItem);
        Thumbnail thumbnail = (Thumbnail) this.mCacheManager.get(thumbnailCacheKey);
        projectListItemViewHolder.thumbnail.setImageDrawable(thumbnail);
        if (thumbnail == null) {
            if (projectListItemViewHolder.thumbnailLoader == null) {
                projectListItemViewHolder.thumbnailLoader = getLoader(projectListItem);
            } else if (!projectListItemViewHolder.thumbnailLoader.getTag().equals(thumbnailCacheKey)) {
                projectListItemViewHolder.thumbnailLoader.cancelLoading(true);
                projectListItemViewHolder.thumbnailLoader = getLoader(projectListItem);
            } else {
                projectListItemViewHolder.thumbnailLoader = null;
            }
            if (projectListItemViewHolder.thumbnailLoader != null) {
                this.mThumbnailLoaderManager.submit(thumbnailCacheKey, projectListItemViewHolder.thumbnailLoader, getLoaderCallbacks(projectListItem, i));
            }
        } else {
            projectListItemViewHolder.thumbnailLoader = null;
            projectListItemViewHolder.thumbnail.setScaleType(thumbnail.corrupted ? ImageView.ScaleType.CENTER : ImageView.ScaleType.CENTER_CROP);
        }
        projectListItemViewHolder.project_name.setText(projectListItem.projectDirectoryName);
        projectListItemViewHolder.number_of_clips.setText(getContext().getResources().getQuantityString(C0877R.plurals.cine_arch_panel_number_clip_txt, projectListItem.numberOfClips, Integer.valueOf(projectListItem.numberOfClips)));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewRecycled(ProjectListItemViewHolder projectListItemViewHolder) {
        super.onViewRecycled(projectListItemViewHolder);
        if (projectListItemViewHolder.thumbnailLoader != null) {
            projectListItemViewHolder.thumbnailLoader.cancelLoading(false);
            projectListItemViewHolder.thumbnailLoader = null;
        }
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public int compare(ProjectListItem projectListItem, ProjectListItem projectListItem2) {
        int iCompare = Long.compare(projectListItem2.latestDataTimestamp, projectListItem.latestDataTimestamp);
        return iCompare != 0 ? iCompare : projectListItem.projectDirectoryName.compareTo(projectListItem2.projectDirectoryName);
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public boolean areContentsTheSame(ProjectListItem projectListItem, ProjectListItem projectListItem2) {
        return projectListItem.numberOfClips == projectListItem2.numberOfClips && projectListItem.latestDataId == projectListItem2.latestDataId && projectListItem.latestDataOrientation == projectListItem2.latestDataOrientation;
    }

    @Override // com.sonymobile.album.cinema.common.widget.SortedMapAdapter.Callback
    public boolean areItemsTheSame(ProjectListItem projectListItem, ProjectListItem projectListItem2) {
        return TextUtils.equals(projectListItem.projectRelativePath, projectListItem2.projectRelativePath);
    }

    private LazyLoader<Thumbnail> getLoader(ProjectListItem projectListItem) {
        if (MimeTypeFilter.matches(projectListItem.latestDataType, Constants.MIME_TYPE_VIDEOS)) {
            return new VideoThumbnailLoader(getContext(), projectListItem.latestDataId, 1024);
        }
        if (MimeTypeFilter.matches(projectListItem.latestDataType, Constants.MIME_TYPE_IMAGES)) {
            return new ImageThumbnailLoader(getContext(), projectListItem.latestDataId, 1024);
        }
        return null;
    }

    private LazyLoaderManager.LazyLoaderCallbacks<Thumbnail> getLoaderCallbacks(final ProjectListItem projectListItem, final int i) {
        return new LazyLoaderManager.LazyLoaderCallbacks<Thumbnail>() { // from class: com.sonymobile.album.cinema.ui.projectlist.ProjectListItemAdapter.1
            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCanceled() {
            }

            @Override // com.sonymobile.album.cinema.common.app.LazyLoaderManager.LazyLoaderCallbacks
            public void onLoadCompleted(LazyLoader lazyLoader, Thumbnail thumbnail) {
                ProjectListItemAdapter.this.mCacheManager.put(ProjectListItemAdapter.this.getThumbnailCacheKey(projectListItem), thumbnail);
                ProjectListItemAdapter.this.notifyItemChanged(i);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String getThumbnailCacheKey(ProjectListItem projectListItem) {
        return projectListItem.latestDataId + Constants.CINEMA_FILENAME_SEPARATOR + projectListItem.latestDataOrientation;
    }

    protected static class ProjectListItemViewHolder extends RecyclerView.ViewHolder implements ItemClickHelper.Clickable {
        public final TextView number_of_clips;
        public final TextView project_name;
        public final ImageView thumbnail;
        private LazyLoader<Thumbnail> thumbnailLoader;

        public static ProjectListItemViewHolder inflate(LayoutInflater layoutInflater, ViewGroup viewGroup) {
            return new ProjectListItemViewHolder(layoutInflater.inflate(C0877R.layout.list_item_project_list, viewGroup, false));
        }

        private ProjectListItemViewHolder(View view) {
            super(view);
            this.thumbnail = (ImageView) view.findViewById(C0877R.id.img_thumbnail);
            this.project_name = (TextView) view.findViewById(C0877R.id.txt_project_name);
            this.number_of_clips = (TextView) view.findViewById(C0877R.id.txt_number_of_clips);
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

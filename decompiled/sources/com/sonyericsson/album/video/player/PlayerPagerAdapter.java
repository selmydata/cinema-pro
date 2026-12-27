package com.sonyericsson.album.video.player;

import android.content.Context;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.viewpager.widget.ViewPager;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.widget.CustomizedPagerAdapter;

/* JADX INFO: loaded from: classes.dex */
class PlayerPagerAdapter extends CustomizedPagerAdapter {
    private final int mFrameStrokeWidth;
    private final LayoutInflater mInflater;
    private final boolean mIsScreenCaptureAllowed;
    private final VideoSurfaceView.VideoSurfaceListener mListener;
    private boolean mShowFrame;
    private final ViewPager mViewPager;
    private int mNumOfPages = 1;
    private SparseArray<ViewGroup> mViews = new SparseArray<>();

    PlayerPagerAdapter(Context context, ViewPager viewPager, VideoSurfaceView.VideoSurfaceListener videoSurfaceListener, boolean z) {
        if (context == null || viewPager == null || videoSurfaceListener == null) {
            throw new IllegalArgumentException("Parameters not allowed to be null.");
        }
        this.mInflater = (LayoutInflater) context.getSystemService("layout_inflater");
        this.mViewPager = viewPager;
        this.mListener = videoSurfaceListener;
        this.mIsScreenCaptureAllowed = z;
        this.mFrameStrokeWidth = context.getResources().getDimensionPixelSize(C0686R.dimen.player_frame_stroke_width);
        setupFirstView();
    }

    void setCurrentTrackNumber(int i) {
        this.mViewPager.setCurrentItem(i);
    }

    void setNumOfPages(int i) {
        if (i != this.mNumOfPages) {
            this.mNumOfPages = i;
            notifyDataSetChanged();
        }
    }

    void moveCurrentPositionTo(int i) {
        int currentItem = this.mViewPager.getCurrentItem();
        if (i != currentItem) {
            ViewGroup viewGroup = this.mViews.get(currentItem);
            this.mViews.clear();
            this.mViews.append(i, viewGroup);
            if (viewGroup != null && viewGroup.getVisibility() != 0) {
                viewGroup.setVisibility(0);
            }
            notifyDataSetChanged();
            this.mViewPager.setCurrentItem(i);
        }
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public int getItemPosition(Object obj) {
        int iIndexOfValue = this.mViews.indexOfValue((ViewGroup) obj);
        if (iIndexOfValue >= 0) {
            return this.mViews.keyAt(iIndexOfValue);
        }
        return -2;
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public Object instantiateItem(ViewGroup viewGroup, int i) {
        ViewGroup viewGroupCreateAndAddView = this.mViews.get(i);
        if (viewGroupCreateAndAddView == null) {
            viewGroupCreateAndAddView = createAndAddView(i);
        }
        viewGroup.addView(viewGroupCreateAndAddView, -1, -1);
        return viewGroupCreateAndAddView;
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public void destroyItem(ViewGroup viewGroup, int i, Object obj) {
        ViewGroup viewGroup2 = (ViewGroup) obj;
        if (viewGroup2 != null) {
            ((ImageView) viewGroup2.findViewById(C0686R.id.dummy_view)).setVisibility(0);
        }
        viewGroup.removeView(viewGroup2);
        int iIndexOfValue = this.mViews.indexOfValue(viewGroup2);
        if (iIndexOfValue >= 0) {
            this.mViews.removeAt(iIndexOfValue);
        }
    }

    @Override // com.sonyericsson.album.video.widget.CustomizedPagerAdapter
    public View getView(int i) {
        return this.mViews.get(i);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public int getCount() {
        return this.mNumOfPages;
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public boolean isViewFromObject(View view, Object obj) {
        return view.equals(obj);
    }

    VideoSurfaceView getVideoSurfaceView(int i) {
        ViewGroup viewGroupCreateAndAddView = this.mViews.get(i);
        if (viewGroupCreateAndAddView == null) {
            viewGroupCreateAndAddView = createAndAddView(i);
        }
        return (VideoSurfaceView) viewGroupCreateAndAddView.findViewById(C0686R.id.video_surface_view);
    }

    void showVideoSurfaceView(int i) {
        ViewGroup viewGroup = this.mViews.get(i);
        if (viewGroup != null) {
            viewGroup.findViewById(C0686R.id.dummy_view).setVisibility(8);
            viewGroup.findViewById(C0686R.id.video_surface_view).setVisibility(0);
        }
    }

    void hideVideoSurfaceView(int i) {
        ViewGroup viewGroup = this.mViews.get(i);
        if (viewGroup != null) {
            viewGroup.findViewById(C0686R.id.dummy_view).setVisibility(0);
            viewGroup.findViewById(C0686R.id.video_surface_view).setVisibility(8);
        }
    }

    boolean isCurrentSurfaceView(VideoSurfaceView videoSurfaceView) {
        return getVideoSurfaceView(this.mViewPager.getCurrentItem()).equals(videoSurfaceView);
    }

    void showPlayerFrame() {
        if (this.mShowFrame) {
            return;
        }
        this.mShowFrame = true;
        int size = this.mViews.size();
        for (int i = 0; i < size; i++) {
            ViewGroup viewGroupValueAt = this.mViews.valueAt(i);
            if (viewGroupValueAt != null) {
                showFrame(viewGroupValueAt);
            }
        }
    }

    void hidePlayerFrame() {
        if (this.mShowFrame) {
            this.mShowFrame = false;
            int size = this.mViews.size();
            for (int i = 0; i < size; i++) {
                ViewGroup viewGroupValueAt = this.mViews.valueAt(i);
                if (viewGroupValueAt != null) {
                    hideFrame(viewGroupValueAt);
                }
            }
        }
    }

    private void showFrame(View view) {
        int i = this.mFrameStrokeWidth;
        view.setPadding(i, i, i, i);
        view.setBackgroundResource(C0686R.drawable.player_frame_selector);
        view.setFocusable(true);
    }

    private void hideFrame(View view) {
        view.setPadding(0, 0, 0, 0);
        view.setBackground(null);
        view.setFocusable(false);
    }

    void destroy() {
        for (int i = 0; i < this.mViews.size(); i++) {
            ViewGroup viewGroup = this.mViews.get(this.mViews.keyAt(i));
            if (viewGroup != null) {
                ((VideoSurfaceView) viewGroup.findViewById(C0686R.id.video_surface_view)).setSurfaceListener(null);
            }
        }
        this.mViews.clear();
    }

    void enableItemView(int i, boolean z) {
        ViewGroup viewGroup = this.mViews.get(i);
        int i2 = z ? 0 : 8;
        if (viewGroup == null || viewGroup.getVisibility() == i2) {
            return;
        }
        viewGroup.setVisibility(i2);
    }

    private ViewGroup createAndAddView(int i) {
        ViewGroup viewGroup = (ViewGroup) this.mInflater.inflate(C0686R.layout.player_page, (ViewGroup) null);
        ((ImageView) viewGroup.findViewById(C0686R.id.dummy_view)).setVisibility(0);
        VideoSurfaceView videoSurfaceView = (VideoSurfaceView) viewGroup.findViewById(C0686R.id.video_surface_view);
        videoSurfaceView.setSurfaceListener(this.mListener);
        if (!this.mIsScreenCaptureAllowed) {
            videoSurfaceView.setSecure(true);
        }
        if (this.mShowFrame) {
            showFrame(viewGroup);
        }
        if (this.mViewPager.getCurrentItem() != i) {
            viewGroup.setVisibility(8);
        }
        this.mViews.append(i, viewGroup);
        return viewGroup;
    }

    private void setupFirstView() {
        createAndAddView(0);
        showVideoSurfaceView(0);
    }
}

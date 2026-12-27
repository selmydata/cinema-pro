package com.sonymobile.cinemapro.view.tutorial;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.media.MediaPlayer;
import android.text.method.ScrollingMovementMethod;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.Surface;
import android.view.TextureView;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.viewpager.widget.PagerAdapter;
import androidx.viewpager.widget.ViewPager;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.common.util.CamLog;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class PagingTutorialContentView extends TutorialContentView {
    private static final float REVERSE_DEGREE = 180.0f;
    private static final String TAG = "PagingTutorialContentView";
    private static final boolean TRACE = false;
    private ImageView mIcon;
    private MediaPlayer mMediaPlayer;
    private PagingTutorialNavigator mNavigator;
    MediaPlayer.OnErrorListener mOnErrorListener;
    private final ViewPager.OnPageChangeListener mOnPageChangeListener;
    private ViewPager mPager;
    private SurfaceTexture mSurfaceTexture;
    private TutorialVideoView mVideo;

    public enum MediaContentsResourceType {
        IMAGE,
        VIDEO
    }

    private static void trace(String str) {
        CamLog.m77d(str);
    }

    private static class MediaContentsResource {
        private final boolean mIsLooping;
        private final int mResourceId;
        private final MediaContentsResourceType mType;

        MediaContentsResource(int i, MediaContentsResourceType mediaContentsResourceType, boolean z) {
            this.mResourceId = i;
            this.mType = mediaContentsResourceType;
            this.mIsLooping = z;
        }

        public int getId() {
            return this.mResourceId;
        }

        public MediaContentsResourceType getType() {
            return this.mType;
        }

        public boolean isLooping() {
            return this.mIsLooping;
        }
    }

    public PagingTutorialContentView(Context context) {
        super(context);
        this.mOnPageChangeListener = new ViewPager.OnPageChangeListener() { // from class: com.sonymobile.cinemapro.view.tutorial.PagingTutorialContentView.1
            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i, float f, int i2) {
                PagingTutorialContent content = PagingTutorialContentView.this.getContent();
                if (content.mMediaContentsResourceId != null) {
                    MediaContentsResource mediaContentsResource = content.mMediaContentsResourceId.get(i);
                    if (PagingTutorialContentView.this.mIcon == null) {
                        Iterator<MediaContentsResource> it = content.mMediaContentsResourceId.iterator();
                        while (it.hasNext()) {
                            if (it.next().getType() == MediaContentsResourceType.IMAGE) {
                                PagingTutorialContentView pagingTutorialContentView = PagingTutorialContentView.this;
                                pagingTutorialContentView.mIcon = (ImageView) pagingTutorialContentView.findViewById(C1007R.id.tutorial_page_icon);
                                break;
                            }
                        }
                        if (mediaContentsResource.getType() == MediaContentsResourceType.IMAGE) {
                            PagingTutorialContentView.this.mIcon.setVisibility(0);
                            PagingTutorialContentView.this.mIcon.setImageResource(mediaContentsResource.getId());
                        }
                    }
                    if (PagingTutorialContentView.this.mVideo == null) {
                        Iterator<MediaContentsResource> it2 = content.mMediaContentsResourceId.iterator();
                        while (it2.hasNext()) {
                            if (it2.next().getType() == MediaContentsResourceType.VIDEO) {
                                PagingTutorialContentView pagingTutorialContentView2 = PagingTutorialContentView.this;
                                pagingTutorialContentView2.mVideo = (TutorialVideoView) pagingTutorialContentView2.findViewById(C1007R.id.tutorial_page_video);
                                break;
                            }
                        }
                        if (mediaContentsResource.getType() == MediaContentsResourceType.VIDEO) {
                            PagingTutorialContentView.this.mVideo.setSurfaceTextureListener(PagingTutorialContentView.this.createSurfaceTextureListener(i));
                            PagingTutorialContentView.this.mVideo.setVisibility(0);
                        }
                    }
                }
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageSelected(int i) {
                PagingTutorialContent content = PagingTutorialContentView.this.getContent();
                content.mPageIndex = i;
                if (content.mMediaContentsResourceId != null) {
                    MediaContentsResource mediaContentsResource = content.mMediaContentsResourceId.get(i);
                    if (PagingTutorialContentView.this.mIcon != null && mediaContentsResource.getType() == MediaContentsResourceType.IMAGE) {
                        PagingTutorialContentView.this.mIcon.setImageResource(mediaContentsResource.getId());
                        if (PagingTutorialContentView.this.mVideo != null) {
                            PagingTutorialContentView.this.mVideo.setVisibility(8);
                            PagingTutorialContentView.this.clearMediaPlayer();
                        }
                        PagingTutorialContentView.this.mIcon.setVisibility(0);
                        return;
                    }
                    if (PagingTutorialContentView.this.mVideo == null || mediaContentsResource.getType() != MediaContentsResourceType.VIDEO) {
                        return;
                    }
                    if (PagingTutorialContentView.this.mSurfaceTexture != null) {
                        PagingTutorialContentView.this.createMediaPlayer(i);
                    } else {
                        PagingTutorialContentView.this.mVideo.setSurfaceTextureListener(PagingTutorialContentView.this.createSurfaceTextureListener(i));
                    }
                    if (PagingTutorialContentView.this.mIcon != null) {
                        PagingTutorialContentView.this.mIcon.setVisibility(8);
                    }
                    PagingTutorialContentView.this.mVideo.setVisibility(0);
                }
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i) {
                if (i == 0) {
                    PagingTutorialContentView.this.resume();
                } else {
                    if (i != 1) {
                        return;
                    }
                    PagingTutorialContentView.this.suspend();
                }
            }
        };
        this.mOnErrorListener = new MediaPlayer.OnErrorListener() { // from class: com.sonymobile.cinemapro.view.tutorial.PagingTutorialContentView.4
            @Override // android.media.MediaPlayer.OnErrorListener
            public boolean onError(MediaPlayer mediaPlayer, int i, int i2) {
                CamLog.m79e("onError() : MediaPlayer = " + mediaPlayer.hashCode() + " what = " + i + " extra = " + i2);
                return false;
            }
        };
    }

    public PagingTutorialContentView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mOnPageChangeListener = new ViewPager.OnPageChangeListener() { // from class: com.sonymobile.cinemapro.view.tutorial.PagingTutorialContentView.1
            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i2, float f, int i3) {
                PagingTutorialContent content = PagingTutorialContentView.this.getContent();
                if (content.mMediaContentsResourceId != null) {
                    MediaContentsResource mediaContentsResource = content.mMediaContentsResourceId.get(i2);
                    if (PagingTutorialContentView.this.mIcon == null) {
                        Iterator<MediaContentsResource> it = content.mMediaContentsResourceId.iterator();
                        while (it.hasNext()) {
                            if (it.next().getType() == MediaContentsResourceType.IMAGE) {
                                PagingTutorialContentView pagingTutorialContentView = PagingTutorialContentView.this;
                                pagingTutorialContentView.mIcon = (ImageView) pagingTutorialContentView.findViewById(C1007R.id.tutorial_page_icon);
                                break;
                            }
                        }
                        if (mediaContentsResource.getType() == MediaContentsResourceType.IMAGE) {
                            PagingTutorialContentView.this.mIcon.setVisibility(0);
                            PagingTutorialContentView.this.mIcon.setImageResource(mediaContentsResource.getId());
                        }
                    }
                    if (PagingTutorialContentView.this.mVideo == null) {
                        Iterator<MediaContentsResource> it2 = content.mMediaContentsResourceId.iterator();
                        while (it2.hasNext()) {
                            if (it2.next().getType() == MediaContentsResourceType.VIDEO) {
                                PagingTutorialContentView pagingTutorialContentView2 = PagingTutorialContentView.this;
                                pagingTutorialContentView2.mVideo = (TutorialVideoView) pagingTutorialContentView2.findViewById(C1007R.id.tutorial_page_video);
                                break;
                            }
                        }
                        if (mediaContentsResource.getType() == MediaContentsResourceType.VIDEO) {
                            PagingTutorialContentView.this.mVideo.setSurfaceTextureListener(PagingTutorialContentView.this.createSurfaceTextureListener(i2));
                            PagingTutorialContentView.this.mVideo.setVisibility(0);
                        }
                    }
                }
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageSelected(int i2) {
                PagingTutorialContent content = PagingTutorialContentView.this.getContent();
                content.mPageIndex = i2;
                if (content.mMediaContentsResourceId != null) {
                    MediaContentsResource mediaContentsResource = content.mMediaContentsResourceId.get(i2);
                    if (PagingTutorialContentView.this.mIcon != null && mediaContentsResource.getType() == MediaContentsResourceType.IMAGE) {
                        PagingTutorialContentView.this.mIcon.setImageResource(mediaContentsResource.getId());
                        if (PagingTutorialContentView.this.mVideo != null) {
                            PagingTutorialContentView.this.mVideo.setVisibility(8);
                            PagingTutorialContentView.this.clearMediaPlayer();
                        }
                        PagingTutorialContentView.this.mIcon.setVisibility(0);
                        return;
                    }
                    if (PagingTutorialContentView.this.mVideo == null || mediaContentsResource.getType() != MediaContentsResourceType.VIDEO) {
                        return;
                    }
                    if (PagingTutorialContentView.this.mSurfaceTexture != null) {
                        PagingTutorialContentView.this.createMediaPlayer(i2);
                    } else {
                        PagingTutorialContentView.this.mVideo.setSurfaceTextureListener(PagingTutorialContentView.this.createSurfaceTextureListener(i2));
                    }
                    if (PagingTutorialContentView.this.mIcon != null) {
                        PagingTutorialContentView.this.mIcon.setVisibility(8);
                    }
                    PagingTutorialContentView.this.mVideo.setVisibility(0);
                }
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i2) {
                if (i2 == 0) {
                    PagingTutorialContentView.this.resume();
                } else {
                    if (i2 != 1) {
                        return;
                    }
                    PagingTutorialContentView.this.suspend();
                }
            }
        };
        this.mOnErrorListener = new MediaPlayer.OnErrorListener() { // from class: com.sonymobile.cinemapro.view.tutorial.PagingTutorialContentView.4
            @Override // android.media.MediaPlayer.OnErrorListener
            public boolean onError(MediaPlayer mediaPlayer, int i2, int i3) {
                CamLog.m79e("onError() : MediaPlayer = " + mediaPlayer.hashCode() + " what = " + i2 + " extra = " + i3);
                return false;
            }
        };
    }

    public PagingTutorialContentView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mOnPageChangeListener = new ViewPager.OnPageChangeListener() { // from class: com.sonymobile.cinemapro.view.tutorial.PagingTutorialContentView.1
            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i2, float f, int i3) {
                PagingTutorialContent content = PagingTutorialContentView.this.getContent();
                if (content.mMediaContentsResourceId != null) {
                    MediaContentsResource mediaContentsResource = content.mMediaContentsResourceId.get(i2);
                    if (PagingTutorialContentView.this.mIcon == null) {
                        Iterator<MediaContentsResource> it = content.mMediaContentsResourceId.iterator();
                        while (it.hasNext()) {
                            if (it.next().getType() == MediaContentsResourceType.IMAGE) {
                                PagingTutorialContentView pagingTutorialContentView = PagingTutorialContentView.this;
                                pagingTutorialContentView.mIcon = (ImageView) pagingTutorialContentView.findViewById(C1007R.id.tutorial_page_icon);
                                break;
                            }
                        }
                        if (mediaContentsResource.getType() == MediaContentsResourceType.IMAGE) {
                            PagingTutorialContentView.this.mIcon.setVisibility(0);
                            PagingTutorialContentView.this.mIcon.setImageResource(mediaContentsResource.getId());
                        }
                    }
                    if (PagingTutorialContentView.this.mVideo == null) {
                        Iterator<MediaContentsResource> it2 = content.mMediaContentsResourceId.iterator();
                        while (it2.hasNext()) {
                            if (it2.next().getType() == MediaContentsResourceType.VIDEO) {
                                PagingTutorialContentView pagingTutorialContentView2 = PagingTutorialContentView.this;
                                pagingTutorialContentView2.mVideo = (TutorialVideoView) pagingTutorialContentView2.findViewById(C1007R.id.tutorial_page_video);
                                break;
                            }
                        }
                        if (mediaContentsResource.getType() == MediaContentsResourceType.VIDEO) {
                            PagingTutorialContentView.this.mVideo.setSurfaceTextureListener(PagingTutorialContentView.this.createSurfaceTextureListener(i2));
                            PagingTutorialContentView.this.mVideo.setVisibility(0);
                        }
                    }
                }
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageSelected(int i2) {
                PagingTutorialContent content = PagingTutorialContentView.this.getContent();
                content.mPageIndex = i2;
                if (content.mMediaContentsResourceId != null) {
                    MediaContentsResource mediaContentsResource = content.mMediaContentsResourceId.get(i2);
                    if (PagingTutorialContentView.this.mIcon != null && mediaContentsResource.getType() == MediaContentsResourceType.IMAGE) {
                        PagingTutorialContentView.this.mIcon.setImageResource(mediaContentsResource.getId());
                        if (PagingTutorialContentView.this.mVideo != null) {
                            PagingTutorialContentView.this.mVideo.setVisibility(8);
                            PagingTutorialContentView.this.clearMediaPlayer();
                        }
                        PagingTutorialContentView.this.mIcon.setVisibility(0);
                        return;
                    }
                    if (PagingTutorialContentView.this.mVideo == null || mediaContentsResource.getType() != MediaContentsResourceType.VIDEO) {
                        return;
                    }
                    if (PagingTutorialContentView.this.mSurfaceTexture != null) {
                        PagingTutorialContentView.this.createMediaPlayer(i2);
                    } else {
                        PagingTutorialContentView.this.mVideo.setSurfaceTextureListener(PagingTutorialContentView.this.createSurfaceTextureListener(i2));
                    }
                    if (PagingTutorialContentView.this.mIcon != null) {
                        PagingTutorialContentView.this.mIcon.setVisibility(8);
                    }
                    PagingTutorialContentView.this.mVideo.setVisibility(0);
                }
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i2) {
                if (i2 == 0) {
                    PagingTutorialContentView.this.resume();
                } else {
                    if (i2 != 1) {
                        return;
                    }
                    PagingTutorialContentView.this.suspend();
                }
            }
        };
        this.mOnErrorListener = new MediaPlayer.OnErrorListener() { // from class: com.sonymobile.cinemapro.view.tutorial.PagingTutorialContentView.4
            @Override // android.media.MediaPlayer.OnErrorListener
            public boolean onError(MediaPlayer mediaPlayer, int i2, int i3) {
                CamLog.m79e("onError() : MediaPlayer = " + mediaPlayer.hashCode() + " what = " + i2 + " extra = " + i3);
                return false;
            }
        };
    }

    @Override // com.sonymobile.cinemapro.view.tutorial.TutorialContentView
    protected void onUpdateViewContent() {
        PagingTutorialContent content = getContent();
        if (content == null) {
            return;
        }
        ViewPager viewPager = (ViewPager) findViewById(C1007R.id.tutorial_view_pager);
        this.mPager = viewPager;
        viewPager.setAdapter(new PageContentsAdapter(content));
        ViewGroup viewGroup = (ViewGroup) findViewById(C1007R.id.tutorial_paging_navigator_container);
        PagingTutorialNormalNavigator pagingTutorialNormalNavigator = (PagingTutorialNormalNavigator) View.inflate(getContext(), C1007R.layout.paging_tutorial_navigator, null);
        this.mNavigator = pagingTutorialNormalNavigator;
        viewGroup.addView(pagingTutorialNormalNavigator);
        this.mNavigator.setViewController(new PagingTutorialController());
        this.mNavigator.setPageSize(content.mPageResources.size());
        if (getResources().getConfiguration().getLayoutDirection() == 1) {
            this.mNavigator.setRotationY(REVERSE_DEGREE);
        }
        this.mNavigator.onPageSelected(content.mPageIndex);
        this.mPager.setCurrentItem(content.mPageIndex);
        this.mPager.addOnPageChangeListener(this.mNavigator);
        this.mPager.addOnPageChangeListener(this.mOnPageChangeListener);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.mPager.clearOnPageChangeListeners();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public TextureView.SurfaceTextureListener createSurfaceTextureListener(final int i) {
        return new TextureView.SurfaceTextureListener() { // from class: com.sonymobile.cinemapro.view.tutorial.PagingTutorialContentView.2
            @Override // android.view.TextureView.SurfaceTextureListener
            public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i2, int i3) {
            }

            @Override // android.view.TextureView.SurfaceTextureListener
            public void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
            }

            @Override // android.view.TextureView.SurfaceTextureListener
            public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i2, int i3) {
                PagingTutorialContentView.this.mSurfaceTexture = surfaceTexture;
                PagingTutorialContentView.this.createMediaPlayer(i);
            }

            @Override // android.view.TextureView.SurfaceTextureListener
            public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
                PagingTutorialContentView.this.clearMediaPlayer();
                return false;
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void createMediaPlayer(int i) {
        clearMediaPlayer();
        MediaContentsResource mediaContentsResource = getContent().mMediaContentsResourceId.get(i);
        MediaPlayer mediaPlayerCreate = MediaPlayer.create(getContext(), mediaContentsResource.getId());
        this.mMediaPlayer = mediaPlayerCreate;
        this.mVideo.setVideoAspectRatio(mediaPlayerCreate.getVideoHeight() / this.mMediaPlayer.getVideoWidth());
        this.mMediaPlayer.setSurface(new Surface(this.mSurfaceTexture));
        this.mMediaPlayer.setOnErrorListener(this.mOnErrorListener);
        this.mMediaPlayer.setLooping(mediaContentsResource.isLooping());
        this.mMediaPlayer.setOnPreparedListener(new MediaPlayer.OnPreparedListener() { // from class: com.sonymobile.cinemapro.view.tutorial.PagingTutorialContentView.3
            @Override // android.media.MediaPlayer.OnPreparedListener
            public void onPrepared(MediaPlayer mediaPlayer) {
                PagingTutorialContentView.this.mVideo.updateScale();
                PagingTutorialContentView.this.mMediaPlayer.start();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void clearMediaPlayer() {
        MediaPlayer mediaPlayer = this.mMediaPlayer;
        if (mediaPlayer != null) {
            mediaPlayer.stop();
            this.mMediaPlayer.reset();
            this.mMediaPlayer.release();
            this.mMediaPlayer = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void resume() {
        MediaPlayer mediaPlayer = this.mMediaPlayer;
        if (mediaPlayer != null) {
            mediaPlayer.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void suspend() {
        MediaPlayer mediaPlayer = this.mMediaPlayer;
        if (mediaPlayer == null || !mediaPlayer.isPlaying()) {
            return;
        }
        this.mMediaPlayer.pause();
    }

    protected final class PagingTutorialController {
        protected PagingTutorialController() {
        }

        public void closeTutorial(View view) {
            PagingTutorialContentView.this.notifyOnDoneClicked(view);
        }

        public void movePageToBack() {
            PagingTutorialContentView.this.mPager.setCurrentItem(PagingTutorialContentView.this.getContent().mPageIndex - 1);
        }

        public void movePageToNext() {
            PagingTutorialContentView.this.mPager.setCurrentItem(PagingTutorialContentView.this.getContent().mPageIndex + 1);
        }
    }

    private static final class PageContentsAdapter extends PagerAdapter {
        private PagingTutorialContent mContent;

        public PageContentsAdapter(PagingTutorialContent pagingTutorialContent) {
            this.mContent = pagingTutorialContent;
        }

        @Override // androidx.viewpager.widget.PagerAdapter
        public int getCount() {
            return this.mContent.mPageResources.size();
        }

        @Override // androidx.viewpager.widget.PagerAdapter
        public boolean isViewFromObject(View view, Object obj) {
            return view.equals(obj);
        }

        @Override // androidx.viewpager.widget.PagerAdapter
        public Object instantiateItem(ViewGroup viewGroup, int i) {
            ViewGroup pageContentView = this.mContent.getPageContentView(viewGroup.getContext(), i);
            viewGroup.addView(pageContentView);
            return pageContentView;
        }

        @Override // androidx.viewpager.widget.PagerAdapter
        public void setPrimaryItem(ViewGroup viewGroup, int i, Object obj) {
            if (this.mContent.getCurrentTutorialPageInfo().type == TutorialType.CINEMA_WIZARD) {
                View viewFindViewById = ((View) obj).findViewById(C1007R.id.tutorial_page_title);
                if (i > 0) {
                    viewFindViewById.sendAccessibilityEvent(8);
                }
            }
            super.setPrimaryItem(viewGroup, i, obj);
        }

        @Override // androidx.viewpager.widget.PagerAdapter
        public void destroyItem(ViewGroup viewGroup, int i, Object obj) {
            viewGroup.removeView((View) obj);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public PagingTutorialContent getContent() {
        return (PagingTutorialContent) this.mContent;
    }

    static abstract class PagingTutorialContent extends TutorialContentView.TutorialContent {
        protected ArrayList<Integer> mDescriptionResourceId;
        protected ArrayList<MediaContentsResource> mMediaContentsResourceId;
        protected int mPageIndex;
        protected ArrayList<Integer> mPageResources;
        protected ArrayList<Integer> mTitleResourceId;
        protected List<TutorialContentView.TutorialContent> mTutorialContents;
        protected List<TutorialType> mTutorialTypes;

        protected PagingTutorialContent() {
            this.mPageIndex = 0;
        }

        protected PagingTutorialContent(TutorialType tutorialType) {
            super(tutorialType);
            this.mPageIndex = 0;
        }

        @Override // com.sonymobile.cinemapro.view.tutorial.TutorialContentView.TutorialContent
        protected TutorialContentView.TutorialPageInfo getCurrentTutorialPageInfo() {
            return getCurrentTutorialPageInfo(this.mPageIndex);
        }

        @Override // com.sonymobile.cinemapro.view.tutorial.TutorialContentView.TutorialContent
        protected TutorialContentView.TutorialPageInfo getCurrentTutorialPageInfo(int i) {
            int size = this.mTutorialTypes.size();
            int i2 = i;
            int pages = 0;
            for (int i3 = 0; i3 < size; i3++) {
                pages += this.mTutorialContents.get(i3).getPages();
                if (i <= pages - 1) {
                    return new TutorialContentView.TutorialPageInfo(this.mTutorialTypes.get(i3), i2);
                }
                i2 -= pages;
            }
            return new TutorialContentView.TutorialPageInfo(this.mTutorialTypes.get(size - 1), i2);
        }

        @Override // com.sonymobile.cinemapro.view.tutorial.TutorialContentView.TutorialContent
        protected List<TutorialType> getTutorialTypes() {
            return this.mTutorialTypes;
        }

        @Override // com.sonymobile.cinemapro.view.tutorial.TutorialContentView.TutorialContent
        protected void setupResource() {
            this.mPageResources = new ArrayList<>();
            this.mTitleResourceId = new ArrayList<>();
            this.mDescriptionResourceId = new ArrayList<>();
            this.mMediaContentsResourceId = new ArrayList<>();
            this.mLayoutId = C1007R.layout.paging_tutorial_layout;
        }

        protected ViewGroup getPageContentView(Context context, int i) {
            ViewGroup viewGroup = (ViewGroup) View.inflate(context, this.mPageResources.get(i).intValue(), null);
            TextView titleView = getTitleView(viewGroup);
            titleView.setText(this.mTitleResourceId.get(i).intValue());
            titleView.setContentDescription(viewGroup.getResources().getString(this.mTitleResourceId.get(i).intValue()));
            TextView descriptionView = getDescriptionView(viewGroup);
            descriptionView.setText(this.mDescriptionResourceId.get(i).intValue());
            descriptionView.setContentDescription(viewGroup.getResources().getString(this.mDescriptionResourceId.get(i).intValue()));
            descriptionView.setVerticalScrollBarEnabled(true);
            descriptionView.setMovementMethod(ScrollingMovementMethod.getInstance());
            descriptionView.setOnKeyListener(new View.OnKeyListener() { // from class: com.sonymobile.cinemapro.view.tutorial.PagingTutorialContentView.PagingTutorialContent.1
                @Override // android.view.View.OnKeyListener
                public boolean onKey(final View view, int i2, KeyEvent keyEvent) {
                    if (keyEvent.getAction() == 0) {
                        return false;
                    }
                    if (i2 == 21) {
                        view.post(new Runnable() { // from class: com.sonymobile.cinemapro.view.tutorial.PagingTutorialContentView.PagingTutorialContent.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                view.getRootView().requestFocus(17);
                            }
                        });
                        return true;
                    }
                    if (i2 != 22) {
                        return false;
                    }
                    view.post(new Runnable() { // from class: com.sonymobile.cinemapro.view.tutorial.PagingTutorialContentView.PagingTutorialContent.1.2
                        @Override // java.lang.Runnable
                        public void run() {
                            view.getRootView().requestFocus(66);
                        }
                    });
                    return true;
                }
            });
            return viewGroup;
        }

        protected TextView getTitleView(ViewGroup viewGroup) {
            return (TextView) viewGroup.findViewById(C1007R.id.tutorial_page_title);
        }

        protected TextView getDescriptionView(ViewGroup viewGroup) {
            return (TextView) viewGroup.findViewById(C1007R.id.tutorial_page_description);
        }

        public final List<Integer> getPageResources() {
            return this.mPageResources;
        }

        public final List<Integer> getTitleResources() {
            return this.mTitleResourceId;
        }

        public final List<Integer> getDescriptionResources() {
            return this.mDescriptionResourceId;
        }

        public final List<MediaContentsResource> getMediaContentsResources() {
            return this.mMediaContentsResourceId;
        }

        @Override // com.sonymobile.cinemapro.view.tutorial.TutorialContentView.TutorialContent
        protected int getPages() {
            return this.mPageResources.size();
        }
    }

    protected static final class CustomTutorialContent extends PagingTutorialContent {
        public CustomTutorialContent(List<TutorialType> list, List<TutorialContentView.TutorialContent> list2) {
            this.mTutorialTypes = list;
            this.mTutorialContents = list2;
            mergeContents(list2);
        }

        @Override // com.sonymobile.cinemapro.view.tutorial.PagingTutorialContentView.PagingTutorialContent, com.sonymobile.cinemapro.view.tutorial.TutorialContentView.TutorialContent
        protected void setupResource() {
            super.setupResource();
            if (this.mTutorialContents != null) {
                Iterator<TutorialContentView.TutorialContent> it = this.mTutorialContents.iterator();
                while (it.hasNext()) {
                    it.next().setupResource();
                }
                mergeContents(this.mTutorialContents);
            }
        }

        @Override // com.sonymobile.cinemapro.view.tutorial.PagingTutorialContentView.PagingTutorialContent
        protected ViewGroup getPageContentView(Context context, int i) {
            return super.getPageContentView(context, i);
        }

        private void mergeContents(List<TutorialContentView.TutorialContent> list) {
            for (TutorialContentView.TutorialContent tutorialContent : list) {
                if (tutorialContent instanceof PagingTutorialContent) {
                    PagingTutorialContent pagingTutorialContent = (PagingTutorialContent) tutorialContent;
                    Iterator<Integer> it = pagingTutorialContent.getPageResources().iterator();
                    while (it.hasNext()) {
                        this.mPageResources.add(Integer.valueOf(it.next().intValue()));
                    }
                    Iterator<Integer> it2 = pagingTutorialContent.getTitleResources().iterator();
                    while (it2.hasNext()) {
                        this.mTitleResourceId.add(Integer.valueOf(it2.next().intValue()));
                    }
                    Iterator<Integer> it3 = pagingTutorialContent.getDescriptionResources().iterator();
                    while (it3.hasNext()) {
                        this.mDescriptionResourceId.add(Integer.valueOf(it3.next().intValue()));
                    }
                    Iterator<MediaContentsResource> it4 = pagingTutorialContent.getMediaContentsResources().iterator();
                    while (it4.hasNext()) {
                        this.mMediaContentsResourceId.add(it4.next());
                    }
                }
            }
        }
    }

    protected static final class CommonTutorialContent extends PagingTutorialContent {
        protected CommonTutorialContent(TutorialType tutorialType) {
            super(tutorialType);
        }

        @Override // com.sonymobile.cinemapro.view.tutorial.PagingTutorialContentView.PagingTutorialContent, com.sonymobile.cinemapro.view.tutorial.TutorialContentView.TutorialContent
        protected void setupResource() {
            super.setupResource();
            if (this.mTutorialType == null) {
                return;
            }
            for (int i = 0; i < this.mTutorialType.getPageNum(); i++) {
                this.mPageResources.add(Integer.valueOf(C1007R.layout.tutorial_page_layout));
                this.mMediaContentsResourceId.add(new MediaContentsResource(this.mTutorialType.getContentsImageIdList()[i], this.mTutorialType.getMediaContentsResourceType(), this.mTutorialType.getContentsCheckLoopingList()[i]));
                this.mTitleResourceId.add(Integer.valueOf(this.mTutorialType.getContentsTitleIdList()[i]));
                this.mDescriptionResourceId.add(Integer.valueOf(this.mTutorialType.getContentsDescriptionIdList()[i]));
            }
        }
    }
}

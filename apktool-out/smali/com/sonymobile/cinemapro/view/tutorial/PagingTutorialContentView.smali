.class public Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;
.super Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;
.source "PagingTutorialContentView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;,
        Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PageContentsAdapter;,
        Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialController;,
        Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;,
        Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CommonTutorialContent;,
        Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CustomTutorialContent;,
        Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResourceType;
    }
.end annotation


# static fields
.field private static final REVERSE_DEGREE:F = 180.0f

.field private static final TAG:Ljava/lang/String; = "PagingTutorialContentView"

.field private static final TRACE:Z = false


# instance fields
.field private mIcon:Landroid/widget/ImageView;

.field private mMediaPlayer:Landroid/media/MediaPlayer;

.field private mNavigator:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;

.field mOnErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

.field private final mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

.field private mPager:Landroidx/viewpager/widget/ViewPager;

.field private mSurfaceTexture:Landroid/graphics/SurfaceTexture;

.field private mVideo:Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;


# direct methods
.method static bridge synthetic -$$Nest$fgetmIcon(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mIcon:Landroid/widget/ImageView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMediaPlayer(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Landroid/media/MediaPlayer;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mMediaPlayer:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPager(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Landroidx/viewpager/widget/ViewPager;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mPager:Landroidx/viewpager/widget/ViewPager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSurfaceTexture(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Landroid/graphics/SurfaceTexture;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVideo(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mVideo:Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIcon(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;Landroid/widget/ImageView;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mIcon:Landroid/widget/ImageView;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSurfaceTexture(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;Landroid/graphics/SurfaceTexture;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmVideo(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mVideo:Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearMediaPlayer(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->clearMediaPlayer()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcreateMediaPlayer(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->createMediaPlayer(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcreateSurfaceTextureListener(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;I)Landroid/view/TextureView$SurfaceTextureListener;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->createSurfaceTextureListener(I)Landroid/view/TextureView$SurfaceTextureListener;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetContent(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->getContent()Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mresume(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->resume()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msuspend(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->suspend()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 123
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;-><init>(Landroid/content/Context;)V

    .line 178
    new-instance p1, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    .line 388
    new-instance p1, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$4;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$4;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mOnErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 131
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 178
    new-instance p1, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    .line 388
    new-instance p1, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$4;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$4;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mOnErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 127
    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 178
    new-instance p1, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$1;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    .line 388
    new-instance p1, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$4;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$4;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mOnErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    return-void
.end method

.method private clearMediaPlayer()V
    .locals 1

    .line 350
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 351
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 352
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 353
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 354
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mMediaPlayer:Landroid/media/MediaPlayer;

    :cond_0
    return-void
.end method

.method private createMediaPlayer(I)V
    .locals 3

    .line 308
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->clearMediaPlayer()V

    .line 310
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->getContent()Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;

    move-result-object v0

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;->mMediaContentsResourceId:Ljava/util/ArrayList;

    .line 311
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;

    .line 319
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;->getId()I

    move-result v1

    invoke-static {v0, v1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mMediaPlayer:Landroid/media/MediaPlayer;

    .line 320
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mVideo:Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;

    .line 321
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v0

    int-to-float v0, v0

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 320
    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialVideoView;->setVideoAspectRatio(F)V

    .line 323
    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 324
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    .line 325
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mMediaPlayer:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mOnErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 326
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$MediaContentsResource;->isLooping()Z

    move-result p1

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 327
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mMediaPlayer:Landroid/media/MediaPlayer;

    new-instance v0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$3;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$3;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    return-void
.end method

.method private createSurfaceTextureListener(I)Landroid/view/TextureView$SurfaceTextureListener;
    .locals 1

    .line 272
    new-instance v0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$2;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$2;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;I)V

    return-object v0
.end method

.method private getContent()Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;
    .locals 0

    .line 475
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mContent:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

    check-cast p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;

    return-object p0
.end method

.method private resume()V
    .locals 0

    .line 365
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p0, :cond_0

    .line 366
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->start()V

    :cond_0
    return-void
.end method

.method private suspend()V
    .locals 1

    .line 380
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 381
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p0}, Landroid/media/MediaPlayer;->pause()V

    :cond_0
    return-void
.end method

.method private static trace(Ljava/lang/String;)V
    .locals 0

    .line 44
    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .locals 0

    .line 172
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;->onDetachedFromWindow()V

    .line 175
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p0}, Landroidx/viewpager/widget/ViewPager;->clearOnPageChangeListeners()V

    return-void
.end method

.method protected onUpdateViewContent()V
    .locals 5

    .line 136
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->getContent()Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f090252

    .line 142
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/viewpager/widget/ViewPager;

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mPager:Landroidx/viewpager/widget/ViewPager;

    .line 143
    new-instance v2, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PageContentsAdapter;

    invoke-direct {v2, v0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PageContentsAdapter;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;)V

    invoke-virtual {v1, v2}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    const v1, 0x7f090250

    .line 145
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 149
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0c0091

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNormalNavigator;

    iput-object v2, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mNavigator:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;

    .line 151
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 153
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mNavigator:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;

    new-instance v2, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialController;

    invoke-direct {v2, p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialController;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;)V

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;->setViewController(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialController;)V

    .line 154
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mNavigator:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;

    iget-object v2, v0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;->mPageResources:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;->setPageSize(I)V

    .line 157
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 158
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mNavigator:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;

    const/high16 v2, 0x43340000    # 180.0f

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;->setRotationY(F)V

    .line 162
    :cond_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mNavigator:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;

    iget v2, v0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;->mPageIndex:I

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;->onPageSelected(I)V

    .line 163
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mPager:Landroidx/viewpager/widget/ViewPager;

    iget v0, v0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialContent;->mPageIndex:I

    invoke-virtual {v1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 166
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mNavigator:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 167
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mPager:Landroidx/viewpager/widget/ViewPager;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView;->mOnPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {v0, p0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method

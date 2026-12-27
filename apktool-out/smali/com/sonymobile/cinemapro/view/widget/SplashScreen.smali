.class public Lcom/sonymobile/cinemapro/view/widget/SplashScreen;
.super Landroid/widget/FrameLayout;
.source "SplashScreen.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/widget/SplashScreen$OnFinishListener;
    }
.end annotation


# static fields
.field private static final DURATION_IMAGE_ANIMATION_MILLIS:I = 0xc8

.field private static final SPLASH_SCREEN_DISPLAY_TIME_MILLIS:I = 0x5dc


# instance fields
.field private mListener:Lcom/sonymobile/cinemapro/view/widget/SplashScreen$OnFinishListener;

.field private mSplashScreenImageView:Landroid/widget/ImageView;

.field private mSplashScreenVideoView:Landroid/widget/VideoView;


# direct methods
.method static bridge synthetic -$$Nest$fgetmListener(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)Lcom/sonymobile/cinemapro/view/widget/SplashScreen$OnFinishListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mListener:Lcom/sonymobile/cinemapro/view/widget/SplashScreen$OnFinishListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSplashScreenImageView(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mSplashScreenImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSplashScreenVideoView(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)Landroid/widget/VideoView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mSplashScreenVideoView:Landroid/widget/VideoView;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 41
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const p2, 0x7f0c00b0

    invoke-virtual {p1, p2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    return-void
.end method


# virtual methods
.method public isShowing()Z
    .locals 3

    .line 50
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mSplashScreenVideoView:Landroid/widget/VideoView;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 51
    invoke-virtual {v0}, Landroid/widget/VideoView;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1

    .line 52
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mSplashScreenImageView:Landroid/widget/ImageView;

    if-eqz p0, :cond_3

    .line 53
    invoke-virtual {p0}, Landroid/widget/ImageView;->getVisibility()I

    move-result p0

    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    return v1

    :cond_3
    return v2
.end method

.method public pause()V
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mSplashScreenVideoView:Landroid/widget/VideoView;

    if-eqz v0, :cond_0

    .line 132
    invoke-virtual {v0}, Landroid/widget/VideoView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 133
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mSplashScreenVideoView:Landroid/widget/VideoView;

    invoke-virtual {p0}, Landroid/widget/VideoView;->pause()V

    :cond_0
    return-void
.end method

.method public resume()V
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mSplashScreenVideoView:Landroid/widget/VideoView;

    if-eqz v0, :cond_0

    .line 142
    invoke-virtual {v0}, Landroid/widget/VideoView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 143
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mSplashScreenVideoView:Landroid/widget/VideoView;

    invoke-virtual {p0}, Landroid/widget/VideoView;->start()V

    :cond_0
    return-void
.end method

.method public setOnFinishListener(Lcom/sonymobile/cinemapro/view/widget/SplashScreen$OnFinishListener;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mListener:Lcom/sonymobile/cinemapro/view/widget/SplashScreen$OnFinishListener;

    return-void
.end method

.method public show(Z)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const p1, 0x7f0901f8

    .line 65
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/VideoView;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mSplashScreenVideoView:Landroid/widget/VideoView;

    .line 66
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "android.resource://"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 67
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/2131689475"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 66
    invoke-virtual {p1, v1}, Landroid/widget/VideoView;->setVideoPath(Ljava/lang/String;)V

    .line 68
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mSplashScreenVideoView:Landroid/widget/VideoView;

    new-instance v1, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$1;-><init>(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)V

    invoke-virtual {p1, v1}, Landroid/widget/VideoView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 74
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mSplashScreenVideoView:Landroid/widget/VideoView;

    new-instance v1, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$2;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$2;-><init>(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)V

    invoke-virtual {p1, v1}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 84
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mSplashScreenVideoView:Landroid/widget/VideoView;

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setVisibility(I)V

    .line 85
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mSplashScreenVideoView:Landroid/widget/VideoView;

    invoke-virtual {p0}, Landroid/widget/VideoView;->start()V

    goto :goto_0

    :cond_0
    const p1, 0x7f0901f7

    .line 87
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mSplashScreenImageView:Landroid/widget/ImageView;

    .line 88
    new-instance v1, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$3;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$3;-><init>(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)V

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 94
    new-instance p1, Landroid/view/animation/AlphaAnimation;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-direct {p1, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    const-wide/16 v1, 0xc8

    .line 95
    invoke-virtual {p1, v1, v2}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    const/4 v1, 0x1

    .line 96
    invoke-virtual {p1, v1}, Landroid/view/animation/AlphaAnimation;->setFillAfter(Z)V

    .line 97
    new-instance v1, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$4;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$4;-><init>(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)V

    invoke-virtual {p1, v1}, Landroid/view/animation/AlphaAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 117
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->mSplashScreenImageView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 118
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$5;

    invoke-direct {v1, p0, p1}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$5;-><init>(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;Landroid/view/animation/AlphaAnimation;)V

    const-wide/16 p0, 0x5dc

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_0
    return-void
.end method

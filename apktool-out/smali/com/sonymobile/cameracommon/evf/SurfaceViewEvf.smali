.class public Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;
.super Ljava/lang/Object;
.source "SurfaceViewEvf.java"

# interfaces
.implements Lcom/sonymobile/cameracommon/evf/Evf;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;
    }
.end annotation


# static fields
.field private static final SURFACE_FRAME_RATE:F = 60.0f

.field private static final TAG:Ljava/lang/String; = "SurfaceViewEvf"


# instance fields
.field private mEvfRect:Landroid/graphics/Rect;

.field private mLifeCycleCallback:Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;

.field private mSurfaceSize:Landroid/util/Size;

.field private mSurfaceView:Landroid/view/SurfaceView;

.field private mSurfaceViewCallback:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;


# direct methods
.method static bridge synthetic -$$Nest$fgetmLifeCycleCallback(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;)Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mLifeCycleCallback:Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSurfaceView(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;)Landroid/view/SurfaceView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmSurfaceSize(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;Landroid/util/Size;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceSize:Landroid/util/Size;

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSurfaceFrameRate(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;Landroid/view/Surface;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->setSurfaceFrameRate(Landroid/view/Surface;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    .line 34
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mEvfRect:Landroid/graphics/Rect;

    .line 37
    new-instance v1, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;

    invoke-direct {v1, p0, v0}, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;-><init>(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback-IA;)V

    iput-object v1, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceViewCallback:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;

    .line 39
    iput-object v0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mLifeCycleCallback:Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;

    return-void
.end method

.method private setSurfaceFrameRate(Landroid/view/Surface;)V
    .locals 4

    .line 217
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "display"

    .line 218
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/display/DisplayManager;

    if-nez p0, :cond_0

    .line 220
    const-string p0, "Application failed to get displayManager is null."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 223
    invoke-virtual {p0, v0}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p0

    if-nez p0, :cond_1

    .line 225
    const-string p0, "Application failed to get displayManager.getDisplay is null."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    .line 228
    :cond_1
    invoke-virtual {p0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object p0

    .line 230
    array-length v1, p0

    if-lez v1, :cond_6

    .line 232
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 234
    array-length v2, p0

    :goto_0
    if-ge v0, v2, :cond_2

    aget-object v3, p0, v0

    .line 235
    invoke-virtual {v3}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 237
    :cond_2
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 241
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 242
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/high16 v3, 0x42700000    # 60.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_3

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :goto_1
    const/4 p0, 0x1

    if-nez v0, :cond_5

    .line 248
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, p0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 251
    :cond_5
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p1, v0, p0}, Landroid/view/Surface;->setFrameRate(FI)V

    :cond_6
    return-void
.end method


# virtual methods
.method public asSurface()Landroid/view/Surface;
    .locals 1

    .line 257
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "asSurface()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 258
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p0

    return-object p0
.end method

.method public asView()Landroid/view/View;
    .locals 1

    .line 69
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "asView()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 70
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    return-object p0
.end method

.method public getRect()Landroid/graphics/Rect;
    .locals 5

    .line 75
    iget-object v0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mEvfRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    .line 76
    invoke-virtual {v1}, Landroid/view/SurfaceView;->getLeft()I

    move-result v1

    iget-object v2, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    .line 77
    invoke-virtual {v2}, Landroid/view/SurfaceView;->getTop()I

    move-result v2

    iget-object v3, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    .line 78
    invoke-virtual {v3}, Landroid/view/SurfaceView;->getRight()I

    move-result v3

    iget-object v4, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    .line 79
    invoke-virtual {v4}, Landroid/view/SurfaceView;->getBottom()I

    move-result v4

    .line 75
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 80
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getRect() : Rect="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mEvfRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 81
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mEvfRect:Landroid/graphics/Rect;

    return-object p0
.end method

.method public getSurfaceSize()Landroid/util/Size;
    .locals 0

    .line 269
    iget-object p0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceSize:Landroid/util/Size;

    return-object p0
.end method

.method public hide()V
    .locals 1

    .line 51
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "hide()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 52
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    if-eqz p0, :cond_1

    const/16 v0, 0x8

    .line 53
    invoke-virtual {p0, v0}, Landroid/view/SurfaceView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public isShown()Z
    .locals 1

    .line 59
    iget-object p0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 60
    invoke-virtual {p0}, Landroid/view/SurfaceView;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public onCreate(Landroid/content/Context;)V
    .locals 1

    .line 104
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "onCreate() : E"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 107
    :cond_0
    new-instance v0, Landroid/view/SurfaceView;

    invoke-direct {v0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    const/4 p1, 0x4

    .line 108
    invoke-virtual {v0, p1}, Landroid/view/SurfaceView;->setVisibility(I)V

    .line 109
    iget-object p1, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceViewCallback:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;

    invoke-interface {p1, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 111
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    const-string p0, "onCreate() : X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onDestroy()V
    .locals 3

    .line 130
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "onDestroy() : E"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 132
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 133
    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    iget-object v2, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceViewCallback:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;

    invoke-interface {v0, v2}, Landroid/view/SurfaceHolder;->removeCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 134
    iput-object v1, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    .line 137
    :cond_1
    iput-object v1, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mLifeCycleCallback:Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;

    .line 139
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_2

    const-string p0, "onDestroy() : X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public onPause()V
    .locals 0

    .line 123
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "onPause() : E"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 125
    :cond_0
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    const-string p0, "onPause() : X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onResume()V
    .locals 0

    .line 116
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "onResume() : E"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 118
    :cond_0
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    const-string p0, "onResume() : X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public resize(II)V
    .locals 2

    .line 86
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "resize() : Width="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Height = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 88
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 91
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 92
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 94
    iget-object p0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {p0, v0}, Landroid/view/SurfaceView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setFixedSurfaceSize(II)V
    .locals 2

    .line 263
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setFixedSurfaceSize(w:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", h:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 264
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    return-void
.end method

.method public setLifeCycleCallback(Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mLifeCycleCallback:Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;

    return-void
.end method

.method public show()V
    .locals 1

    .line 43
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "show()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 44
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->mSurfaceView:Landroid/view/SurfaceView;

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    .line 45
    invoke-virtual {p0, v0}, Landroid/view/SurfaceView;->setVisibility(I)V

    :cond_1
    return-void
.end method

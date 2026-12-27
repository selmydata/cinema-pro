.class Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;
.super Ljava/lang/Object;
.source "SurfaceViewEvf.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SurfaceViewCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;->this$0:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;-><init>(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;)V

    return-void
.end method

.method private verifySurfaceSize(II)Z
    .locals 3

    .line 194
    iget-object v0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;->this$0:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;

    invoke-static {v0}, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->-$$Nest$fgetmSurfaceView(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;)Landroid/view/SurfaceView;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 195
    const-string p0, "Surface view has been destroyed"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    return v1

    .line 199
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;->this$0:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;

    invoke-static {v0}, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->-$$Nest$fgetmSurfaceView(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;)Landroid/view/SurfaceView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 200
    const-string v2, " actual = "

    if-eq p1, v0, :cond_1

    .line 201
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Surface width is not matched: expected = "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    return v1

    .line 206
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;->this$0:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;

    invoke-static {p0}, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->-$$Nest$fgetmSurfaceView(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;)Landroid/view/SurfaceView;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    if-eq p2, p0, :cond_2

    .line 208
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Surface height is not matched: expected = "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    return v1

    :cond_2
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    .line 168
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "surfaceChanged("

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ","

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ") : E"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 172
    :cond_0
    invoke-direct {p0, p3, p4}, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;->verifySurfaceSize(II)Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 176
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;->this$0:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;

    new-instance p2, Landroid/util/Size;

    invoke-direct {p2, p3, p4}, Landroid/util/Size;-><init>(II)V

    invoke-static {p1, p2}, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->-$$Nest$fputmSurfaceSize(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;Landroid/util/Size;)V

    .line 177
    iget-object p1, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;->this$0:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;

    invoke-static {p1}, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->-$$Nest$fgetmLifeCycleCallback(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;)Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;->this$0:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;

    invoke-interface {p1, p0, p3, p4}, Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;->onEvfSizeChanged(Lcom/sonymobile/cameracommon/evf/Evf;II)V

    .line 179
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_2

    const-string p0, "surfaceChanged() : X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 4

    .line 146
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object p1

    .line 148
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "surfaceCreated("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 149
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 150
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") : E"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 148
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 152
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;->verifySurfaceSize(II)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 155
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;->this$0:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;

    invoke-static {v0}, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->-$$Nest$fgetmSurfaceView(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;)Landroid/view/SurfaceView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->-$$Nest$msetSurfaceFrameRate(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;Landroid/view/Surface;)V

    .line 157
    iget-object v0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;->this$0:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;

    new-instance v1, Landroid/util/Size;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/util/Size;-><init>(II)V

    invoke-static {v0, v1}, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->-$$Nest$fputmSurfaceSize(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;Landroid/util/Size;)V

    .line 158
    iget-object v0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;->this$0:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;

    invoke-static {v0}, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->-$$Nest$fgetmLifeCycleCallback(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;)Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;->this$0:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;

    .line 160
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    .line 161
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    .line 158
    invoke-interface {v0, p0, v1, p1}, Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;->onEvfInitialized(Lcom/sonymobile/cameracommon/evf/Evf;II)V

    .line 163
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_2

    const-string p0, "surfaceCreated() : X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 1

    .line 184
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_0

    const-string p1, "surfaceDestroyed() : E"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 186
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;->this$0:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->-$$Nest$fputmSurfaceSize(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;Landroid/util/Size;)V

    .line 187
    iget-object p1, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;->this$0:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;

    invoke-static {p1}, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;->-$$Nest$fgetmLifeCycleCallback(Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;)Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf$SurfaceViewCallback;->this$0:Lcom/sonymobile/cameracommon/evf/SurfaceViewEvf;

    invoke-interface {p1, p0}, Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;->onEvfFinalized(Lcom/sonymobile/cameracommon/evf/Evf;)V

    .line 189
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    const-string p0, "surfaceDestroyed() : X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.class public final Lcom/sonymobile/cinemapro/view/widget/ZoomView;
.super Landroid/widget/FrameLayout;
.source "ZoomView.kt"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;
.implements Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;,
        Lcom/sonymobile/cinemapro/view/widget/ZoomView$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000r\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0008\u0010\u0018\u00002\u00020\u00012\u00020\u00022\u00020\u0003:\u00016B\u000f\u0008\u0016\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006B\u0019\u0008\u0016\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\u0002\u0010\tB!\u0008\u0016\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u0012\u0006\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0002\u0010\u000cJ\u0008\u0010\u001d\u001a\u00020\u001eH\u0002J\u0018\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$H\u0002J\u0008\u0010%\u001a\u00020\u001cH\u0002J\u000e\u0010&\u001a\u0008\u0012\u0004\u0012\u00020\u001c0\'H\u0002J\u001e\u0010(\u001a\u00020\u001e2\u0006\u0010)\u001a\u00020\u001a2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010J\u0018\u0010*\u001a\u00020 2\u0006\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$H\u0002J\u0008\u0010+\u001a\u00020\u001eH\u0014J\u0018\u0010,\u001a\u00020 2\u0006\u0010-\u001a\u00020\"2\u0006\u0010#\u001a\u00020$H\u0016J\u0010\u0010.\u001a\u00020\u001e2\u0006\u0010/\u001a\u00020\u001cH\u0016J\u0010\u00100\u001a\u00020\u000b2\u0006\u00101\u001a\u00020\u000bH\u0002J\u0010\u00102\u001a\u00020\u001e2\u0006\u00103\u001a\u00020 H\u0016J\u0010\u00104\u001a\u00020\u000b2\u0006\u00105\u001a\u00020\u000bH\u0002R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0011\u001a\u00060\u0012R\u00020\u0000X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001d\u0010\u0013\u001a\u0004\u0018\u00010\u00148BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0017\u0010\u0018\u001a\u0004\u0008\u0015\u0010\u0016R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00067"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/view/widget/ZoomView;",
        "Landroid/widget/FrameLayout;",
        "Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;",
        "Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "attrs",
        "Landroid/util/AttributeSet;",
        "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
        "defStyleAttr",
        "",
        "(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
        "cameraAccessor",
        "Lcom/sonymobile/cinemapro/CameraAccessor;",
        "keyEventNotifier",
        "Lcom/sonymobile/cinemapro/KeyEventNotifier;",
        "updateFocalLengthTask",
        "Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;",
        "userSettings",
        "Lcom/sonymobile/cinemapro/setting/UserSettings;",
        "getUserSettings",
        "()Lcom/sonymobile/cinemapro/setting/UserSettings;",
        "userSettings$delegate",
        "Lkotlin/Lazy;",
        "zoomController",
        "Lcom/sonymobile/cinemapro/controller/ZoomController;",
        "zoomRatioWhenStartZoom",
        "",
        "bindListeners",
        "",
        "consumeZoomEvent",
        "",
        "keyCode",
        "Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;",
        "event",
        "Landroid/view/KeyEvent;",
        "getCurrentZoomRatio",
        "getZoomRatioRange",
        "",
        "init",
        "controller",
        "notifyKeyEvent",
        "onFinishInflate",
        "onKeyEvent",
        "translatedKeyCode",
        "onZoomChanged",
        "currentZoomRatio",
        "progressToZoomStep",
        "progress",
        "setEnabled",
        "enabled",
        "zoomStepToProgress",
        "step",
        "UpdateFocalLengthTask",
        "SomcCinemaPro_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private cameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

.field private keyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

.field private updateFocalLengthTask:Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;

.field private final userSettings$delegate:Lkotlin/Lazy;

.field private zoomController:Lcom/sonymobile/cinemapro/controller/ZoomController;

.field private zoomRatioWhenStartZoom:F


# direct methods
.method public static synthetic $r8$lambda$B7ANS0oANVyPDZgr_Iu7caWd9Hk(Lcom/sonymobile/cinemapro/view/widget/ZoomView;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->bindListeners$lambda$3(Lcom/sonymobile/cinemapro/view/widget/ZoomView;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$F4b1Ew7XlaQII8bDlFi7nImBFbY(Lcom/sonymobile/cinemapro/view/widget/ZoomView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->bindListeners$lambda$0(Lcom/sonymobile/cinemapro/view/widget/ZoomView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nXG5MkqMjRD2A4euTkdl-Y84CRE(Lcom/sonymobile/cinemapro/view/widget/ZoomView;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->bindListeners$lambda$2(Lcom/sonymobile/cinemapro/view/widget/ZoomView;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$qUP3Oatx5d371sd9l8jhSJ1YFDE(Lcom/sonymobile/cinemapro/view/widget/ZoomView;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->bindListeners$lambda$1(Lcom/sonymobile/cinemapro/view/widget/ZoomView;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 49
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 51
    invoke-direct {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 39
    new-instance p2, Lcom/sonymobile/cinemapro/view/widget/ZoomView$userSettings$2;

    invoke-direct {p2, p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView$userSettings$2;-><init>(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)V

    check-cast p2, Lkotlin/jvm/functions/Function0;

    invoke-static {p2}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p2

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->userSettings$delegate:Lkotlin/Lazy;

    .line 45
    new-instance p2, Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;

    invoke-direct {p2, p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;-><init>(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)V

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->updateFocalLengthTask:Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;

    const p2, 0x7f0c00d0

    .line 55
    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p1, p2, p0}, Landroid/widget/FrameLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    return-void
.end method

.method public static final synthetic access$getCameraAccessor$p(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)Lcom/sonymobile/cinemapro/CameraAccessor;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->cameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    return-object p0
.end method

.method public static final synthetic access$getCurrentZoomRatio(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)F
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getCurrentZoomRatio()F

    move-result p0

    return p0
.end method

.method public static final synthetic access$getZoomController$p(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)Lcom/sonymobile/cinemapro/controller/ZoomController;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->zoomController:Lcom/sonymobile/cinemapro/controller/ZoomController;

    return-object p0
.end method

.method public static final synthetic access$getZoomRatioWhenStartZoom$p(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)F
    .locals 0

    .line 33
    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->zoomRatioWhenStartZoom:F

    return p0
.end method

.method public static final synthetic access$progressToZoomStep(Lcom/sonymobile/cinemapro/view/widget/ZoomView;I)I
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->progressToZoomStep(I)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$setZoomRatioWhenStartZoom$p(Lcom/sonymobile/cinemapro/view/widget/ZoomView;F)V
    .locals 0

    .line 33
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->zoomRatioWhenStartZoom:F

    return-void
.end method

.method private final bindListeners()V
    .locals 3

    const v0, 0x7f09029c

    .line 115
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/SeekBar;

    .line 116
    new-instance v2, Lcom/sonymobile/cinemapro/view/widget/ZoomView$bindListeners$1;

    invoke-direct {v2, p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView$bindListeners$1;-><init>(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)V

    check-cast v2, Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 115
    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v1, 0x7f09029a

    .line 147
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/sonymobile/cinemapro/view/widget/ZoomView$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView$$ExternalSyntheticLambda0;-><init>(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f09029b

    .line 154
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/sonymobile/cinemapro/view/widget/ZoomView$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView$$ExternalSyntheticLambda1;-><init>(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 162
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/SeekBar;

    new-instance v2, Lcom/sonymobile/cinemapro/view/widget/ZoomView$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView$$ExternalSyntheticLambda2;-><init>(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)V

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 204
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    new-instance v1, Lcom/sonymobile/cinemapro/view/widget/ZoomView$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView$$ExternalSyntheticLambda3;-><init>(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

.method private static final bindListeners$lambda$0(Lcom/sonymobile/cinemapro/view/widget/ZoomView;Landroid/view/View;)V
    .locals 3

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 148
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->zoomController:Lcom/sonymobile/cinemapro/controller/ZoomController;

    if-eqz p1, :cond_0

    const/4 v0, 0x4

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/controller/ZoomController;->startZoom(IZ)V

    .line 150
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;->ZOOM:Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;->toString()Ljava/lang/String;

    move-result-object v0

    .line 151
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getCurrentZoomRatio()F

    move-result v1

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getZoomRatioRange()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->maxOrThrow(Ljava/lang/Iterable;)F

    move-result p0

    .line 152
    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->T_W_BUTTON:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 150
    invoke-virtual {p1, v0, v1, p0, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendZoomChangeEvent(Ljava/lang/String;FFLcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    return-void
.end method

.method private static final bindListeners$lambda$1(Lcom/sonymobile/cinemapro/view/widget/ZoomView;Landroid/view/View;)V
    .locals 3

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 155
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->zoomController:Lcom/sonymobile/cinemapro/controller/ZoomController;

    if-eqz p1, :cond_0

    const/4 v0, -0x4

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/controller/ZoomController;->startZoom(IZ)V

    .line 157
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;->ZOOM:Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;->toString()Ljava/lang/String;

    move-result-object v0

    .line 158
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getCurrentZoomRatio()F

    move-result v1

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getZoomRatioRange()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->minOrThrow(Ljava/lang/Iterable;)F

    move-result p0

    .line 159
    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->T_W_BUTTON:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 157
    invoke-virtual {p1, v0, v1, p0, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendZoomChangeEvent(Ljava/lang/String;FFLcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    return-void
.end method

.method private static final bindListeners$lambda$2(Lcom/sonymobile/cinemapro/view/widget/ZoomView;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
    instance-of v0, p1, Lcom/sonymobile/cinemapro/view/widget/DragOnlySeekBar;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 164
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    if-nez p3, :cond_2

    const/4 p3, 0x1

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const p2, 0x7f09029b

    .line 192
    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    .line 193
    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/DragOnlySeekBar;

    invoke-virtual {p1, v1}, Lcom/sonymobile/cinemapro/view/widget/DragOnlySeekBar;->setPressed(Z)V

    return p3

    :pswitch_1
    const p2, 0x7f09029a

    .line 187
    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    .line 188
    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/DragOnlySeekBar;

    invoke-virtual {p1, v1}, Lcom/sonymobile/cinemapro/view/widget/DragOnlySeekBar;->setPressed(Z)V

    return p3

    .line 177
    :pswitch_2
    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/DragOnlySeekBar;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/widget/DragOnlySeekBar;->getProgress()I

    move-result p2

    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->progressToZoomStep(I)I

    move-result p2

    sub-int/2addr p2, p3

    .line 178
    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->zoomStepToProgress(I)I

    move-result p2

    .line 179
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/widget/DragOnlySeekBar;->getProgress()I

    move-result v0

    if-eq v0, p2, :cond_0

    .line 180
    invoke-virtual {p1, p2, p3}, Lcom/sonymobile/cinemapro/view/widget/DragOnlySeekBar;->setProgress(IZ)V

    .line 181
    invoke-virtual {p1, p3}, Lcom/sonymobile/cinemapro/view/widget/DragOnlySeekBar;->setPressed(Z)V

    .line 182
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->zoomController:Lcom/sonymobile/cinemapro/controller/ZoomController;

    if-eqz p1, :cond_0

    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->progressToZoomStep(I)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->setStepOfOneTick(I)V

    :cond_0
    return p3

    .line 167
    :pswitch_3
    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/DragOnlySeekBar;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/widget/DragOnlySeekBar;->getProgress()I

    move-result p2

    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->progressToZoomStep(I)I

    move-result p2

    add-int/2addr p2, p3

    .line 168
    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->zoomStepToProgress(I)I

    move-result p2

    .line 169
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/widget/DragOnlySeekBar;->getProgress()I

    move-result v0

    if-eq v0, p2, :cond_1

    .line 170
    invoke-virtual {p1, p2, p3}, Lcom/sonymobile/cinemapro/view/widget/DragOnlySeekBar;->setProgress(IZ)V

    .line 171
    invoke-virtual {p1, p3}, Lcom/sonymobile/cinemapro/view/widget/DragOnlySeekBar;->setPressed(Z)V

    .line 172
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->zoomController:Lcom/sonymobile/cinemapro/controller/ZoomController;

    if-eqz p1, :cond_1

    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->progressToZoomStep(I)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->setStepOfOneTick(I)V

    :cond_1
    return p3

    :cond_2
    :goto_0
    return v1

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static final bindListeners$lambda$3(Lcom/sonymobile/cinemapro/view/widget/ZoomView;Landroid/view/View;Z)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 206
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->zoomController:Lcom/sonymobile/cinemapro/controller/ZoomController;

    if-eqz p0, :cond_2

    invoke-virtual {p0, v0, v0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->startZoom(IZ)V

    goto :goto_0

    .line 208
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->zoomController:Lcom/sonymobile/cinemapro/controller/ZoomController;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->stopZoom()V

    .line 209
    :cond_1
    instance-of p0, p1, Landroid/widget/SeekBar;

    if-eqz p0, :cond_2

    .line 210
    check-cast p1, Landroid/widget/SeekBar;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getMax()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    const/4 p2, 0x1

    invoke-virtual {p1, p0, p2}, Landroid/widget/SeekBar;->setProgress(IZ)V

    .line 211
    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setPressed(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method private final consumeZoomEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z
    .locals 4

    .line 271
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->zoomController:Lcom/sonymobile/cinemapro/controller/ZoomController;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 272
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_2

    .line 273
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p2

    if-nez p2, :cond_3

    .line 274
    sget-object p2, Lcom/sonymobile/cinemapro/view/widget/ZoomView$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ordinal()I

    move-result p1

    aget p1, p2, p1

    if-eq p1, v3, :cond_1

    const/4 p2, 0x2

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 280
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getCurrentZoomRatio()F

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->zoomRatioWhenStartZoom:F

    .line 281
    invoke-virtual {v0, v3, v1}, Lcom/sonymobile/cinemapro/controller/ZoomController;->startZoom(IZ)V

    goto :goto_0

    .line 276
    :cond_1
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getCurrentZoomRatio()F

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->zoomRatioWhenStartZoom:F

    const/4 p0, -0x1

    .line 277
    invoke-virtual {v0, p0, v1}, Lcom/sonymobile/cinemapro/controller/ZoomController;->startZoom(IZ)V

    goto :goto_0

    .line 287
    :cond_2
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->stopZoom()V

    .line 289
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    sget-object p2, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;->ZOOM:Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;->toString()Ljava/lang/String;

    move-result-object p2

    .line 290
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->zoomRatioWhenStartZoom:F

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getCurrentZoomRatio()F

    move-result p0

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->VOLUME_KEY:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 289
    invoke-virtual {p1, p2, v0, p0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendZoomChangeEvent(Ljava/lang/String;FFLcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    :cond_3
    :goto_0
    return v3

    :cond_4
    return v1
.end method

.method private final getCurrentZoomRatio()F
    .locals 1

    .line 244
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    if-eqz p0, :cond_0

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ZOOM_RATIO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getFloat(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)F

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->userSettings$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/UserSettings;

    return-object p0
.end method

.method private final getZoomRatioRange()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 247
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    if-eqz p0, :cond_0

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const-string v0, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Lens"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 249
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object p0

    const-string v0, "getCapturingMode(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    .line 248
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getOpticalZoomRatioRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object p0

    .line 249
    const-string v0, "getOpticalZoomRatioRange(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final notifyKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z
    .locals 2

    .line 263
    sget-object v0, Lcom/sonymobile/cinemapro/view/widget/ZoomView$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 265
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->consumeZoomEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z

    move-result p0

    :goto_0
    return p0
.end method

.method private final progressToZoomStep(I)I
    .locals 1

    const/16 p0, 0x51

    if-gt p0, p1, :cond_0

    const/16 v0, 0x5b

    if-ge p1, v0, :cond_0

    const/4 p0, 0x4

    goto :goto_0

    :cond_0
    const/16 v0, 0x47

    if-gt v0, p1, :cond_1

    if-ge p1, p0, :cond_1

    const/4 p0, 0x3

    goto :goto_0

    :cond_1
    const/16 p0, 0x3d

    if-gt p0, p1, :cond_2

    if-ge p1, v0, :cond_2

    const/4 p0, 0x2

    goto :goto_0

    :cond_2
    const/16 v0, 0x33

    if-gt v0, p1, :cond_3

    if-ge p1, p0, :cond_3

    const/4 p0, 0x1

    goto :goto_0

    :cond_3
    const/16 p0, 0x29

    if-gt p0, p1, :cond_4

    if-ge p1, v0, :cond_4

    const/4 p0, 0x0

    goto :goto_0

    :cond_4
    const/16 v0, 0x1f

    if-gt v0, p1, :cond_5

    if-ge p1, p0, :cond_5

    const/4 p0, -0x1

    goto :goto_0

    :cond_5
    const/16 p0, 0x15

    if-gt p0, p1, :cond_6

    if-ge p1, v0, :cond_6

    const/4 p0, -0x2

    goto :goto_0

    :cond_6
    const/16 v0, 0xb

    if-gt v0, p1, :cond_7

    if-ge p1, p0, :cond_7

    const/4 p0, -0x3

    goto :goto_0

    :cond_7
    const/4 p0, -0x4

    :goto_0
    return p0
.end method

.method private final zoomStepToProgress(I)I
    .locals 0

    const/4 p0, 0x4

    if-lt p1, p0, :cond_0

    const/16 p0, 0x5a

    goto :goto_0

    :cond_0
    const/4 p0, 0x3

    if-ne p1, p0, :cond_1

    const/16 p0, 0x4e

    goto :goto_0

    :cond_1
    const/4 p0, 0x2

    if-ne p1, p0, :cond_2

    const/16 p0, 0x43

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    if-ne p1, p0, :cond_3

    const/16 p0, 0x38

    goto :goto_0

    :cond_3
    if-nez p1, :cond_4

    const/16 p0, 0x2d

    goto :goto_0

    :cond_4
    const/4 p0, -0x1

    if-ne p1, p0, :cond_5

    const/16 p0, 0x22

    goto :goto_0

    :cond_5
    const/4 p0, -0x2

    if-ne p1, p0, :cond_6

    const/16 p0, 0x17

    goto :goto_0

    :cond_6
    const/4 p0, -0x3

    if-ne p1, p0, :cond_7

    const/16 p0, 0xc

    goto :goto_0

    :cond_7
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public final init(Lcom/sonymobile/cinemapro/controller/ZoomController;Lcom/sonymobile/cinemapro/CameraAccessor;Lcom/sonymobile/cinemapro/KeyEventNotifier;)V
    .locals 1

    const-string v0, "controller"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cameraAccessor"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keyEventNotifier"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->zoomController:Lcom/sonymobile/cinemapro/controller/ZoomController;

    .line 61
    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->cameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    .line 62
    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->keyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    return-void
.end method

.method protected onFinishInflate()V
    .locals 6

    .line 78
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 80
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    sget v1, Landroid/util/DisplayMetrics;->DENSITY_DEVICE_STABLE:I

    if-gt v0, v1, :cond_0

    const/4 v0, -0x1

    int-to-float v0, v0

    .line 81
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070143

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    mul-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->setTranslationY(F)V

    :cond_0
    const v0, 0x7f09029a

    .line 85
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->bringToFront()V

    const v1, 0x7f09029b

    .line 86
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->bringToFront()V

    const v2, 0x7f09029d

    .line 88
    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f10020f

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 90
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f10020c

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ", "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    .line 88
    invoke-virtual {v2, v3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 91
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f10020e

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 93
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f10020d

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    .line 91
    invoke-virtual {v0, v2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 94
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f100211

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 96
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f100210

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 94
    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 98
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->bindListeners()V

    return-void
.end method

.method public onKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z
    .locals 1

    const-string v0, "translatedKeyCode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "event"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 253
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->cameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_0

    .line 254
    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->isPreviewStateReady()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 255
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->notifyKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onZoomChanged(F)V
    .locals 2

    .line 102
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 104
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const-string v1, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.CapturingMode"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 105
    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;->calcFocalLength(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;F)I

    move-result p1

    const v0, 0x7fffffff

    if-eq p1, v0, :cond_2

    .line 107
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->updateFocalLengthTask:Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;->getFocalLength()I

    move-result v0

    if-eq p1, v0, :cond_2

    .line 108
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->updateFocalLengthTask:Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 109
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->updateFocalLengthTask:Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;->setFocalLength(I)V

    .line 110
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->updateFocalLengthTask:Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;

    check-cast p1, Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return-void
.end method

.method public setEnabled(Z)V
    .locals 1

    .line 66
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->setEnabled(Z)V

    if-eqz p1, :cond_1

    .line 69
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->cameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz p1, :cond_0

    move-object v0, p0

    check-cast v0, Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerZoomChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;)V

    .line 70
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->keyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    if-eqz p1, :cond_3

    check-cast p0, Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/KeyEventNotifier;->registerKeyEventListener(Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;)V

    goto :goto_0

    .line 72
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->cameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz p1, :cond_2

    move-object v0, p0

    check-cast v0, Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterZoomChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;)V

    .line 73
    :cond_2
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->keyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    if-eqz p1, :cond_3

    check-cast p0, Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/KeyEventNotifier;->unregisterKeyEventListener(Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;)V

    :cond_3
    :goto_0
    return-void
.end method

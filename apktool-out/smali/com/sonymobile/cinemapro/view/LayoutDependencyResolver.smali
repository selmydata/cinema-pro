.class public Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver;
.super Ljava/lang/Object;
.source "LayoutDependencyResolver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;,
        Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$SystemBarStatus;
    }
.end annotation


# static fields
.field private static final SCREEN_ASPECT_EIGHTEEN_NINE:F = 2.0f

.field private static final SCREEN_ASPECT_NOT_DEFINED:F = -1.0f

.field private static final SCREEN_ASPECT_SIXTEEN_NINE:F = 1.7777778f

.field private static final SCREEN_ASPECT_TWENTYONE_NINE:F = 2.3333333f

.field private static final TAG:Ljava/lang/String; = "LayoutDependencyResolver"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static cropWithAspectRatio(Landroid/graphics/Point;F)Landroid/graphics/Rect;
    .locals 5

    .line 81
    iget v0, p0, Landroid/graphics/Point;->x:I

    iget v1, p0, Landroid/graphics/Point;->y:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    .line 82
    iget v1, p0, Landroid/graphics/Point;->x:I

    iget p0, p0, Landroid/graphics/Point;->y:I

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    int-to-float p0, p0

    div-float v1, v0, p0

    cmpg-float v1, v1, p1

    const/4 v2, 0x0

    if-gez v1, :cond_0

    .line 84
    new-instance p0, Landroid/graphics/Rect;

    float-to-double v3, v0

    .line 85
    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v1, v3

    div-float/2addr v0, p1

    float-to-double v3, v0

    .line 86
    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int p1, v3

    invoke-direct {p0, v2, v2, v1, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0

    .line 88
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    mul-float/2addr p1, p0

    float-to-double v3, p1

    .line 89
    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int p1, v3

    float-to-double v3, p0

    .line 90
    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int p0, v3

    invoke-direct {v0, v2, v2, p1, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method public static getCurrentSystemBarStatus(Landroid/content/Context;)Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$SystemBarStatus;
    .locals 0

    .line 171
    sget-object p0, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$SystemBarStatus;->REGION_OVERLAID:Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$SystemBarStatus;

    return-object p0
.end method

.method public static getNavigationBarMargin(Landroid/content/Context;)I
    .locals 4

    .line 175
    sget-object v0, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$1;->$SwitchMap$com$sonymobile$cinemapro$view$LayoutDependencyResolver$SystemBarStatus:[I

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver;->getCurrentSystemBarStatus(Landroid/content/Context;)Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$SystemBarStatus;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$SystemBarStatus;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 181
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "navigation_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 184
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    .line 186
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f07020f

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    .line 189
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "getNavigationBarMargin(): Unknown navigation bar status"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static getSurfaceViewRect(Landroid/content/Context;FLcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;)Landroid/graphics/Rect;
    .locals 6

    .line 100
    invoke-static {}, Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;->getInstance()Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;

    move-result-object v0

    .line 101
    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver;->getViewFinderSize(Landroid/content/Context;)Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;->getRectAccordingToLayoutOrientation(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v0

    .line 102
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    .line 103
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    cmpl-float v1, p1, v1

    const v2, 0x7f070210

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3c23d70a    # 0.01f

    const/4 v5, 0x0

    if-lez v1, :cond_2

    .line 107
    sget-object v1, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;->EIGHTEEN_NINE:Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;

    if-ne p2, v1, :cond_0

    const/high16 p2, 0x3f100000    # 0.5625f

    sub-float p2, p1, p2

    .line 108
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpg-float p2, p2, v4

    if-gez p2, :cond_0

    .line 110
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p2

    .line 111
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Lcom/sonyericsson/cameracommon/utility/ResourceUtil;->getDimensionPixelSize(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    sub-int/2addr p2, p0

    .line 114
    new-instance p0, Landroid/graphics/Rect;

    int-to-float v0, p2

    mul-float/2addr v0, p1

    float-to-int p1, v0

    invoke-direct {p0, v5, v5, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0

    :cond_0
    sub-float p0, p1, v3

    .line 120
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, v4

    if-gez p0, :cond_1

    .line 123
    new-instance p0, Landroid/graphics/Rect;

    .line 125
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p1

    div-int/lit8 p1, p1, 0x3

    .line 126
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p2

    .line 127
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    div-int/lit8 v0, v0, 0x3

    invoke-direct {p0, v5, p1, p2, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0

    .line 129
    :cond_1
    new-instance p0, Landroid/graphics/Rect;

    .line 132
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p2

    .line 133
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, p1

    float-to-int p1, v0

    invoke-direct {p0, v5, v5, p2, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0

    .line 139
    :cond_2
    sget-object v1, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;->EIGHTEEN_NINE:Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;

    if-ne p2, v1, :cond_3

    const p2, 0x3fe38e39

    sub-float p2, p1, p2

    .line 140
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpg-float p2, p2, v4

    if-gez p2, :cond_3

    .line 142
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p2

    .line 143
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 142
    invoke-static {p0, v0, v2}, Lcom/sonyericsson/cameracommon/utility/ResourceUtil;->getDimensionPixelSize(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    sub-int/2addr p2, p0

    .line 145
    new-instance p0, Landroid/graphics/Rect;

    int-to-float v0, p2

    div-float/2addr v0, p1

    float-to-int p1, v0

    invoke-direct {p0, v5, v5, p2, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0

    :cond_3
    sub-float p0, p1, v3

    .line 151
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, v4

    if-gez p0, :cond_4

    .line 154
    new-instance p0, Landroid/graphics/Rect;

    .line 155
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p1

    div-int/lit8 p1, p1, 0x3

    .line 157
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p2

    mul-int/lit8 p2, p2, 0x4

    div-int/lit8 p2, p2, 0x3

    .line 158
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-direct {p0, p1, v5, p2, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0

    .line 160
    :cond_4
    new-instance p0, Landroid/graphics/Rect;

    .line 163
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p2

    int-to-float p2, p2

    mul-float/2addr p2, p1

    float-to-int p1, p2

    .line 164
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p2

    invoke-direct {p0, v5, v5, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0
.end method

.method public static getViewFinderSize(Landroid/content/Context;)Landroid/graphics/Rect;
    .locals 3

    .line 68
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 69
    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 73
    iget p0, v0, Landroid/graphics/Point;->x:I

    iget v1, v0, Landroid/graphics/Point;->y:I

    invoke-static {p0, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-float p0, p0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr p0, v1

    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v2, v0, Landroid/graphics/Point;->y:I

    .line 74
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p0, v1

    .line 77
    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver;->cropWithAspectRatio(Landroid/graphics/Point;F)Landroid/graphics/Rect;

    move-result-object p0

    return-object p0
.end method

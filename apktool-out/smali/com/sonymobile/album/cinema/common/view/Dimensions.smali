.class public Lcom/sonymobile/album/cinema/common/view/Dimensions;
.super Ljava/lang/Object;
.source "Dimensions.java"


# static fields
.field private static sDensity:F


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dp(F)I
    .locals 1

    .line 41
    sget v0, Lcom/sonymobile/album/cinema/common/view/Dimensions;->sDensity:F

    mul-float/2addr p0, v0

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/view/Dimensions;->px(F)I

    move-result p0

    return p0
.end method

.method public static initialize(Landroid/content/Context;)V
    .locals 0

    .line 21
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 22
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 23
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    sput p0, Lcom/sonymobile/album/cinema/common/view/Dimensions;->sDensity:F

    return-void
.end method

.method public static px(F)I
    .locals 2

    float-to-double v0, p0

    .line 31
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p0, v0

    return p0
.end method

.method public static pxOffset(F)I
    .locals 2

    float-to-double v0, p0

    .line 36
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int p0, v0

    return p0
.end method

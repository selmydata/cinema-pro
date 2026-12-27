.class public final enum Lcom/sonyericsson/album/common/util/DeviceType;
.super Ljava/lang/Enum;
.source "DeviceType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/album/common/util/DeviceType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/album/common/util/DeviceType;

.field private static final BASE_DPI:I = 0xa0

.field private static final DP_TABLET_7_INCH:I = 0x258

.field public static final enum PHONE:Lcom/sonyericsson/album/common/util/DeviceType;

.field public static final enum TABLET:Lcom/sonyericsson/album/common/util/DeviceType;


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/album/common/util/DeviceType;
    .locals 2

    .line 17
    sget-object v0, Lcom/sonyericsson/album/common/util/DeviceType;->PHONE:Lcom/sonyericsson/album/common/util/DeviceType;

    sget-object v1, Lcom/sonyericsson/album/common/util/DeviceType;->TABLET:Lcom/sonyericsson/album/common/util/DeviceType;

    filled-new-array {v0, v1}, [Lcom/sonyericsson/album/common/util/DeviceType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 22
    new-instance v0, Lcom/sonyericsson/album/common/util/DeviceType;

    const-string v1, "PHONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonyericsson/album/common/util/DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonyericsson/album/common/util/DeviceType;->PHONE:Lcom/sonyericsson/album/common/util/DeviceType;

    .line 26
    new-instance v0, Lcom/sonyericsson/album/common/util/DeviceType;

    const-string v1, "TABLET"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonyericsson/album/common/util/DeviceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonyericsson/album/common/util/DeviceType;->TABLET:Lcom/sonyericsson/album/common/util/DeviceType;

    .line 17
    invoke-static {}, Lcom/sonyericsson/album/common/util/DeviceType;->$values()[Lcom/sonyericsson/album/common/util/DeviceType;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/album/common/util/DeviceType;->$VALUES:[Lcom/sonyericsson/album/common/util/DeviceType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static fromConfiguration(Landroid/content/res/Configuration;)Lcom/sonyericsson/album/common/util/DeviceType;
    .locals 1

    .line 46
    iget p0, p0, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    const/16 v0, 0x258

    if-lt p0, v0, :cond_0

    .line 47
    sget-object p0, Lcom/sonyericsson/album/common/util/DeviceType;->TABLET:Lcom/sonyericsson/album/common/util/DeviceType;

    return-object p0

    .line 49
    :cond_0
    sget-object p0, Lcom/sonyericsson/album/common/util/DeviceType;->PHONE:Lcom/sonyericsson/album/common/util/DeviceType;

    return-object p0
.end method

.method public static isTablet(Landroid/view/WindowManager;Landroid/content/Context;)Z
    .locals 1

    .line 58
    invoke-interface {p0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    .line 59
    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    .line 60
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->densityDpi:I

    int-to-float p1, p1

    const/high16 v0, 0x43200000    # 160.0f

    div-float/2addr p1, v0

    .line 62
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, p1

    float-to-int p0, p0

    const/16 p1, 0x258

    if-lt p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/album/common/util/DeviceType;
    .locals 1

    .line 17
    const-class v0, Lcom/sonyericsson/album/common/util/DeviceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/album/common/util/DeviceType;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/album/common/util/DeviceType;
    .locals 1

    .line 17
    sget-object v0, Lcom/sonyericsson/album/common/util/DeviceType;->$VALUES:[Lcom/sonyericsson/album/common/util/DeviceType;

    invoke-virtual {v0}, [Lcom/sonyericsson/album/common/util/DeviceType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/album/common/util/DeviceType;

    return-object v0
.end method

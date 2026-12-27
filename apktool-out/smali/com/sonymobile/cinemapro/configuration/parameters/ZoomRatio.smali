.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;
.super Ljava/lang/Enum;
.source "ZoomRatio.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingFloatValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingFloatValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;

.field public static final enum DUMMY_VALUE:Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;

.field private static final INITIAL_ZOOM_RATIO:F = 1.0f


# instance fields
.field private final mIconId:I

.field private final mTextId:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;
    .locals 1

    .line 12
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;->DUMMY_VALUE:Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;

    filled-new-array {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 14
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;

    const/4 v1, 0x0

    const/4 v2, -0x1

    const-string v3, "DUMMY_VALUE"

    invoke-direct {v0, v3, v1, v2, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;->DUMMY_VALUE:Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;

    .line 12
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 29
    iput p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;->mIconId:I

    .line 30
    iput p4, p0, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;->mTextId:I

    return-void
.end method

.method public static getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;
    .locals 1

    .line 94
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;->DUMMY_VALUE:Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;

    return-object v0
.end method

.method public static getOptions()[Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;
    .locals 1

    .line 54
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;

    move-result-object v0

    return-object v0
.end method

.method public static isOpticalZoomSupported()Z
    .locals 6

    .line 81
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 82
    invoke-static {v4}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->isCapturingModeSupported(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 86
    :cond_0
    invoke-static {v4}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v4

    invoke-static {v4}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isOpticalZoomSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;
    .locals 1

    .line 12
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;
    .locals 1

    .line 12
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 40
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;)V

    return-void
.end method

.method public getIconId()I
    .locals 0

    .line 64
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;->mIconId:I

    return p0
.end method

.method public getInitialFloatValue()F
    .locals 0

    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 45
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ZOOM_RATIO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 59
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTextId()I
    .locals 0

    .line 69
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;->mTextId:I

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 74
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

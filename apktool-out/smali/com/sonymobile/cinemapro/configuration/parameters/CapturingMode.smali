.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;
.super Ljava/lang/Enum;
.source "CapturingMode.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

.field public static final enum LENS_MODE_1:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

.field public static final enum LENS_MODE_2:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

.field public static final enum LENS_MODE_3:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

.field public static final enum LENS_MODE_4:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

.field public static final TAG:Ljava/lang/String; = "CapturingMode"

.field private static final sParameterTextId:I = -0x1


# instance fields
.field private final mIconId:I

.field private final mTextId:I

.field private final mType:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;
    .locals 4

    .line 24
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->LENS_MODE_1:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->LENS_MODE_2:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->LENS_MODE_3:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->LENS_MODE_4:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    filled-new-array {v0, v1, v2, v3}, [Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 25
    new-instance v6, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    const/4 v4, -0x1

    const/4 v5, 0x2

    const-string v1, "LENS_MODE_1"

    const/4 v2, 0x0

    const/4 v3, -0x1

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;-><init>(Ljava/lang/String;IIII)V

    sput-object v6, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->LENS_MODE_1:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 30
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    const/4 v11, -0x1

    const/4 v12, 0x2

    const-string v8, "LENS_MODE_2"

    const/4 v9, 0x1

    const/4 v10, -0x1

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;-><init>(Ljava/lang/String;IIII)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->LENS_MODE_2:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 35
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    const/4 v5, -0x1

    const/4 v6, 0x2

    const-string v2, "LENS_MODE_3"

    const/4 v3, 0x2

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;-><init>(Ljava/lang/String;IIII)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->LENS_MODE_3:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 40
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    const-string v8, "LENS_MODE_4"

    const/4 v9, 0x3

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;-><init>(Ljava/lang/String;IIII)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->LENS_MODE_4:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 24
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIII)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III)V"
        }
    .end annotation

    .line 65
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 66
    iput p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->mIconId:I

    .line 67
    iput p4, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->mTextId:I

    .line 68
    iput p5, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->mType:I

    return-void
.end method

.method public static getValidOptions()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
            ">;"
        }
    .end annotation

    .line 132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 134
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->LENS_MODE_1:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isCameraIdSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 135
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    :cond_0
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->LENS_MODE_2:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isCameraIdSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 138
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 140
    :cond_1
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->LENS_MODE_3:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isCameraIdSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 141
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 143
    :cond_2
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->LENS_MODE_4:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isCameraIdSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 144
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;
    .locals 1

    .line 24
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;
    .locals 1

    .line 24
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 76
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    return-void
.end method

.method public getIconId()I
    .locals 0

    .line 94
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->mIconId:I

    return p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 84
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 123
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTextId()I
    .locals 0

    .line 104
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->mTextId:I

    return p0
.end method

.method public getType()I
    .locals 0

    .line 118
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->mType:I

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 114
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isVideo()Z
    .locals 1

    .line 151
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->mType:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

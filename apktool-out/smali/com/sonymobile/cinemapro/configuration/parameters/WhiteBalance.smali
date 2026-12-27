.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;
.super Ljava/lang/Enum;
.source "WhiteBalance.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingStringValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingStringValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

.field public static final AB_FLOAT_ONE_STEP_VALUE:F = 0.5f

.field public static final AB_VALUE_ARRAY_NUMBER:I = 0x0

.field public static final enum AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

.field public static final enum CLOUDY_DAYLIGHT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

.field public static final enum CUSTOM:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

.field public static final enum CUSTOM2:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

.field public static final enum CUSTOM3:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

.field public static final enum DAYLIGHT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

.field public static final DEFAULT_CUSTOM_GM:F = 0.0f

.field public static final DEFAULT_TEMPERATURE:F = 5500.0f

.field private static final DELIMITER:Ljava/lang/String; = ","

.field public static final enum FLUORESCENT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

.field public static final GM_FLOAT_ONE_STEP_VALUE:F = 0.25f

.field public static final GM_VALUE_ARRAY_NUMBER:I = 0x1

.field public static final enum INCANDESCENT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

.field public static final INITIAL_AB_GM_VALUE:[F

.field public static final INITIAL_TEMPERATURE_WB_RATIO:[I

.field public static final INITIAL_WB_RATIO:[I

.field public static final enum SHADE:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

.field public static final TAG:Ljava/lang/String; = "WhiteBalance"

.field public static final enum TEMPERATURE1:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

.field public static final enum TEMPERATURE2:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

.field public static final enum TEMPERATURE3:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

.field public static final TEMPERATURE_INTERVAL:F = 100.0f

.field private static final sParameterTextId:I = -0x1

.field private static final sPresetTable:[Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

.field private static final sTemperatureTable:[Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;


# instance fields
.field private final mIconId:I

.field private final mTabIconId:I

.field private final mTextId:I

.field private final mValue:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;
    .locals 12

    .line 31
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INCANDESCENT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->FLUORESCENT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->DAYLIGHT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->CLOUDY_DAYLIGHT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    sget-object v5, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->SHADE:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->TEMPERATURE1:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    sget-object v7, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->TEMPERATURE2:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    sget-object v8, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->TEMPERATURE3:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->CUSTOM:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    sget-object v10, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->CUSTOM2:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    sget-object v11, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->CUSTOM3:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    filled-new-array/range {v0 .. v11}, [Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 33

    .line 32
    new-instance v9, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    const-string v5, "auto"

    const/4 v6, -0x1

    const-string v1, "AUTO"

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, -0x1

    move-object v0, v9

    invoke-direct/range {v0 .. v6}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;-><init>(Ljava/lang/String;IIILjava/lang/String;I)V

    sput-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 37
    new-instance v4, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    const-string v15, "incandescent"

    const/16 v16, -0x1

    const-string v11, "INCANDESCENT"

    const/4 v12, 0x1

    const/4 v13, -0x1

    const/4 v14, -0x1

    move-object v10, v4

    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;-><init>(Ljava/lang/String;IIILjava/lang/String;I)V

    sput-object v4, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INCANDESCENT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 42
    new-instance v3, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    const-string v22, "fluorescent"

    const/16 v23, -0x1

    const-string v18, "FLUORESCENT"

    const/16 v19, 0x2

    const/16 v20, -0x1

    const/16 v21, -0x1

    move-object/from16 v17, v3

    invoke-direct/range {v17 .. v23}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;-><init>(Ljava/lang/String;IIILjava/lang/String;I)V

    sput-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->FLUORESCENT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 47
    new-instance v2, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    const-string v15, "daylight"

    const-string v11, "DAYLIGHT"

    const/4 v12, 0x3

    move-object v10, v2

    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;-><init>(Ljava/lang/String;IIILjava/lang/String;I)V

    sput-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->DAYLIGHT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 52
    new-instance v1, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    const-string v22, "cloudy-daylight"

    const-string v18, "CLOUDY_DAYLIGHT"

    const/16 v19, 0x4

    move-object/from16 v17, v1

    invoke-direct/range {v17 .. v23}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;-><init>(Ljava/lang/String;IIILjava/lang/String;I)V

    sput-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->CLOUDY_DAYLIGHT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 57
    new-instance v5, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    const-string v15, "shade"

    const-string v11, "SHADE"

    const/4 v12, 0x5

    move-object v10, v5

    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;-><init>(Ljava/lang/String;IIILjava/lang/String;I)V

    sput-object v5, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->SHADE:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 62
    new-instance v10, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    const-string v22, "temperature1"

    const-string v18, "TEMPERATURE1"

    const/16 v19, 0x6

    move-object/from16 v17, v10

    invoke-direct/range {v17 .. v23}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;-><init>(Ljava/lang/String;IIILjava/lang/String;I)V

    sput-object v10, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->TEMPERATURE1:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 67
    new-instance v18, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    const-string v16, "temperature2"

    const/16 v17, -0x1

    const-string v12, "TEMPERATURE2"

    const/4 v13, 0x7

    const/4 v15, -0x1

    move-object/from16 v11, v18

    invoke-direct/range {v11 .. v17}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;-><init>(Ljava/lang/String;IIILjava/lang/String;I)V

    sput-object v18, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->TEMPERATURE2:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 72
    new-instance v11, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    const-string v24, "temperature3"

    const/16 v25, -0x1

    const-string v20, "TEMPERATURE3"

    const/16 v21, 0x8

    const/16 v22, -0x1

    move-object/from16 v19, v11

    invoke-direct/range {v19 .. v25}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;-><init>(Ljava/lang/String;IIILjava/lang/String;I)V

    sput-object v11, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->TEMPERATURE3:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 77
    new-instance v12, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    const-string v31, "custom1"

    const/16 v32, -0x1

    const-string v27, "CUSTOM"

    const/16 v28, 0x9

    const/16 v29, -0x1

    const/16 v30, -0x1

    move-object/from16 v26, v12

    invoke-direct/range {v26 .. v32}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;-><init>(Ljava/lang/String;IIILjava/lang/String;I)V

    sput-object v12, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->CUSTOM:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 82
    new-instance v13, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    const-string v24, "custom2"

    const-string v20, "CUSTOM2"

    const/16 v21, 0xa

    move-object/from16 v19, v13

    invoke-direct/range {v19 .. v25}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;-><init>(Ljava/lang/String;IIILjava/lang/String;I)V

    sput-object v13, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->CUSTOM2:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 87
    new-instance v14, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    const-string v31, "custom3"

    const-string v27, "CUSTOM3"

    const/16 v28, 0xb

    move-object/from16 v26, v14

    invoke-direct/range {v26 .. v32}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;-><init>(Ljava/lang/String;IIILjava/lang/String;I)V

    sput-object v14, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->CUSTOM3:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 31
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    const/4 v0, 0x0

    .line 113
    filled-new-array {v0, v0}, [I

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INITIAL_WB_RATIO:[I

    const/16 v0, 0x2ea0

    const/16 v6, 0x6028

    .line 115
    filled-new-array {v0, v6}, [I

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INITIAL_TEMPERATURE_WB_RATIO:[I

    const/4 v0, 0x2

    .line 118
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INITIAL_AB_GM_VALUE:[F

    move-object v0, v9

    move-object v6, v12

    move-object v7, v13

    move-object v8, v14

    .line 136
    filled-new-array/range {v0 .. v8}, [Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->sPresetTable:[Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    move-object v0, v9

    move-object v1, v10

    move-object/from16 v2, v18

    move-object v3, v11

    move-object v4, v12

    move-object v5, v13

    move-object v6, v14

    .line 148
    filled-new-array/range {v0 .. v6}, [Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->sTemperatureTable:[Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method private constructor <init>(Ljava/lang/String;IIILjava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 165
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 166
    iput p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->mIconId:I

    .line 167
    iput p4, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->mTextId:I

    .line 168
    iput-object p5, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->mValue:Ljava/lang/String;

    .line 169
    iput p6, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->mTabIconId:I

    return-void
.end method

.method public static constrainCustomGmFloatValue(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;F)F
    .locals 3

    .line 345
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getAwbColorCompensationGmFloat(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 346
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getAwbColorCompensationGmFloat(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;

    move-result-object p0

    invoke-virtual {p0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    div-float/2addr p0, v1

    const/high16 v1, 0x3e000000    # 0.125f

    sub-float v2, v0, v1

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_0

    return v0

    :cond_0
    add-float v0, p0, v1

    cmpg-float v0, p1, v0

    if-gez v0, :cond_1

    return p0

    :cond_1
    const/high16 p0, 0x3e800000    # 0.25f

    rem-float v0, p1, p0

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-nez v0, :cond_2

    return p1

    :cond_2
    cmpl-float v0, p1, v2

    if-ltz v0, :cond_3

    add-float/2addr p1, v1

    goto :goto_0

    :cond_3
    sub-float/2addr p1, v1

    const v0, 0x38d1b717    # 1.0E-4f

    add-float/2addr p1, v0

    :goto_0
    div-float/2addr p1, p0

    float-to-int p1, p1

    int-to-float p1, p1

    mul-float/2addr p1, p0

    return p1
.end method

.method public static convertAbGmValuesToAbValue(Ljava/lang/String;)F
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 304
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INITIAL_AB_GM_VALUE:[F

    aget p0, p0, v0

    return p0

    .line 306
    :cond_0
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    .line 307
    const-class v2, [F

    invoke-virtual {v1, p0, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [F

    .line 308
    aget p0, p0, v0

    return p0
.end method

.method public static convertAbGmValuesToGmValue(Ljava/lang/String;)F
    .locals 3

    const/4 v0, 0x1

    if-nez p0, :cond_0

    .line 319
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INITIAL_AB_GM_VALUE:[F

    aget p0, p0, v0

    return p0

    .line 321
    :cond_0
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    .line 322
    const-class v2, [F

    invoke-virtual {v1, p0, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [F

    .line 323
    aget p0, p0, v0

    return p0
.end method

.method public static convertAbToProgress(FZ)I
    .locals 0

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f000000    # 0.5f

    div-float/2addr p0, p1

    float-to-int p0, p0

    return p0

    :cond_0
    float-to-int p0, p0

    return p0
.end method

.method public static convertGmToProgress(FZ)I
    .locals 0

    if-eqz p1, :cond_0

    const/high16 p1, 0x3e800000    # 0.25f

    div-float/2addr p0, p1

    float-to-int p0, p0

    return p0

    :cond_0
    float-to-int p0, p0

    return p0
.end method

.method public static convertProgressToAb(IZ)F
    .locals 0

    if-eqz p1, :cond_0

    int-to-float p0, p0

    const/high16 p1, 0x3f000000    # 0.5f

    mul-float/2addr p0, p1

    return p0

    :cond_0
    int-to-float p0, p0

    return p0
.end method

.method public static convertProgressToGm(IZ)F
    .locals 0

    if-eqz p1, :cond_0

    int-to-float p0, p0

    const/high16 p1, 0x3e800000    # 0.25f

    mul-float/2addr p0, p1

    return p0

    :cond_0
    int-to-float p0, p0

    return p0
.end method

.method public static getDefaultExtensionValue()Ljava/lang/String;
    .locals 10

    .line 492
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 493
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 494
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 495
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 496
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v5, :cond_4

    aget-object v7, v4, v6

    .line 497
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INITIAL_AB_GM_VALUE:[F

    invoke-static {v9}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 498
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->isWhiteBalanceCustom()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 500
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v8

    invoke-static {v8}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v8

    .line 499
    invoke-static {v8}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isAwbAbGmCompensationFloatSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 501
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INITIAL_TEMPERATURE_WB_RATIO:[I

    invoke-virtual {v1, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 503
    :cond_0
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INITIAL_WB_RATIO:[I

    invoke-virtual {v1, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 505
    :goto_1
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    invoke-virtual {v3, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 507
    :cond_1
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->isWhiteBalanceCustom()Z

    move-result v8

    if-nez v8, :cond_2

    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->isWhiteBalanceTemperature()Z

    move-result v8

    if-eqz v8, :cond_3

    .line 508
    :cond_2
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v7

    const v8, 0x45abe000    # 5500.0f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-virtual {v2, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 511
    :cond_4
    new-instance v4, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    invoke-direct {v4, v1, v0, v2, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;-><init>(Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;)V

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->serialize()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;)Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;
    .locals 1

    .line 283
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    if-ne p1, v0, :cond_0

    .line 284
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    return-object p0

    .line 287
    :cond_0
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    .line 286
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getCameraCapability(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    .line 287
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 288
    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->DAYLIGHT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return-object p1

    .line 293
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    return-object p0
.end method

.method public static getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;
    .locals 8

    .line 227
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 228
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 230
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    .line 229
    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getCameraCapability(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object v1

    iget-object v1, v1, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    .line 230
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 232
    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    if-ne p1, v3, :cond_0

    .line 233
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    .line 232
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isWbTemperatureSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 234
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->sTemperatureTable:[Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    goto :goto_0

    .line 236
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->sPresetTable:[Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 238
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 239
    array-length p1, p0

    move v3, v2

    :goto_1
    if-ge v3, p1, :cond_4

    aget-object v4, p0, v3

    .line 240
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 241
    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 242
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 249
    :cond_3
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 251
    :cond_4
    new-array p0, v2, [Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    return-object p0
.end method

.method public static getTemperatureContentDescriptionText(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;FI)Ljava/lang/String;
    .locals 0

    .line 378
    invoke-static {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getTemperatureText(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;FI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getTemperatureDisplayText(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;FI)Ljava/lang/String;
    .locals 0

    .line 368
    invoke-static {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getTemperatureText(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;FI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getTemperatureText(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;FI)Ljava/lang/String;
    .locals 4

    if-nez p0, :cond_0

    .line 400
    const-string p0, ""

    return-object p0

    .line 404
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 406
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedWbTemperatureRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    .line 407
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedWbTemperatureRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    const/high16 v2, 0x42480000    # 50.0f

    sub-float v3, p1, v2

    cmpg-float v3, p2, v3

    if-gez v3, :cond_1

    .line 409
    const-string p2, "<"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move p2, p1

    goto :goto_0

    :cond_1
    add-float p1, v1, v2

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_2

    .line 412
    const-string p1, ">"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move p2, v1

    goto :goto_0

    :cond_2
    const/high16 p1, 0x42c80000    # 100.0f

    rem-float v1, p2, p1

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    add-float/2addr p2, v2

    div-float/2addr p2, p1

    float-to-int p2, p2

    int-to-float p2, p2

    mul-float/2addr p2, p1

    .line 421
    :goto_0
    invoke-virtual {p0, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "%d"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    float-to-int p1, p2

    .line 422
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p3, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 423
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 426
    :cond_4
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p3, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 427
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;
    .locals 1

    .line 31
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;
    .locals 1

    .line 31
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 179
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;)V

    return-void
.end method

.method public getIconId()I
    .locals 0

    .line 197
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->mIconId:I

    return p0
.end method

.method public getInitialStringValue()Ljava/lang/String;
    .locals 0

    .line 516
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getDefaultExtensionValue()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 187
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 264
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTabIconId()I
    .locals 0

    .line 273
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->mTabIconId:I

    return p0
.end method

.method public getTextId()I
    .locals 0

    .line 207
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->mTextId:I

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 217
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->mValue:Ljava/lang/String;

    return-object p0
.end method

.method public isWhiteBalanceCustom()Z
    .locals 1

    .line 255
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->CUSTOM:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->CUSTOM2:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->CUSTOM3:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public isWhiteBalanceTemperature()Z
    .locals 1

    .line 259
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->TEMPERATURE1:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->TEMPERATURE2:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->TEMPERATURE3:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

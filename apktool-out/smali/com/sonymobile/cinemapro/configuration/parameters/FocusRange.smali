.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;
.super Ljava/lang/Enum;
.source "FocusRange.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingIntValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingIntValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

.field public static final enum AF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

.field public static final enum DEFAULT:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

.field public static final DIVISOR_FOR_SIDE_OF_TOUCH_AUTO_FOCUS_AREA:I = 0x6

.field private static final INITIAL_FOCUS_RANGE:I

.field public static final enum MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

.field public static final NUMBER_OF_DIVISION_FOR_THE_WHOLE_RANGE:I = 0x3e7

.field public static final RATIO_OF_THE_RANGE_FROM_1M_TO_INFINITY:I = 0x1

.field public static final RATIO_OF_THE_RANGE_FROM_MACRO_TO_1M:I = 0x2


# instance fields
.field private final mIconId:I

.field private final mTextId:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;
    .locals 3

    .line 13
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->AF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->DEFAULT:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    filled-new-array {v0, v1, v2}, [Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 14
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    const-string v1, "AF"

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-direct {v0, v1, v2, v3, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->AF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    .line 18
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    const-string v1, "MF"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v3, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    .line 23
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    const-string v1, "DEFAULT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v3, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->DEFAULT:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    .line 13
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    .line 40
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->getThreshold()F

    move-result v0

    float-to-int v0, v0

    sput v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->INITIAL_FOCUS_RANGE:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 54
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 55
    iput p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->mIconId:I

    .line 56
    iput p4, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->mTextId:I

    return-void
.end method

.method public static calculateFocusRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;I)F
    .locals 4

    .line 107
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getCameraCapability(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    .line 108
    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MACRO_FOCUS_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    .line 109
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraParameters;->MANUAL_FOCUS_INFINITY:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 110
    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraParameters;->MANUAL_FOCUS_1M:Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    int-to-float p1, p1

    .line 114
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->getThreshold()F

    move-result v2

    const/4 v3, 0x0

    cmpg-float v3, v3, p1

    if-gtz v3, :cond_0

    cmpg-float v3, p1, v2

    if-gez v3, :cond_0

    sub-float/2addr v1, v0

    .line 119
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    div-float/2addr p0, v2

    mul-float/2addr p0, p1

    add-float/2addr v0, p0

    goto :goto_0

    :cond_0
    cmpg-float v0, v2, p1

    if-gtz v0, :cond_1

    const v0, 0x4479c000    # 999.0f

    cmpg-float v3, p1, v0

    if-gtz v3, :cond_1

    sub-float p0, v1, p0

    .line 122
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    sub-float/2addr v0, v2

    div-float/2addr p0, v0

    sub-float/2addr p1, v2

    mul-float/2addr p0, p1

    add-float v0, v1, p0

    goto :goto_0

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_0
    return v0
.end method

.method public static getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;
    .locals 1

    .line 183
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    return-object v0
.end method

.method public static getFocusRangeKnobPosition(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;F)F
    .locals 5

    .line 147
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getCameraCapability(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    .line 148
    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MACRO_FOCUS_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    .line 149
    invoke-static {p1, p0}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    const v1, 0x4479c000    # 999.0f

    if-lez v0, :cond_0

    return v1

    .line 153
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraParameters;->MANUAL_FOCUS_INFINITY:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 154
    sget-object v2, Lcom/sonymobile/cinemapro/device/CameraParameters;->MANUAL_FOCUS_1M:Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    .line 156
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->getThreshold()F

    move-result v3

    sub-float p0, v2, p0

    .line 157
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    sub-float v4, v1, v3

    div-float/2addr p0, v4

    sub-float v4, p1, v2

    div-float/2addr v4, p0

    add-float/2addr v4, v3

    cmpg-float p0, v3, v4

    if-gtz p0, :cond_1

    cmpg-float p0, v4, v1

    if-gtz p0, :cond_1

    return v4

    :cond_1
    sub-float/2addr v2, v0

    .line 162
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result p0

    div-float/2addr p0, v3

    sub-float/2addr p1, v0

    div-float/2addr p1, p0

    const/4 p0, 0x0

    cmpg-float p0, p0, p1

    if-gtz p0, :cond_2

    cmpg-float p0, p1, v3

    if-gez p0, :cond_2

    return p1

    :cond_2
    return v3
.end method

.method public static getOptions(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)[Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;
    .locals 1

    .line 171
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 172
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isManualFocusSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 173
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    .line 175
    new-array p0, p0, [Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    return-object p0

    .line 178
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->DEFAULT:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    filled-new-array {p0}, [Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    move-result-object p0

    return-object p0
.end method

.method public static getThreshold()F
    .locals 1

    const v0, 0x43a68000    # 333.0f

    return v0
.end method

.method public static isInRange(I)Z
    .locals 1

    int-to-float p0, p0

    const/4 v0, 0x0

    .line 135
    invoke-static {p0, v0}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-ltz v0, :cond_0

    const v0, 0x4479c000    # 999.0f

    .line 136
    invoke-static {v0, p0}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;
    .locals 1

    .line 13
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;
    .locals 1

    .line 13
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 61
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;)V

    return-void
.end method

.method public getIconId()I
    .locals 0

    .line 66
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->mIconId:I

    return p0
.end method

.method public getInitialIntValue()I
    .locals 0

    .line 96
    sget p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->INITIAL_FOCUS_RANGE:I

    return p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 71
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 81
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTextId()I
    .locals 0

    .line 86
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->mTextId:I

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 91
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

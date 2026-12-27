.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/Iris;
.super Ljava/lang/Enum;
.source "Iris.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Iris;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

.field private static final APERTURE_COMPARE_THRESHOLD:F = 0.05f

.field public static final enum F_1_6:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

.field public static final enum F_1_7:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

.field public static final enum F_2_0:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

.field public static final enum F_2_2:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

.field public static final enum F_2_3:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

.field public static final enum F_2_4:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

.field public static final enum F_2_8:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

.field public static final enum F_4_0:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

.field private static final sParameterTextId:I = -0x1


# instance fields
.field private final mConfigApertureValue:F

.field private final mIconId:I

.field private final mTextId:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/Iris;
    .locals 8

    .line 22
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_1_6:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_1_7:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_2_0:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_2_2:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_2_3:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    sget-object v5, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_2_4:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_2_8:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    sget-object v7, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_4_0:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    filled-new-array/range {v0 .. v7}, [Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 23
    new-instance v6, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    const/4 v4, -0x1

    const v5, 0x3fcccccd    # 1.6f

    const-string v1, "F_1_6"

    const/4 v2, 0x0

    const/4 v3, -0x1

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;-><init>(Ljava/lang/String;IIIF)V

    sput-object v6, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_1_6:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    .line 27
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    const/4 v11, -0x1

    const v12, 0x3fd9999a    # 1.7f

    const-string v8, "F_1_7"

    const/4 v9, 0x1

    const/4 v10, -0x1

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;-><init>(Ljava/lang/String;IIIF)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_1_7:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    .line 31
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    const/4 v5, -0x1

    const/high16 v6, 0x40000000    # 2.0f

    const-string v2, "F_2_0"

    const/4 v3, 0x2

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;-><init>(Ljava/lang/String;IIIF)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_2_0:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    .line 35
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    const v12, 0x400ccccd    # 2.2f

    const-string v8, "F_2_2"

    const/4 v9, 0x3

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;-><init>(Ljava/lang/String;IIIF)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_2_2:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    .line 39
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    const v6, 0x40133333    # 2.3f

    const-string v2, "F_2_3"

    const/4 v3, 0x4

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;-><init>(Ljava/lang/String;IIIF)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_2_3:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    .line 43
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    const v12, 0x4019999a    # 2.4f

    const-string v8, "F_2_4"

    const/4 v9, 0x5

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;-><init>(Ljava/lang/String;IIIF)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_2_4:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    .line 47
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    const v6, 0x40333333    # 2.8f

    const-string v2, "F_2_8"

    const/4 v3, 0x6

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;-><init>(Ljava/lang/String;IIIF)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_2_8:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    .line 51
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    const/high16 v12, 0x40800000    # 4.0f

    const-string v8, "F_4_0"

    const/4 v9, 0x7

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;-><init>(Ljava/lang/String;IIIF)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_4_0:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    .line 22
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIIF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIF)V"
        }
    .end annotation

    .line 72
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 73
    iput p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->mIconId:I

    .line 74
    iput p4, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->mTextId:I

    .line 75
    iput p5, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->mConfigApertureValue:F

    return-void
.end method

.method public static getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/configuration/parameters/Iris;
    .locals 1

    .line 158
    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    move-result-object p0

    .line 159
    array-length v0, p0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 160
    aget-object p0, p0, v0

    return-object p0

    .line 162
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_2_0:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    return-object p0
.end method

.method public static getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/Iris;
    .locals 9

    .line 142
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 143
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getApertures(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/util/List;

    move-result-object p0

    const/4 v1, 0x0

    if-eqz p0, :cond_2

    .line 145
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    move-result-object v2

    array-length v3, v2

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    .line 146
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    .line 147
    iget v8, v5, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->mConfigApertureValue:F

    sub-float/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const v8, 0x3d4ccccd    # 0.05f

    cmpg-float v7, v7, v8

    if-gtz v7, :cond_0

    .line 149
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 154
    :cond_2
    new-array p0, v1, [Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/Iris;
    .locals 1

    .line 22
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/Iris;
    .locals 1

    .line 22
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 85
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/Iris;)V

    return-void
.end method

.method public getApertureValue(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)F
    .locals 4

    .line 132
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedApertures(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object p1

    .line 133
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    .line 134
    iget v2, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->mConfigApertureValue:F

    sub-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3d4ccccd    # 0.05f

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_0

    return v1

    .line 138
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    const/4 p0, 0x0

    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    goto :goto_0

    :cond_2
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->mConfigApertureValue:F

    :goto_0
    return p0
.end method

.method public getIconId()I
    .locals 0

    .line 103
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->mIconId:I

    return p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 93
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->IRIS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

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

    .line 113
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->mTextId:I

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 118
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

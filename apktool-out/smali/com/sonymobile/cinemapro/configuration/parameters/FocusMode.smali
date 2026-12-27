.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;
.super Ljava/lang/Enum;
.source "FocusMode.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

.field public static final enum FACE_DETECTION:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

.field public static final enum FIXED:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

.field public static final enum INFINITY:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

.field public static final enum OBJECT_TRACKING:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

.field public static final enum SINGLE:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

.field public static final TAG:Ljava/lang/String; = "FocusMode"

.field public static final enum TOUCH_FOCUS:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

.field private static final sParameterTextId:I = -0x1


# instance fields
.field private final mFocusArea:Ljava/lang/String;

.field private final mIconId:I

.field private final mSuccessSound:Z

.field private final mTextId:I

.field private mValue:Ljava/lang/String;

.field private mValueForVideo:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;
    .locals 6

    .line 28
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->SINGLE:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->FIXED:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->FACE_DETECTION:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->TOUCH_FOCUS:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->INFINITY:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    sget-object v5, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->OBJECT_TRACKING:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    filled-new-array/range {v0 .. v5}, [Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 19

    .line 29
    new-instance v9, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    const-string v7, "center"

    const/4 v8, 0x1

    const-string v1, "SINGLE"

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, -0x1

    const-string v5, "continuous-picture"

    const-string v6, "continuous-video"

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;-><init>(Ljava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sput-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->SINGLE:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    .line 36
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    const-string v17, "center"

    const/16 v18, 0x0

    const-string v11, "FIXED"

    const/4 v12, 0x1

    const/4 v13, -0x1

    const/4 v14, -0x1

    const-string v15, "fixed"

    const-string v16, "fixed"

    move-object v10, v0

    invoke-direct/range {v10 .. v18}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;-><init>(Ljava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->FIXED:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    .line 44
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    const-string v8, "center"

    const/4 v9, 0x1

    const-string v2, "FACE_DETECTION"

    const/4 v3, 0x2

    const/4 v5, -0x1

    const-string v6, "continuous-picture"

    const-string v7, "continuous-video"

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;-><init>(Ljava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->FACE_DETECTION:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    .line 51
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    const-string v17, "center"

    const/16 v18, 0x1

    const-string v11, "TOUCH_FOCUS"

    const/4 v12, 0x3

    const-string v15, "continuous-picture"

    const-string v16, "auto"

    move-object v10, v0

    invoke-direct/range {v10 .. v18}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;-><init>(Ljava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->TOUCH_FOCUS:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    .line 62
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    const-string v8, "center"

    const-string v2, "INFINITY"

    const/4 v3, 0x4

    const-string v6, "infinity"

    const-string v7, "infinity"

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;-><init>(Ljava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->INFINITY:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    .line 69
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    const-string v17, "center"

    const-string v11, "OBJECT_TRACKING"

    const/4 v12, 0x5

    const-string v15, "continuous-picture"

    const-string v16, "continuous-video"

    move-object v10, v0

    invoke-direct/range {v10 .. v18}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;-><init>(Ljava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->OBJECT_TRACKING:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    .line 28
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .line 112
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 113
    iput p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->mIconId:I

    .line 114
    iput p4, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->mTextId:I

    .line 115
    iput-object p5, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->mValue:Ljava/lang/String;

    .line 116
    iput-object p6, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->mValueForVideo:Ljava/lang/String;

    .line 117
    iput-object p7, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->mFocusArea:Ljava/lang/String;

    .line 118
    iput-boolean p8, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->mSuccessSound:Z

    return-void
.end method

.method public static getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;
    .locals 0

    .line 271
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isFocusSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 272
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->TOUCH_FOCUS:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    return-object p0

    .line 274
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->FIXED:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    return-object p0
.end method

.method private static getExpectedOptions([Ljava/lang/String;)[Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;
    .locals 6

    .line 249
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_1

    .line 251
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, p0, v3

    .line 252
    const-class v5, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    invoke-static {v5, v4}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 257
    :cond_0
    new-array p0, v2, [Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    return-object p0

    .line 255
    :cond_1
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    move-result-object p0

    return-object p0
.end method

.method public static getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;
    .locals 10

    .line 192
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 194
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_7

    .line 196
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    .line 195
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getCameraCapability(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    .line 197
    iget-object v1, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->FOCUS_MODE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 198
    iget-object v3, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->FOCUS_AREA:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 200
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8

    .line 202
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 203
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    move-result-object v5

    array-length v6, v5

    move v7, v2

    :goto_0
    if-ge v7, v6, :cond_1

    aget-object v8, v5, v7

    .line 204
    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->getValue()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v1, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 205
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 210
    :cond_1
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    move-object v0, v4

    goto :goto_2

    .line 213
    :cond_2
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    .line 214
    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->getFocusArea()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 215
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 221
    :cond_4
    :goto_2
    iget-object v1, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MAX_NUM_FACE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x1

    if-ge v1, v3, :cond_5

    .line 222
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->FACE_DETECTION:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->remove(Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;Ljava/util/List;)V

    .line 226
    :cond_5
    iget-object v1, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MAX_NUM_FOCUS_AREA:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ge v1, v3, :cond_6

    .line 227
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->TOUCH_FOCUS:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->remove(Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;Ljava/util/List;)V

    .line 231
    :cond_6
    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->OBJECT_TRACKING:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_8

    .line 232
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->OBJECT_TRACKING:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->remove(Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;Ljava/util/List;)V

    goto :goto_3

    .line 236
    :cond_7
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->TOUCH_FOCUS:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 239
    :cond_8
    :goto_3
    new-array p0, v2, [Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    return-object p0
.end method

.method private static remove(Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;",
            ">;)V"
        }
    .end annotation

    .line 243
    invoke-interface {p1, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 244
    invoke-interface {p1, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;
    .locals 1

    .line 28
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;
    .locals 1

    .line 28
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 128
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;)V

    return-void
.end method

.method public getFocusArea()Ljava/lang/String;
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->mFocusArea:Ljava/lang/String;

    return-object p0
.end method

.method public getIconId()I
    .locals 0

    .line 146
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->mIconId:I

    return p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 136
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 262
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTextId()I
    .locals 0

    .line 156
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->mTextId:I

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 166
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->mValue:Ljava/lang/String;

    return-object p0
.end method

.method public getValueForVideo()Ljava/lang/String;
    .locals 0

    .line 170
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->mValueForVideo:Ljava/lang/String;

    return-object p0
.end method

.method public isSuccessSound()Z
    .locals 0

    .line 188
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->mSuccessSound:Z

    return p0
.end method

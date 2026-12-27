.class public Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;
.super Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;
.source "WbExtensionData.java"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mAbGmValue:Ljava/util/HashMap;
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "AbGmValue"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mCustomGm:Ljava/util/HashMap;
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "CustomGm"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private mCustomRatio:Ljava/util/HashMap;
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "CustomRatio"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "[I>;"
        }
    .end annotation
.end field

.field private mTemperature:Ljava/util/HashMap;
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "Temperature"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 62
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData$1;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData$1;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 54
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;-><init>()V

    .line 55
    const-class v0, Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 56
    const-class v1, Ljava/lang/String;

    const-class v2, [I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Parcel;->readHashMap(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/HashMap;

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomRatio:Ljava/util/HashMap;

    .line 57
    const-class v1, Ljava/lang/String;

    const-class v2, Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Parcel;->readHashMap(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/HashMap;

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mAbGmValue:Ljava/util/HashMap;

    .line 58
    const-class v1, Ljava/lang/String;

    const-class v2, Ljava/lang/Float;

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Parcel;->readHashMap(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/HashMap;

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mTemperature:Ljava/util/HashMap;

    .line 59
    const-class v1, Ljava/lang/String;

    const-class v2, Ljava/lang/Float;

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Parcel;->readHashMap(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/HashMap;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomGm:Ljava/util/HashMap;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;)V
    .locals 3

    .line 46
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;-><init>()V

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomRatio:Ljava/util/HashMap;

    .line 48
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->CUSTOM:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;->getCustomRatio()[I

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    new-instance v0, Ljava/util/HashMap;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;->getAbGmValue()Ljava/util/HashMap;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mAbGmValue:Ljava/util/HashMap;

    .line 50
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mTemperature:Ljava/util/HashMap;

    .line 51
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomGm:Ljava/util/HashMap;

    return-void
.end method

.method constructor <init>(Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "[I>;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomRatio:Ljava/util/HashMap;

    .line 41
    iput-object p2, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mAbGmValue:Ljava/util/HashMap;

    .line 42
    iput-object p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mTemperature:Ljava/util/HashMap;

    .line 43
    iput-object p4, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomGm:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public getAbGmValue(Ljava/lang/String;)[F
    .locals 2

    .line 90
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mAbGmValue:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 91
    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertAbGmValuesToAbValue(Ljava/lang/String;)F

    move-result p1

    .line 92
    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertAbGmValuesToGmValue(Ljava/lang/String;)F

    move-result p0

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p0, v0, p1

    return-object v0
.end method

.method public getCustomGm(Ljava/lang/String;)F
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomGm:Ljava/util/HashMap;

    if-nez v0, :cond_0

    .line 171
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomGm:Ljava/util/HashMap;

    .line 173
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomGm:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    if-eqz p0, :cond_1

    .line 175
    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public getCustomRatio(Ljava/lang/String;)[I
    .locals 2

    .line 111
    iget-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomRatio:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    if-nez v0, :cond_1

    .line 114
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 113
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isWbTemperatureSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 115
    iget-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomRatio:Ljava/util/HashMap;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INITIAL_TEMPERATURE_WB_RATIO:[I

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 117
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomRatio:Ljava/util/HashMap;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INITIAL_WB_RATIO:[I

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomRatio:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    return-object p0
.end method

.method public getTemperature(Ljava/lang/String;)F
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mTemperature:Ljava/util/HashMap;

    if-nez v0, :cond_0

    .line 141
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mTemperature:Ljava/util/HashMap;

    .line 143
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mTemperature:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    if-eqz p0, :cond_1

    .line 145
    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0

    :cond_1
    const p0, 0x45abe000    # 5500.0f

    return p0
.end method

.method public setAbGmValue(Ljava/lang/String;[F)V
    .locals 0

    .line 102
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mAbGmValue:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setCustomGm(Ljava/lang/String;F)V
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomGm:Ljava/util/HashMap;

    if-nez v0, :cond_0

    .line 189
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomGm:Ljava/util/HashMap;

    .line 191
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomGm:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setCustomRatio(Ljava/lang/String;[I)V
    .locals 0

    .line 131
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomRatio:Ljava/util/HashMap;

    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setTemperature(Ljava/lang/String;F)V
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mTemperature:Ljava/util/HashMap;

    if-nez v0, :cond_0

    .line 159
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mTemperature:Ljava/util/HashMap;

    .line 161
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mTemperature:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 76
    iget-object p2, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomRatio:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    .line 77
    iget-object p2, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mAbGmValue:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    .line 78
    iget-object p2, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mTemperature:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    .line 79
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->mCustomGm:Ljava/util/HashMap;

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    return-void
.end method

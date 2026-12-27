.class public Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;
.super Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;
.source "WbModeExtensionData.java"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mWbModeWhiteBalance:Ljava/util/HashMap;
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "WbModeWhiteBalance"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;",
            "Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData$1;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData$1;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 27
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;-><init>()V

    .line 28
    const-class v0, Ljava/util/HashMap;

    .line 29
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    const-class v2, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 28
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Parcel;->readHashMap(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/HashMap;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;->mWbModeWhiteBalance:Ljava/util/HashMap;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method constructor <init>(Ljava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;",
            "Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;",
            ">;)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;->mWbModeWhiteBalance:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public getWhiteBalance(Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;)Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;->mWbModeWhiteBalance:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    return-object p0
.end method

.method public setWhiteBalance(Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;)V
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;->mWbModeWhiteBalance:Ljava/util/HashMap;

    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;->mWbModeWhiteBalance:Ljava/util/HashMap;

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    return-void
.end method

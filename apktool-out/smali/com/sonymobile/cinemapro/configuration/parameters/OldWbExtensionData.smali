.class public Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;
.super Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;
.source "OldWbExtensionData.java"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;",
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

.field private mCustomRatio:[I
    .annotation runtime Lcom/google/gson/annotations/Expose;
    .end annotation

    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "CustomRatio"
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData$1;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData$1;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 32
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;-><init>()V

    .line 33
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;->mCustomRatio:[I

    .line 34
    const-class v0, Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    const-class v2, Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Parcel;->readHashMap(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/HashMap;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;->mAbGmValue:Ljava/util/HashMap;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method constructor <init>([ILjava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;->mCustomRatio:[I

    .line 29
    iput-object p2, p0, Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;->mAbGmValue:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public getAbGmValue()Ljava/util/HashMap;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 70
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;->mAbGmValue:Ljava/util/HashMap;

    return-object p0
.end method

.method public getCustomRatio()[I
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;->mCustomRatio:[I

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 51
    iget-object p2, p0, Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;->mCustomRatio:[I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 52
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/OldWbExtensionData;->mAbGmValue:Ljava/util/HashMap;

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V

    return-void
.end method

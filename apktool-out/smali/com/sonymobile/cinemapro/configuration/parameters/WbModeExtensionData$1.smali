.class Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData$1;
.super Ljava/lang/Object;
.source "WbModeExtensionData.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;
    .locals 1

    .line 35
    new-instance p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;-><init>(Landroid/os/Parcel;Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 32
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData$1;->createFromParcel(Landroid/os/Parcel;)Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;
    .locals 0

    .line 40
    new-array p0, p1, [Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 32
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData$1;->newArray(I)[Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;

    move-result-object p0

    return-object p0
.end method

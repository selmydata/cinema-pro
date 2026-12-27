.class Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo$1;
.super Ljava/lang/Object;
.source "ProjectInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;
    .locals 1

    .line 168
    new-instance p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;-><init>(Landroid/os/Parcel;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 165
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo$1;->createFromParcel(Landroid/os/Parcel;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;
    .locals 0

    .line 173
    new-array p0, p1, [Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 165
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo$1;->newArray(I)[Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object p0

    return-object p0
.end method

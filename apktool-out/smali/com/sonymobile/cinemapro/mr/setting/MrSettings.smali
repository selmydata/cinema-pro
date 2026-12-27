.class public final Lcom/sonymobile/cinemapro/mr/setting/MrSettings;
.super Ljava/lang/Object;
.source "MrManager.kt"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000c\u001a\u00020\u0005H\u00c6\u0003J\u001d\u0010\r\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u000e\u001a\u00020\u000f2\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0011H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\n\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/mr/setting/MrSettings;",
        "Ljava/io/Serializable;",
        "cameraSettings",
        "Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;",
        "commonSettings",
        "Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;",
        "(Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;)V",
        "getCameraSettings",
        "()Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;",
        "getCommonSettings",
        "()Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "",
        "toString",
        "",
        "SomcCinemaPro_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final cameraSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

.field private final commonSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;)V
    .locals 1

    const-string v0, "cameraSettings"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "commonSettings"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->cameraSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    .line 73
    iput-object p2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->commonSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    return-void
.end method

.method public static synthetic copy$default(Lcom/sonymobile/cinemapro/mr/setting/MrSettings;Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;ILjava/lang/Object;)Lcom/sonymobile/cinemapro/mr/setting/MrSettings;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->cameraSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->commonSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->copy(Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;)Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->cameraSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    return-object p0
.end method

.method public final component2()Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->commonSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    return-object p0
.end method

.method public final copy(Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;)Lcom/sonymobile/cinemapro/mr/setting/MrSettings;
    .locals 0

    const-string p0, "cameraSettings"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "commonSettings"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;-><init>(Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->cameraSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->cameraSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->commonSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->commonSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getCameraSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->cameraSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    return-object p0
.end method

.method public final getCommonSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->commonSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->cameraSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->commonSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->cameraSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->commonSettings:Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MrSettings(cameraSettings="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", commonSettings="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

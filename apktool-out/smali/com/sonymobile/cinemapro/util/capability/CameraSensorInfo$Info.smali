.class public final Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;
.super Ljava/lang/Object;
.source "CameraSensorInfo.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Info"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0010\u0007\n\u0002\u0008\r\u0018\u00002\u00020\u0001B;\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\u0006\u0010\n\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u000bR\u0017\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000fR\u0011\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000fR\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u000fR\u0011\u0010\n\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u000f\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;",
        "",
        "focalLengthResId",
        "",
        "lensResId",
        "apertures",
        "",
        "",
        "minFocalLength",
        "maxFocalLength",
        "priorityNum",
        "(IILjava/util/List;III)V",
        "getApertures",
        "()Ljava/util/List;",
        "getFocalLengthResId",
        "()I",
        "getLensResId",
        "getMaxFocalLength",
        "getMinFocalLength",
        "getPriorityNum",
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
.field private final apertures:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final focalLengthResId:I

.field private final lensResId:I

.field private final maxFocalLength:I

.field private final minFocalLength:I

.field private final priorityNum:I


# direct methods
.method public constructor <init>(IILjava/util/List;III)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;III)V"
        }
    .end annotation

    const-string v0, "apertures"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    iput p1, p0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->focalLengthResId:I

    .line 141
    iput p2, p0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->lensResId:I

    .line 142
    iput-object p3, p0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->apertures:Ljava/util/List;

    .line 143
    iput p4, p0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->minFocalLength:I

    .line 144
    iput p5, p0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->maxFocalLength:I

    .line 145
    iput p6, p0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->priorityNum:I

    return-void
.end method


# virtual methods
.method public final getApertures()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 142
    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->apertures:Ljava/util/List;

    return-object p0
.end method

.method public final getFocalLengthResId()I
    .locals 0

    .line 140
    iget p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->focalLengthResId:I

    return p0
.end method

.method public final getLensResId()I
    .locals 0

    .line 141
    iget p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->lensResId:I

    return p0
.end method

.method public final getMaxFocalLength()I
    .locals 0

    .line 144
    iget p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->maxFocalLength:I

    return p0
.end method

.method public final getMinFocalLength()I
    .locals 0

    .line 143
    iget p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->minFocalLength:I

    return p0
.end method

.method public final getPriorityNum()I
    .locals 0

    .line 145
    iget p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->priorityNum:I

    return p0
.end method

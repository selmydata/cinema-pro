.class public final Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem$CREATOR;
.super Ljava/lang/Object;
.source "MrSettingItemBuilder.kt"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CREATOR"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00022\u0006\u0010\u0005\u001a\u00020\u0006H\u0016J\u001d\u0010\u0007\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0016\u00a2\u0006\u0002\u0010\u000bJ$\u0010\u000c\u001a\u0004\u0018\u0001H\r\"\n\u0008\u0000\u0010\r\u0018\u0001*\u00020\u000e2\u0006\u0010\u0005\u001a\u00020\u0006H\u0082\u0008\u00a2\u0006\u0002\u0010\u000f\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem$CREATOR;",
        "Landroid/os/Parcelable$Creator;",
        "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;",
        "()V",
        "createFromParcel",
        "parcel",
        "Landroid/os/Parcel;",
        "newArray",
        "",
        "size",
        "",
        "(I)[Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;",
        "readSerializable",
        "T",
        "Ljava/io/Serializable;",
        "(Landroid/os/Parcel;)Ljava/io/Serializable;",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 369
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem$CREATOR;-><init>()V

    return-void
.end method

.method private final synthetic readSerializable(Landroid/os/Parcel;)Ljava/io/Serializable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/io/Serializable;",
            ">(",
            "Landroid/os/Parcel;",
            ")TT;"
        }
    .end annotation

    const/4 p0, 0x4

    .line 375
    const-string v0, "T"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->reifiedOperationMarker(ILjava/lang/String;)V

    const-class p0, Ljava/io/Serializable;

    move-object v0, p0

    check-cast v0, Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Landroid/os/Parcel;->readSerializable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/io/Serializable;

    return-object p0
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;
    .locals 0

    const-string p0, "parcel"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 370
    new-instance p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;-><init>(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 369
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem$CREATOR;->createFromParcel(Landroid/os/Parcel;)Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;
    .locals 0

    .line 372
    new-array p0, p1, [Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 369
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem$CREATOR;->newArray(I)[Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;

    move-result-object p0

    return-object p0
.end method

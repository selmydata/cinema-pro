.class public final Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;
.super Ljava/lang/Object;
.source "MrSettingItemBuilder.kt"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem$CREATOR;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMrSettingItemBuilder.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MrSettingItemBuilder.kt\ncom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem\n+ 2 MrSettingItemBuilder.kt\ncom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem$CREATOR\n*L\n1#1,380:1\n375#2:381\n*S KotlinDebug\n*F\n+ 1 MrSettingItemBuilder.kt\ncom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem\n*L\n357#1:381\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000c\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0008\u0086\u0008\u0018\u0000  2\u00020\u0001:\u0001 B\u000f\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004B\u001f\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0006\u0010\t\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\nJ\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0008H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0008H\u00c6\u0003J)\u0010\u0013\u001a\u00020\u00002\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\u0008H\u00c6\u0001J\u0008\u0010\u0014\u001a\u00020\u0015H\u0016J\u0013\u0010\u0016\u001a\u00020\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0019H\u00d6\u0003J\u0006\u0010\u001a\u001a\u00020\u0008J\t\u0010\u001b\u001a\u00020\u0015H\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u0008H\u00d6\u0001J\u0018\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u001f\u001a\u00020\u0015H\u0016R\u0011\u0010\t\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000c\u00a8\u0006!"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;",
        "Landroid/os/Parcelable;",
        "parcel",
        "Landroid/os/Parcel;",
        "(Landroid/os/Parcel;)V",
        "slotItem",
        "Lcom/sonymobile/cinemapro/mr/setting/SlotItem;",
        "slotName",
        "",
        "savedTime",
        "(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;Ljava/lang/String;Ljava/lang/String;)V",
        "getSavedTime",
        "()Ljava/lang/String;",
        "getSlotItem",
        "()Lcom/sonymobile/cinemapro/mr/setting/SlotItem;",
        "getSlotName",
        "component1",
        "component2",
        "component3",
        "copy",
        "describeContents",
        "",
        "equals",
        "",
        "other",
        "",
        "getTextForAccessibility",
        "hashCode",
        "toString",
        "writeToParcel",
        "",
        "flags",
        "CREATOR",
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


# static fields
.field public static final CREATOR:Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem$CREATOR;


# instance fields
.field private final savedTime:Ljava/lang/String;

.field private final slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

.field private final slotName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem$CREATOR;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem$CREATOR;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->CREATOR:Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem$CREATOR;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    const-string v0, "parcel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 381
    const-class v1, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readSerializable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/Serializable;

    check-cast v0, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    .line 358
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    if-nez v1, :cond_0

    move-object v1, v2

    .line 359
    :cond_0
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    move-object v2, p1

    .line 356
    :goto_0
    invoke-direct {p0, v0, v1, v2}, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;-><init>(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "slotName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "savedTime"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 348
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 349
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    .line 350
    iput-object p2, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotName:Ljava/lang/String;

    .line 351
    iput-object p3, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->savedTime:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;Lcom/sonymobile/cinemapro/mr/setting/SlotItem;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotName:Ljava/lang/String;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->savedTime:Ljava/lang/String;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->copy(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;Ljava/lang/String;Ljava/lang/String;)Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/sonymobile/cinemapro/mr/setting/SlotItem;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    return-object p0
.end method

.method public final component2()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotName:Ljava/lang/String;

    return-object p0
.end method

.method public final component3()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->savedTime:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;Ljava/lang/String;Ljava/lang/String;)Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;
    .locals 0

    const-string p0, "slotName"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "savedTime"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;-><init>(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public describeContents()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotName:Ljava/lang/String;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->savedTime:Ljava/lang/String;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->savedTime:Ljava/lang/String;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getSavedTime()Ljava/lang/String;
    .locals 0

    .line 351
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->savedTime:Ljava/lang/String;

    return-object p0
.end method

.method public final getSlotItem()Lcom/sonymobile/cinemapro/mr/setting/SlotItem;
    .locals 0

    .line 349
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    return-object p0
.end method

.method public final getSlotName()Ljava/lang/String;
    .locals 0

    .line 350
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotName:Ljava/lang/String;

    return-object p0
.end method

.method public final getTextForAccessibility()Ljava/lang/String;
    .locals 2

    .line 354
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotName:Ljava/lang/String;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->savedTime:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->savedTime:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotName:Ljava/lang/String;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->savedTime:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MemoryRecallSlotItem(slotItem="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", slotName="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", savedTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    const-string p2, "parcel"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 362
    iget-object p2, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    check-cast p2, Ljava/io/Serializable;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeSerializable(Ljava/io/Serializable;)V

    .line 363
    iget-object p2, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->slotName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 364
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->savedTime:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method

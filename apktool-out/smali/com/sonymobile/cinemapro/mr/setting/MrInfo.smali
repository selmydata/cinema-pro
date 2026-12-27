.class public final Lcom/sonymobile/cinemapro/mr/setting/MrInfo;
.super Ljava/lang/Object;
.source "MrManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0008J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0007H\u00c6\u0003J\'\u0010\u0016\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0017\u001a\u00020\u00182\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001a\u001a\u00020\u001bH\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u001dH\u00d6\u0001R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u001a\u0010\u0006\u001a\u00020\u0007X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/mr/setting/MrInfo;",
        "",
        "slotItem",
        "Lcom/sonymobile/cinemapro/mr/setting/SlotItem;",
        "savedTime",
        "",
        "settings",
        "Lcom/sonymobile/cinemapro/mr/setting/MrSettings;",
        "(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;JLcom/sonymobile/cinemapro/mr/setting/MrSettings;)V",
        "getSavedTime",
        "()J",
        "setSavedTime",
        "(J)V",
        "getSettings",
        "()Lcom/sonymobile/cinemapro/mr/setting/MrSettings;",
        "setSettings",
        "(Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)V",
        "getSlotItem",
        "()Lcom/sonymobile/cinemapro/mr/setting/SlotItem;",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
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
.field private savedTime:J

.field private settings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

.field private final slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;JLcom/sonymobile/cinemapro/mr/setting/MrSettings;)V
    .locals 1

    const-string v0, "slotItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "settings"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    .line 67
    iput-wide p2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->savedTime:J

    .line 68
    iput-object p4, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->settings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    return-void
.end method

.method public static synthetic copy$default(Lcom/sonymobile/cinemapro/mr/setting/MrInfo;Lcom/sonymobile/cinemapro/mr/setting/SlotItem;JLcom/sonymobile/cinemapro/mr/setting/MrSettings;ILjava/lang/Object;)Lcom/sonymobile/cinemapro/mr/setting/MrInfo;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-wide p2, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->savedTime:J

    :cond_1
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_2

    iget-object p4, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->settings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->copy(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;JLcom/sonymobile/cinemapro/mr/setting/MrSettings;)Lcom/sonymobile/cinemapro/mr/setting/MrInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/sonymobile/cinemapro/mr/setting/SlotItem;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    return-object p0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->savedTime:J

    return-wide v0
.end method

.method public final component3()Lcom/sonymobile/cinemapro/mr/setting/MrSettings;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->settings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    return-object p0
.end method

.method public final copy(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;JLcom/sonymobile/cinemapro/mr/setting/MrSettings;)Lcom/sonymobile/cinemapro/mr/setting/MrInfo;
    .locals 0

    const-string p0, "slotItem"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "settings"

    invoke-static {p4, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;-><init>(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;JLcom/sonymobile/cinemapro/mr/setting/MrSettings;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->savedTime:J

    iget-wide v5, p1, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->savedTime:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->settings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->settings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getSavedTime()J
    .locals 2

    .line 67
    iget-wide v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->savedTime:J

    return-wide v0
.end method

.method public final getSettings()Lcom/sonymobile/cinemapro/mr/setting/MrSettings;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->settings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    return-object p0
.end method

.method public final getSlotItem()Lcom/sonymobile/cinemapro/mr/setting/SlotItem;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->savedTime:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->settings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public final setSavedTime(J)V
    .locals 0

    .line 67
    iput-wide p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->savedTime:J

    return-void
.end method

.method public final setSettings(Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->settings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->slotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    iget-wide v1, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->savedTime:J

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/MrInfo;->settings:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "MrInfo(slotItem="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", savedTime="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", settings="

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

.class public Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;
.super Ljava/lang/Object;
.source "ScreenGrabItem.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/ui/common/ComparableItem;


# instance fields
.field public final id:J

.field public final latestScreenGrabDisplayName:Ljava/lang/String;

.field public final latestScreenGrabOrientation:I

.field public final numberOfScreenGrabs:I

.field public final screenGrabRelativePath:Ljava/lang/String;

.field public final screenGrabVolumeName:Ljava/lang/String;


# direct methods
.method public constructor <init>(JLjava/lang/String;IILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-wide p1, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->id:J

    .line 30
    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->latestScreenGrabDisplayName:Ljava/lang/String;

    .line 31
    iput p4, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->latestScreenGrabOrientation:I

    .line 32
    iput p5, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->numberOfScreenGrabs:I

    .line 33
    iput-object p6, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->screenGrabVolumeName:Ljava/lang/String;

    .line 34
    iput-object p7, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->screenGrabRelativePath:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)I
    .locals 1

    .line 39
    instance-of v0, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    if-eqz v0, :cond_0

    .line 40
    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    .line 41
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->screenGrabRelativePath:Ljava/lang/String;

    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->screenGrabRelativePath:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 12
    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->compareTo(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)I

    move-result p0

    return p0
.end method

.method public isSameContentOf(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z
    .locals 3

    .line 50
    instance-of v0, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 51
    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    .line 52
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->latestScreenGrabDisplayName:Ljava/lang/String;

    iget-object v2, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->latestScreenGrabDisplayName:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->latestScreenGrabOrientation:I

    iget p1, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->latestScreenGrabOrientation:I

    if-ne p0, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public isSameItemOf(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z
    .locals 1

    .line 61
    instance-of v0, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    if-eqz v0, :cond_0

    .line 62
    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    .line 63
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->screenGrabRelativePath:Ljava/lang/String;

    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->screenGrabRelativePath:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isSameTypeOf(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z
    .locals 0

    .line 71
    instance-of p0, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    return p0
.end method

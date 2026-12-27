.class public Lcom/sonymobile/album/cinema/common/util/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(II)I
    .locals 0

    .line 14
    invoke-static {p0, p1, p1}, Lcom/sonymobile/album/cinema/common/util/Flags;->calc(III)I

    move-result p0

    return p0
.end method

.method private static calc(III)I
    .locals 1

    not-int v0, p2

    and-int/2addr p0, v0

    and-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method

.method public static clear(II)I
    .locals 1

    const/4 v0, 0x0

    .line 18
    invoke-static {p0, v0, p1}, Lcom/sonymobile/album/cinema/common/util/Flags;->calc(III)I

    move-result p0

    return p0
.end method

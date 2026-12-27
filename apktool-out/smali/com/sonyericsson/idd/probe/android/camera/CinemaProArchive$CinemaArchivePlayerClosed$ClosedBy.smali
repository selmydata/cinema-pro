.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;
.super Ljava/lang/Enum;
.source "CinemaProArchive.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ClosedBy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

.field public static final enum BACK_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

.field public static final enum SWIPE:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;
    .locals 2

    .line 3743
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->SWIPE:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->BACK_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    filled-new-array {v0, v1}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 3745
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    const-string v1, "SWIPE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->SWIPE:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    .line 3746
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    const-string v1, "BACK_KEY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->BACK_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    .line 3743
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    .line 3765
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 3774
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 3775
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->index:I

    .line 3776
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;",
            ">;"
        }
    .end annotation

    .line 3762
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;
    .locals 1

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 3755
    :cond_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->BACK_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    return-object p0

    .line 3754
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->SWIPE:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;
    .locals 1

    .line 3743
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;
    .locals 1

    .line 3743
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 3750
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchivePlayerClosed$ClosedBy;->value:I

    return p0
.end method

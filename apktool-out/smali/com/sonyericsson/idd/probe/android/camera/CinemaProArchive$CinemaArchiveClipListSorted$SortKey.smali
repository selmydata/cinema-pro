.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;
.super Ljava/lang/Enum;
.source "CinemaProArchive.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SortKey"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

.field public static final enum DATE:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

.field public static final enum UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;
    .locals 2

    .line 3192
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->DATE:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    filled-new-array {v0, v1}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 3194
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    const-string v1, "DATE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->DATE:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    .line 3195
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    .line 3192
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    .line 3214
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 3223
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 3224
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->index:I

    .line 3225
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;",
            ">;"
        }
    .end annotation

    .line 3211
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;
    .locals 1

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 3204
    :cond_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    return-object p0

    .line 3203
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->DATE:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;
    .locals 1

    .line 3192
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;
    .locals 1

    .line 3192
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 3199
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveClipListSorted$SortKey;->value:I

    return p0
.end method

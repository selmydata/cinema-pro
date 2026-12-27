.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;
.super Ljava/lang/Enum;
.source "CinemaProArchive.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CombineEventType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

.field public static final enum CANCEL:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

.field public static final enum ERROR:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

.field public static final enum FINISH:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

.field public static final enum START:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

.field public static final enum UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;
    .locals 5

    .line 1080
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->START:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->CANCEL:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    sget-object v2, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->FINISH:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    sget-object v3, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->ERROR:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    sget-object v4, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 1082
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    const-string v1, "START"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->START:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    .line 1083
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    const-string v1, "CANCEL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->CANCEL:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    .line 1084
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    const-string v1, "FINISH"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->FINISH:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    .line 1085
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    const-string v1, "ERROR"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->ERROR:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    .line 1086
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    .line 1080
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    .line 1108
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 1117
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1118
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->index:I

    .line 1119
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;",
            ">;"
        }
    .end annotation

    .line 1105
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;
    .locals 1

    if-eqz p0, :cond_4

    const/4 v0, 0x1

    if-eq p0, v0, :cond_3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1098
    :cond_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->UNKNOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    return-object p0

    .line 1097
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->ERROR:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    return-object p0

    .line 1096
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->FINISH:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    return-object p0

    .line 1095
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->CANCEL:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    return-object p0

    .line 1094
    :cond_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->START:Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;
    .locals 1

    .line 1080
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;
    .locals 1

    .line 1080
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 1090
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaProArchive$CinemaArchiveFilmCreated$CombineEventType;->value:I

    return p0
.end method

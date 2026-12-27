.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;
.super Ljava/lang/Enum;
.source "CinemaPro.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Mic"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

.field public static final enum EXTERNAL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

.field public static final enum INTERNAL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

.field public static final enum INTERNAL_LR:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

.field public static final enum INTERNAL_REAR:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;
    .locals 4

    .line 690
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->INTERNAL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->EXTERNAL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    sget-object v2, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->INTERNAL_LR:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    sget-object v3, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->INTERNAL_REAR:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    filled-new-array {v0, v1, v2, v3}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 692
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    const-string v1, "INTERNAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->INTERNAL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    .line 693
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    const-string v1, "EXTERNAL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->EXTERNAL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    .line 694
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    const-string v1, "INTERNAL_LR"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->INTERNAL_LR:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    .line 695
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    const-string v1, "INTERNAL_REAR"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->INTERNAL_REAR:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    .line 690
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    .line 716
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 725
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 726
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->index:I

    .line 727
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;",
            ">;"
        }
    .end annotation

    .line 713
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;
    .locals 1

    if-eqz p0, :cond_3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 706
    :cond_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->INTERNAL_REAR:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    return-object p0

    .line 705
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->INTERNAL_LR:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    return-object p0

    .line 704
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->EXTERNAL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    return-object p0

    .line 703
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->INTERNAL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;
    .locals 1

    .line 690
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;
    .locals 1

    .line 690
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 699
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->value:I

    return p0
.end method

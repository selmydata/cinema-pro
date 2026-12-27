.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;
.super Ljava/lang/Enum;
.source "CinemaPro.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CreateProjectAction"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

.field public static final enum CANCEL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

.field public static final enum CREATE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

.field public static final enum LOAD:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;
    .locals 3

    .line 4142
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->CREATE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->CANCEL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    sget-object v2, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->LOAD:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    filled-new-array {v0, v1, v2}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 4144
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    const-string v1, "CREATE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->CREATE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    .line 4145
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    const-string v1, "CANCEL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->CANCEL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    .line 4146
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    const-string v1, "LOAD"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->LOAD:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    .line 4142
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    .line 4166
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 4175
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 4176
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->index:I

    .line 4177
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;",
            ">;"
        }
    .end annotation

    .line 4163
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;
    .locals 1

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 4156
    :cond_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->LOAD:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    return-object p0

    .line 4155
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->CANCEL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    return-object p0

    .line 4154
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->CREATE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;
    .locals 1

    .line 4142
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;
    .locals 1

    .line 4142
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 4150
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->value:I

    return p0
.end method

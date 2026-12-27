.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;
.super Ljava/lang/Enum;
.source "CinemaPro.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ChangeSettingAction"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

.field public static final enum CANCEL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

.field public static final enum SET:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;
    .locals 2

    .line 5009
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->SET:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->CANCEL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    filled-new-array {v0, v1}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 5011
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    const-string v1, "SET"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->SET:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    .line 5012
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    const-string v1, "CANCEL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->CANCEL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    .line 5009
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    .line 5031
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 5040
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 5041
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->index:I

    .line 5042
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;",
            ">;"
        }
    .end annotation

    .line 5028
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;
    .locals 1

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 5021
    :cond_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->CANCEL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    return-object p0

    .line 5020
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->SET:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;
    .locals 1

    .line 5009
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;
    .locals 1

    .line 5009
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 5016
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->value:I

    return p0
.end method

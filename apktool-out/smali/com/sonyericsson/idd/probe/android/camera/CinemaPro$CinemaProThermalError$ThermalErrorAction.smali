.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;
.super Ljava/lang/Enum;
.source "CinemaPro.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ThermalErrorAction"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

.field public static final enum FAIL_TO_START:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

.field public static final enum FORCE_QUIT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

.field public static final enum HEATED_OVER_COOLING_LOW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

.field public static final enum HEATED_OVER_COOLING_LOW_ON_STARTUP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

.field public static final enum HEATED_OVER_COOLING_ULTRA_LOW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

.field public static final enum HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;
    .locals 6

    .line 5619
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->FAIL_TO_START:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->FORCE_QUIT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    sget-object v2, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->HEATED_OVER_COOLING_LOW_ON_STARTUP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    sget-object v3, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->HEATED_OVER_COOLING_LOW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    sget-object v4, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    sget-object v5, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->HEATED_OVER_COOLING_ULTRA_LOW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    filled-new-array/range {v0 .. v5}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 5621
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    const-string v1, "FAIL_TO_START"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->FAIL_TO_START:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    .line 5622
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    const-string v1, "FORCE_QUIT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->FORCE_QUIT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    .line 5623
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    const-string v1, "HEATED_OVER_COOLING_LOW_ON_STARTUP"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->HEATED_OVER_COOLING_LOW_ON_STARTUP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    .line 5624
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    const-string v1, "HEATED_OVER_COOLING_LOW"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->HEATED_OVER_COOLING_LOW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    .line 5625
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    const-string v1, "HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    .line 5626
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    const-string v1, "HEATED_OVER_COOLING_ULTRA_LOW"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->HEATED_OVER_COOLING_ULTRA_LOW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    .line 5619
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    .line 5649
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 5658
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 5659
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->index:I

    .line 5660
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;",
            ">;"
        }
    .end annotation

    .line 5646
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;
    .locals 1

    if-eqz p0, :cond_5

    const/4 v0, 0x1

    if-eq p0, v0, :cond_4

    const/4 v0, 0x2

    if-eq p0, v0, :cond_3

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 5639
    :cond_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->HEATED_OVER_COOLING_ULTRA_LOW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-object p0

    .line 5638
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-object p0

    .line 5637
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->HEATED_OVER_COOLING_LOW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-object p0

    .line 5636
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->HEATED_OVER_COOLING_LOW_ON_STARTUP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-object p0

    .line 5635
    :cond_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->FORCE_QUIT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-object p0

    .line 5634
    :cond_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->FAIL_TO_START:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;
    .locals 1

    .line 5619
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;
    .locals 1

    .line 5619
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 5630
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->value:I

    return p0
.end method

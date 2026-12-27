.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;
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
    name = "Lens"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

.field public static final enum LENS_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

.field public static final enum LENS_2:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

.field public static final enum LENS_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

.field public static final enum LENS_4:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

.field public static final enum LENS_TELE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

.field public static final enum LENS_TELE_PERI:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

.field public static final enum LENS_ULTRA_WIDE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

.field public static final enum LENS_WIDE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;
    .locals 8

    .line 586
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_2:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    sget-object v2, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    sget-object v3, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_4:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    sget-object v4, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_WIDE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    sget-object v5, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_TELE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    sget-object v6, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_ULTRA_WIDE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    sget-object v7, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_TELE_PERI:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    filled-new-array/range {v0 .. v7}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 588
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    const-string v1, "LENS_1"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    .line 589
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    const-string v1, "LENS_2"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_2:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    .line 590
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    const-string v1, "LENS_3"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    .line 591
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    const-string v1, "LENS_4"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_4:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    .line 592
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    const-string v1, "LENS_WIDE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_WIDE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    .line 593
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    const-string v1, "LENS_TELE"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_TELE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    .line 594
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    const-string v1, "LENS_ULTRA_WIDE"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_ULTRA_WIDE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    .line 595
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    const-string v1, "LENS_TELE_PERI"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_TELE_PERI:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    .line 586
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    .line 620
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 629
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 630
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->index:I

    .line 631
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;",
            ">;"
        }
    .end annotation

    .line 617
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;
    .locals 0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    .line 610
    :pswitch_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_TELE_PERI:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    return-object p0

    .line 609
    :pswitch_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_ULTRA_WIDE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    return-object p0

    .line 608
    :pswitch_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_TELE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    return-object p0

    .line 607
    :pswitch_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_WIDE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    return-object p0

    .line 606
    :pswitch_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_4:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    return-object p0

    .line 605
    :pswitch_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    return-object p0

    .line 604
    :pswitch_6
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_2:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    return-object p0

    .line 603
    :pswitch_7
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;
    .locals 1

    .line 586
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;
    .locals 1

    .line 586
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 599
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->value:I

    return p0
.end method

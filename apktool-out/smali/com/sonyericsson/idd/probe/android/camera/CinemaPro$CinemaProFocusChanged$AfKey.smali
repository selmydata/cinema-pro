.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;
.super Ljava/lang/Enum;
.source "CinemaPro.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AfKey"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

.field public static final enum CENTER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

.field public static final enum DOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

.field public static final enum POS_A:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

.field public static final enum POS_B:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

.field public static final enum UP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

.field public static final enum VOL_MINUS:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

.field public static final enum VOL_PLUS:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;
    .locals 7

    .line 8854
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->POS_A:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->POS_B:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    sget-object v2, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->VOL_PLUS:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    sget-object v3, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->VOL_MINUS:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    sget-object v4, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->UP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    sget-object v5, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->DOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    sget-object v6, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->CENTER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    filled-new-array/range {v0 .. v6}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 8856
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    const-string v1, "POS_A"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->POS_A:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    .line 8857
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    const-string v1, "POS_B"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->POS_B:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    .line 8858
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    const-string v1, "VOL_PLUS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->VOL_PLUS:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    .line 8859
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    const-string v1, "VOL_MINUS"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->VOL_MINUS:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    .line 8860
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    const-string v1, "UP"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->UP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    .line 8861
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    const-string v1, "DOWN"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->DOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    .line 8862
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    const-string v1, "CENTER"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->CENTER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    .line 8854
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    .line 8886
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 8895
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 8896
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->index:I

    .line 8897
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;",
            ">;"
        }
    .end annotation

    .line 8883
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;
    .locals 0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    .line 8876
    :pswitch_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->CENTER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    return-object p0

    .line 8875
    :pswitch_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->DOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    return-object p0

    .line 8874
    :pswitch_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->UP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    return-object p0

    .line 8873
    :pswitch_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->VOL_MINUS:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    return-object p0

    .line 8872
    :pswitch_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->VOL_PLUS:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    return-object p0

    .line 8871
    :pswitch_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->POS_B:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    return-object p0

    .line 8870
    :pswitch_6
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->POS_A:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;
    .locals 1

    .line 8854
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;
    .locals 1

    .line 8854
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 8866
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->value:I

    return p0
.end method

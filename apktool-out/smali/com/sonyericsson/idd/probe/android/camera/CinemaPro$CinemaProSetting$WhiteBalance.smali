.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;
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
    name = "WhiteBalance"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

.field public static final enum CLOUDY_DAYLIGHT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

.field public static final enum CUSTOM:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

.field public static final enum DAYLIGHT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

.field public static final enum FLUORESCENT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

.field public static final enum INCANDESCENT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

.field public static final enum SHADE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

.field public static final enum TEMP_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

.field public static final enum TEMP_2:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

.field public static final enum TEMP_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

.field public static final enum WHITEBALANCE_AUTO:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;
    .locals 10

    .line 902
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->CUSTOM:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->WHITEBALANCE_AUTO:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    sget-object v2, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->INCANDESCENT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    sget-object v3, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->FLUORESCENT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    sget-object v4, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->DAYLIGHT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    sget-object v5, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->CLOUDY_DAYLIGHT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    sget-object v6, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->SHADE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    sget-object v7, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->TEMP_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    sget-object v8, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->TEMP_2:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    sget-object v9, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->TEMP_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    filled-new-array/range {v0 .. v9}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 904
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    const-string v1, "CUSTOM"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->CUSTOM:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    .line 905
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    const-string v1, "WHITEBALANCE_AUTO"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->WHITEBALANCE_AUTO:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    .line 906
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    const-string v1, "INCANDESCENT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->INCANDESCENT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    .line 907
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    const-string v1, "FLUORESCENT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->FLUORESCENT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    .line 908
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    const-string v1, "DAYLIGHT"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->DAYLIGHT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    .line 909
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    const-string v1, "CLOUDY_DAYLIGHT"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->CLOUDY_DAYLIGHT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    .line 910
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    const-string v1, "SHADE"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->SHADE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    .line 911
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    const-string v1, "TEMP_1"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->TEMP_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    .line 912
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    const-string v1, "TEMP_2"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->TEMP_2:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    .line 913
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    const-string v1, "TEMP_3"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->TEMP_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    .line 902
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    .line 940
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 949
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 950
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->index:I

    .line 951
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;",
            ">;"
        }
    .end annotation

    .line 937
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;
    .locals 0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    .line 930
    :pswitch_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->TEMP_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 929
    :pswitch_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->TEMP_2:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 928
    :pswitch_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->TEMP_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 927
    :pswitch_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->SHADE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 926
    :pswitch_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->CLOUDY_DAYLIGHT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 925
    :pswitch_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->DAYLIGHT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 924
    :pswitch_6
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->FLUORESCENT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 923
    :pswitch_7
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->INCANDESCENT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 922
    :pswitch_8
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->WHITEBALANCE_AUTO:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 921
    :pswitch_9
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->CUSTOM:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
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

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;
    .locals 1

    .line 902
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;
    .locals 1

    .line 902
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 917
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->value:I

    return p0
.end method

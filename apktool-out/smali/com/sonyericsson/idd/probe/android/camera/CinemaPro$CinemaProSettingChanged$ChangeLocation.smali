.class public final enum Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;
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
    name = "ChangeLocation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;",
        ">;",
        "Lcom/google/protobuf/Internal$EnumLite;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

.field public static final enum AUTO_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

.field public static final enum MENU:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

.field public static final enum PREVIEW_FOOTER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

.field public static final enum PREVIEW_TAB:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

.field public static final enum T_W_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

.field public static final enum VOLUME_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

.field public static final enum ZOOM_SLIDER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

.field private static internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final index:I

.field private final value:I


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;
    .locals 7

    .line 5048
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->MENU:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->ZOOM_SLIDER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    sget-object v2, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->T_W_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    sget-object v3, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->VOLUME_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    sget-object v4, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->AUTO_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    sget-object v5, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->PREVIEW_FOOTER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    sget-object v6, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->PREVIEW_TAB:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    filled-new-array/range {v0 .. v6}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 5050
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    const-string v1, "MENU"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->MENU:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    .line 5051
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    const-string v1, "ZOOM_SLIDER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->ZOOM_SLIDER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    .line 5052
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    const-string v1, "T_W_BUTTON"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->T_W_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    .line 5053
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    const-string v1, "VOLUME_KEY"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->VOLUME_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    .line 5054
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    const-string v1, "AUTO_BUTTON"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->AUTO_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    .line 5055
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    const-string v1, "PREVIEW_FOOTER"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->PREVIEW_FOOTER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    .line 5056
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    const-string v1, "PREVIEW_TAB"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->PREVIEW_TAB:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    .line 5048
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->$values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    .line 5080
    new-instance v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation$1;

    invoke-direct {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation$1;-><init>()V

    sput-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 5089
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 5090
    iput p3, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->index:I

    .line 5091
    iput p4, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->value:I

    return-void
.end method

.method public static internalGetValueMap()Lcom/google/protobuf/Internal$EnumLiteMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/protobuf/Internal$EnumLiteMap<",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;",
            ">;"
        }
    .end annotation

    .line 5077
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-object v0
.end method

.method public static valueOf(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;
    .locals 0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    .line 5070
    :pswitch_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->PREVIEW_TAB:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    return-object p0

    .line 5069
    :pswitch_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->PREVIEW_FOOTER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    return-object p0

    .line 5068
    :pswitch_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->AUTO_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    return-object p0

    .line 5067
    :pswitch_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->VOLUME_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    return-object p0

    .line 5066
    :pswitch_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->T_W_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    return-object p0

    .line 5065
    :pswitch_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->ZOOM_SLIDER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    return-object p0

    .line 5064
    :pswitch_6
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->MENU:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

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

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;
    .locals 1

    .line 5048
    const-class v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;
    .locals 1

    .line 5048
    sget-object v0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->$VALUES:[Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    invoke-virtual {v0}, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    return-object v0
.end method


# virtual methods
.method public final getNumber()I
    .locals 0

    .line 5060
    iget p0, p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->value:I

    return p0
.end method

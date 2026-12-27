.class public final enum Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;
.super Ljava/lang/Enum;
.source "FocusSpeed.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

.field public static final enum _100:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

.field public static final enum _1000:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

.field public static final enum _1500:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

.field public static final enum _2000:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

.field public static final enum _2500:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

.field public static final enum _3000:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

.field public static final enum _500:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;


# instance fields
.field private final mFocusSpeedValue:F


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;
    .locals 7

    .line 11
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_100:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    sget-object v1, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_500:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_1000:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_1500:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    sget-object v4, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_2000:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    sget-object v5, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_2500:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    sget-object v6, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_3000:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    filled-new-array/range {v0 .. v6}, [Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 12
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    const/4 v1, 0x0

    const v2, 0x3dcccccd    # 0.1f

    const-string v3, "_100"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_100:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    .line 13
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    const/4 v1, 0x1

    const/high16 v2, 0x3f000000    # 0.5f

    const-string v3, "_500"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_500:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    .line 14
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    const/4 v1, 0x2

    const/high16 v2, 0x3f800000    # 1.0f

    const-string v3, "_1000"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_1000:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    .line 15
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    const/4 v1, 0x3

    const/high16 v2, 0x3fc00000    # 1.5f

    const-string v3, "_1500"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_1500:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    .line 16
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    const/4 v1, 0x4

    const/high16 v2, 0x40000000    # 2.0f

    const-string v3, "_2000"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_2000:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    .line 17
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    const/4 v1, 0x5

    const/high16 v2, 0x40200000    # 2.5f

    const-string v3, "_2500"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_2500:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    .line 18
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    const/4 v1, 0x6

    const/high16 v2, 0x40400000    # 3.0f

    const-string v3, "_3000"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_3000:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    .line 11
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->$values()[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->$VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 24
    iput p3, p0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->mFocusSpeedValue:F

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;
    .locals 1

    .line 11
    const-class v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;
    .locals 1

    .line 11
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->$VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    return-object v0
.end method


# virtual methods
.method public getFocusSpeedValue()F
    .locals 0

    .line 33
    iget p0, p0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->mFocusSpeedValue:F

    return p0
.end method

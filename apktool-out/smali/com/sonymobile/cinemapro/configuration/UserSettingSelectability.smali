.class public final enum Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;
.super Ljava/lang/Enum;
.source "UserSettingSelectability.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

.field public static final enum FIXED:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

.field public static final enum FORCE_CHANGED:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

.field public static final enum INVALID:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

.field public static final enum SELECTABLE:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

.field public static final TAG:Ljava/lang/String; = "UserSettingSelectability"

.field public static final enum UNAVAILABLE:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;


# instance fields
.field private final mIsUpdatable:Z


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;
    .locals 5

    .line 10
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->INVALID:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->FIXED:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->UNAVAILABLE:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->SELECTABLE:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->FORCE_CHANGED:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 12
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    const-string v1, "INVALID"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->INVALID:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    .line 14
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    const-string v1, "FIXED"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v2}, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->FIXED:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    .line 17
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    const-string v1, "UNAVAILABLE"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v2}, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->UNAVAILABLE:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    .line 19
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    const-string v1, "SELECTABLE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v3}, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->SELECTABLE:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    .line 25
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    const-string v1, "FORCE_CHANGED"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v3}, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->FORCE_CHANGED:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    .line 10
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->$values()[Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 34
    iput-boolean p3, p0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->mIsUpdatable:Z

    return-void
.end method

.method public static getSelectability(I)Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;
    .locals 1

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    .line 59
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->SELECTABLE:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    return-object p0

    .line 55
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->FIXED:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    return-object p0

    .line 51
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->INVALID:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;
    .locals 1

    .line 10
    const-class v0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;
    .locals 1

    .line 10
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    return-object v0
.end method


# virtual methods
.method public isUpdatable()Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->mIsUpdatable:Z

    return p0
.end method

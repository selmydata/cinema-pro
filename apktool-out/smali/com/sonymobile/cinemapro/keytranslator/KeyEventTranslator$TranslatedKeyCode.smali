.class public final enum Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;
.super Ljava/lang/Enum;
.source "KeyEventTranslator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TranslatedKeyCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

.field public static final enum BACK:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

.field public static final enum ENTER:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

.field public static final enum FOCUS:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

.field public static final enum GRAB:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

.field public static final enum MANUAL_FOCUS_DOWN:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

.field public static final enum MANUAL_FOCUS_UP:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

.field public static final enum MENU:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

.field public static final enum NONE:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

.field public static final enum OFF:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

.field public static final enum RECORDING:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

.field public static final enum VOLUME:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

.field public static final enum ZOOM_DOWN:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

.field public static final enum ZOOM_UP:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;
    .locals 13

    .line 26
    sget-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->NONE:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    sget-object v1, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->RECORDING:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    sget-object v2, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->GRAB:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    sget-object v3, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->VOLUME:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    sget-object v4, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->OFF:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    sget-object v5, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->BACK:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    sget-object v6, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ENTER:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    sget-object v7, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->MENU:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    sget-object v8, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->FOCUS:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    sget-object v9, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->MANUAL_FOCUS_UP:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    sget-object v10, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->MANUAL_FOCUS_DOWN:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    sget-object v11, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ZOOM_UP:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    sget-object v12, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ZOOM_DOWN:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    filled-new-array/range {v0 .. v12}, [Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 27
    new-instance v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->NONE:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 28
    new-instance v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    const-string v1, "RECORDING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->RECORDING:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 29
    new-instance v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    const-string v1, "GRAB"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->GRAB:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 30
    new-instance v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    const-string v1, "VOLUME"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->VOLUME:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 31
    new-instance v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    const-string v1, "OFF"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->OFF:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 32
    new-instance v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    const-string v1, "BACK"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->BACK:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 33
    new-instance v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    const-string v1, "ENTER"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ENTER:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 34
    new-instance v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    const-string v1, "MENU"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->MENU:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 35
    new-instance v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    const-string v1, "FOCUS"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->FOCUS:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 36
    new-instance v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    const-string v1, "MANUAL_FOCUS_UP"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->MANUAL_FOCUS_UP:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 37
    new-instance v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    const-string v1, "MANUAL_FOCUS_DOWN"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->MANUAL_FOCUS_DOWN:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 38
    new-instance v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    const-string v1, "ZOOM_UP"

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ZOOM_UP:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 39
    new-instance v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    const-string v1, "ZOOM_DOWN"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ZOOM_DOWN:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 26
    invoke-static {}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->$values()[Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->$VALUES:[Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 26
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;
    .locals 1

    .line 26
    const-class v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;
    .locals 1

    .line 26
    sget-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->$VALUES:[Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    return-object v0
.end method

.class final enum Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;
.super Ljava/lang/Enum;
.source "AudioLevelWidget.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "DisplayType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

.field public static final enum TYPE_BUTTON:Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

.field public static final enum TYPE_DISPLAY:Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;
    .locals 2

    .line 62
    sget-object v0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->TYPE_BUTTON:Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    sget-object v1, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->TYPE_DISPLAY:Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 63
    new-instance v0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    const-string v1, "TYPE_BUTTON"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->TYPE_BUTTON:Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    .line 64
    new-instance v0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    const-string v1, "TYPE_DISPLAY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->TYPE_DISPLAY:Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    .line 62
    invoke-static {}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->$values()[Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->$VALUES:[Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 62
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;
    .locals 1

    .line 62
    const-class v0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;
    .locals 1

    .line 62
    sget-object v0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->$VALUES:[Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    return-object v0
.end method

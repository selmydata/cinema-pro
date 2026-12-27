.class public final enum Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;
.super Ljava/lang/Enum;
.source "TutorialController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DisplayTrigger"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;

.field public static final enum SETUP_WIZARD:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;
    .locals 1

    .line 44
    sget-object v0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;->SETUP_WIZARD:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;

    filled-new-array {v0}, [Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 45
    new-instance v0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;

    const-string v1, "SETUP_WIZARD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;->SETUP_WIZARD:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;

    .line 44
    invoke-static {}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;->$values()[Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;->$VALUES:[Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;
    .locals 1

    .line 44
    const-class v0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;
    .locals 1

    .line 44
    sget-object v0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;->$VALUES:[Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;

    return-object v0
.end method

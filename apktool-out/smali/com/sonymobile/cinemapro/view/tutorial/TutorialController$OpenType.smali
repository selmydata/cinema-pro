.class public Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;
.super Ljava/lang/Object;
.source "TutorialController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "OpenType"
.end annotation


# instance fields
.field public final isReadMore:Z

.field public final tutorialTypes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;",
            ">;Z)V"
        }
    .end annotation

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;->tutorialTypes:Ljava/util/List;

    .line 54
    iput-boolean p2, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;->isReadMore:Z

    return-void
.end method

.method public static create(Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;
    .locals 2

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 59
    sget-object v1, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$1;->$SwitchMap$com$sonymobile$cinemapro$view$tutorial$TutorialController$DisplayTrigger:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;->ordinal()I

    move-result p0

    aget p0, v1, p0

    .line 64
    new-instance p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;-><init>(Ljava/util/List;Z)V

    return-object p0
.end method

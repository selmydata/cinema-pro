.class Lcom/sonymobile/cinemapro/view/tutorial/TutorialFactory;
.super Ljava/lang/Object;
.source "TutorialFactory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;
    .locals 1

    .line 36
    sget-object p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialFactory$1;->$SwitchMap$com$sonymobile$cinemapro$view$tutorial$TutorialType:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;->ordinal()I

    move-result v0

    aget p0, p0, v0

    .line 38
    new-instance p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CommonTutorialContent;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CommonTutorialContent;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)V

    return-object p0
.end method

.method public create(Ljava/util/List;Ljava/util/List;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;",
            ">;",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;",
            ">;)",
            "Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;"
        }
    .end annotation

    .line 23
    new-instance p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CustomTutorialContent;

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$CustomTutorialContent;-><init>(Ljava/util/List;Ljava/util/List;)V

    return-object p0
.end method

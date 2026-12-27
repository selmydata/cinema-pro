.class Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickCloseButtonListenerImpl;
.super Ljava/lang/Object;
.source "TutorialController.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnClickCloseButtonListenerImpl"
.end annotation


# instance fields
.field private final mTutorialContent:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;)V
    .locals 0

    .line 238
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickCloseButtonListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 239
    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickCloseButtonListenerImpl;->mTutorialContent:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

    return-void
.end method


# virtual methods
.method public onClickCloseButton(Landroid/view/View;)V
    .locals 2

    .line 244
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickCloseButtonListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->isOpened()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 248
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickCloseButtonListenerImpl;->mTutorialContent:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;->getCurrentTutorialPageInfo()Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialPageInfo;

    move-result-object v0

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialPageInfo;->type:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    .line 249
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v1, 0x7f09017f

    if-eq p1, v1, :cond_1

    goto :goto_0

    .line 253
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickCloseButtonListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->doNextAction(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)V

    .line 254
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickCloseButtonListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->-$$Nest$fgetmButtonListener(Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 255
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickCloseButtonListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->-$$Nest$fgetmButtonListener(Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickCloseButtonListenerImpl;->mTutorialContent:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;->getTutorialTypes()Ljava/util/List;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;->onClose(Ljava/util/List;)V

    :cond_2
    :goto_0
    return-void
.end method

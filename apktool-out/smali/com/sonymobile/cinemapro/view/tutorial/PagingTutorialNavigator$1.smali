.class Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator$1;
.super Ljava/lang/Object;
.source "PagingTutorialNavigator.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;->-$$Nest$fgetmController(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;)Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialController;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 135
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 147
    :pswitch_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;->-$$Nest$fgetmController(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;)Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialController;->movePageToBack()V

    goto :goto_0

    .line 143
    :pswitch_2
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;->-$$Nest$fgetmController(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;)Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialController;->movePageToNext()V

    goto :goto_0

    .line 139
    :pswitch_3
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator$1;->this$0:Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;->-$$Nest$fgetmController(Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialNavigator;)Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/PagingTutorialContentView$PagingTutorialController;->closeTutorial(Landroid/view/View;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f09017f
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

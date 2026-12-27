.class Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment$1;
.super Ljava/lang/Object;
.source "CommonTutorialFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment$1;->this$0:Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClose(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;",
            ">;)V"
        }
    .end annotation

    .line 73
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment$1;->this$0:Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->-$$Nest$fgetmTutorial(Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->close()V

    .line 74
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment$1;->this$0:Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->onBackPressed()V

    return-void
.end method

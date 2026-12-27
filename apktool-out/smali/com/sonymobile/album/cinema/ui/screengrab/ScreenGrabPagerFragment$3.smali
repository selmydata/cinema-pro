.class Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$3;
.super Ljava/lang/Object;
.source "ScreenGrabPagerFragment.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStateChanged(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;)V
    .locals 1

    .line 195
    sget-object v0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;->TRANSLATING:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    if-ne p1, v0, :cond_0

    .line 196
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->-$$Nest$fgetmRecyclerView(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutFrozen(Z)V

    goto :goto_0

    .line 198
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->-$$Nest$fgetmRecyclerView(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutFrozen(Z)V

    :goto_0
    return-void
.end method

.method public onSwipeDownFinished()V
    .locals 2

    .line 204
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->SWIPE:Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    .line 205
    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->closedBy(Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;)Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-static {v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->-$$Nest$mgetContentType(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->contentType(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->send()V

    .line 206
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->finish()V

    return-void
.end method

.method public onSwipeDownStarted()V
    .locals 1

    .line 211
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 212
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    .line 213
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 214
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v0

    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    return-void
.end method

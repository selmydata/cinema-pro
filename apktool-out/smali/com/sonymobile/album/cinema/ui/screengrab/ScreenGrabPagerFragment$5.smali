.class Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$5;
.super Ljava/lang/Object;
.source "ScreenGrabPagerFragment.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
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

    .line 300
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1

    .line 303
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/view/WindowInsets;->isVisible(I)Z

    move-result p1

    .line 305
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v0

    .line 304
    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->isVisible(I)Z

    move-result v0

    if-nez p1, :cond_0

    if-nez v0, :cond_0

    .line 307
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    .line 308
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getView()Landroid/view/View;

    move-result-object p0

    sget p1, Lcom/sonymobile/album/cinema/R$id;->action_menu_wrapper:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    const/16 p1, 0x8

    .line 307
    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils;->createFadeOutAnimator(Landroid/view/View;I)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 308
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 310
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    .line 311
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getView()Landroid/view/View;

    move-result-object p0

    sget p1, Lcom/sonymobile/album/cinema/R$id;->action_menu_wrapper:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 310
    invoke-static {p0}, Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils;->createFadeInAnimator(Landroid/view/View;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 311
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    :goto_0
    return-object p2
.end method

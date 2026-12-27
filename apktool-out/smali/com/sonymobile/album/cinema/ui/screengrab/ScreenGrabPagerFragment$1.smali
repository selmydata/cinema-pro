.class Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$1;
.super Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$SimpleOnItemClickListener;
.source "ScreenGrabPagerFragment.java"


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

    .line 135
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$1;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$SimpleOnItemClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z
    .locals 0

    .line 138
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$1;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 141
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$1;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 142
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p1

    .line 143
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$1;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    const-string p2, "window"

    .line 144
    invoke-virtual {p0, p2}, Landroidx/fragment/app/FragmentActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 145
    invoke-interface {p0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    .line 146
    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    .line 148
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result p2

    .line 147
    invoke-virtual {p0, p2}, Landroid/view/WindowInsets;->isVisible(I)Z

    move-result p2

    .line 150
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result p3

    .line 149
    invoke-virtual {p0, p3}, Landroid/view/WindowInsets;->isVisible(I)Z

    move-result p0

    if-eqz p1, :cond_2

    if-nez p2, :cond_1

    if-nez p0, :cond_1

    .line 153
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result p0

    invoke-interface {p1, p0}, Landroid/view/WindowInsetsController;->show(I)V

    .line 154
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result p0

    invoke-interface {p1, p0}, Landroid/view/WindowInsetsController;->show(I)V

    goto :goto_0

    .line 156
    :cond_1
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result p0

    invoke-interface {p1, p0}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 157
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result p0

    invoke-interface {p1, p0}, Landroid/view/WindowInsetsController;->hide(I)V

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

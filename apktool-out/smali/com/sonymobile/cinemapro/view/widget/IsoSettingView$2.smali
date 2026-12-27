.class Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$2;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "IsoSettingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->onFinishInflate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 2

    .line 135
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 136
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$fputmScrollState(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;I)V

    .line 137
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$mupdateTopButtonEnabled(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)V

    .line 138
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$fgetmNotifyScrollStateChangedTask(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 142
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$fgetmNotifyScrollStateChangedTask(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;->-$$Nest$fgetmState(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x2

    if-ne p2, p1, :cond_0

    .line 145
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$fgetmNotifyScrollStateChangedTask(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    if-eqz p2, :cond_1

    const/4 p1, 0x1

    if-ne p2, p1, :cond_2

    .line 151
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    new-instance v0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-direct {v0, v1, p2}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;-><init>(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;I)V

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$fputmNotifyScrollStateChangedTask(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;)V

    .line 152
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->-$$Nest$fgetmNotifyScrollStateChangedTask(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;

    move-result-object p0

    const-wide/16 v0, 0x64

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method

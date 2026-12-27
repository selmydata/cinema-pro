.class Lcom/sonymobile/cinemapro/CinemaProActivity$AutoPowerOffListenerImpl;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AutoPowerOffListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    .line 2310
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$AutoPowerOffListenerImpl;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$AutoPowerOffListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity$AutoPowerOffListenerImpl;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    return-void
.end method


# virtual methods
.method public onAutoPowerOff()V
    .locals 2

    .line 2328
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendAutoPowerOffEvent(Z)V

    .line 2329
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$AutoPowerOffListenerImpl;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->finish()V

    return-void
.end method

.method public onAutoPowerOffTimerRestarted()V
    .locals 1

    .line 2320
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$AutoPowerOffListenerImpl;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$AutoPowerOffListenerImpl;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$misRecording(Lcom/sonymobile/cinemapro/CinemaProActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2321
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$AutoPowerOffListenerImpl;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->requestHideToast()V

    .line 2323
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendAutoPowerOffEvent(Z)V

    return-void
.end method

.method public onAutoPowerOffWarning()V
    .locals 1

    .line 2313
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$AutoPowerOffListenerImpl;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2314
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$AutoPowerOffListenerImpl;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->AUTO_POWER_OFF_TIMER:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->requestShowToast(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V

    :cond_0
    return-void
.end method

.class Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;
.super Landroid/os/Handler;
.source "AutoPowerOffTimer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/AutoPowerOffTimer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AutoPowerOffHandler"
.end annotation


# static fields
.field private static final MSG_AUTO_POWER_OFF:I = 0x2

.field private static final MSG_AUTO_POWER_OFF_WARNING:I = 0x1


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;Landroid/os/Looper;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;->this$0:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    .line 163
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 181
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 193
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;->this$0:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->-$$Nest$mstopAutoPowerOffTimer(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;)V

    .line 195
    iget-object p0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;->this$0:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->-$$Nest$fgetmListener(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;)Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffListener;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffListener;->onAutoPowerOff()V

    .line 196
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setAutoPowerOffWarning(Z)V

    goto :goto_0

    .line 184
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;->this$0:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->-$$Nest$mstopAutoPowerOffTimer(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;)V

    .line 186
    iget-object p1, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;->this$0:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    const/16 v1, 0x7530

    invoke-static {p1, v1}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->-$$Nest$mstartAutoPowerOff(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;I)Z

    .line 187
    iget-object p0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;->this$0:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->-$$Nest$fgetmListener(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;)Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffListener;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffListener;->onAutoPowerOffWarning()V

    .line 188
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setAutoPowerOffWarning(Z)V

    :goto_0
    return-void
.end method

.method public removeAllMessages()V
    .locals 1

    const/4 v0, 0x1

    .line 175
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;->removeMessages(I)V

    const/4 v0, 0x2

    .line 176
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;->removeMessages(I)V

    return-void
.end method

.method public sendAutoPowerOffMessage()V
    .locals 1

    const/4 v0, 0x2

    .line 171
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public sendAutoPowerOffWarningMessage()V
    .locals 1

    const/4 v0, 0x1

    .line 167
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;->sendEmptyMessage(I)Z

    return-void
.end method

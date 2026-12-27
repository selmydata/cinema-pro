.class Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffTask;
.super Ljava/util/TimerTask;
.source "AutoPowerOffTimer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/AutoPowerOffTimer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AutoPowerOffTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffTask;->this$0:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffTask-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffTask;-><init>(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 151
    iget-object p0, p0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffTask;->this$0:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/AutoPowerOffTimer;)Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffHandler;->sendAutoPowerOffMessage()V

    return-void
.end method

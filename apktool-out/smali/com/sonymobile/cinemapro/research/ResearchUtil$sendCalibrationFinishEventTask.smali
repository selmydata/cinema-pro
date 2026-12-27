.class Lcom/sonymobile/cinemapro/research/ResearchUtil$sendCalibrationFinishEventTask;
.super Ljava/lang/Object;
.source "ResearchUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/ResearchUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "sendCalibrationFinishEventTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/research/ResearchUtil;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;)V
    .locals 0

    .line 1003
    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendCalibrationFinishEventTask;->this$0:Lcom/sonymobile/cinemapro/research/ResearchUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;Lcom/sonymobile/cinemapro/research/ResearchUtil$sendCalibrationFinishEventTask-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendCalibrationFinishEventTask;-><init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 1007
    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendCalibrationFinishEvent()V

    return-void
.end method

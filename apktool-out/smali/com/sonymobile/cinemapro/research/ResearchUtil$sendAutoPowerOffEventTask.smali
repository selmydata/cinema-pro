.class Lcom/sonymobile/cinemapro/research/ResearchUtil$sendAutoPowerOffEventTask;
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
    name = "sendAutoPowerOffEventTask"
.end annotation


# instance fields
.field private mAutoPowerOff:Z

.field final synthetic this$0:Lcom/sonymobile/cinemapro/research/ResearchUtil;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;Z)V
    .locals 0

    .line 768
    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendAutoPowerOffEventTask;->this$0:Lcom/sonymobile/cinemapro/research/ResearchUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 769
    iput-boolean p2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendAutoPowerOffEventTask;->mAutoPowerOff:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;ZLcom/sonymobile/cinemapro/research/ResearchUtil$sendAutoPowerOffEventTask-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendAutoPowerOffEventTask;-><init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;Z)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 774
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendAutoPowerOffEventTask;->mAutoPowerOff:Z

    if-eqz p0, :cond_0

    .line 775
    const-string p0, "true"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendAutoPowerOffEvent(Ljava/lang/String;)V

    goto :goto_0

    .line 777
    :cond_0
    const-string p0, "false"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendAutoPowerOffEvent(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.class Lcom/sonymobile/cinemapro/research/ResearchUtil$sendDialogClosedEventTask;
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
    name = "sendDialogClosedEventTask"
.end annotation


# instance fields
.field private mDialogNum:I

.field final synthetic this$0:Lcom/sonymobile/cinemapro/research/ResearchUtil;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;I)V
    .locals 0

    .line 1200
    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendDialogClosedEventTask;->this$0:Lcom/sonymobile/cinemapro/research/ResearchUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1201
    iput p2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendDialogClosedEventTask;->mDialogNum:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;ILcom/sonymobile/cinemapro/research/ResearchUtil$sendDialogClosedEventTask-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendDialogClosedEventTask;-><init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;I)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 1206
    iget p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendDialogClosedEventTask;->mDialogNum:I

    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendDialogClosedEvent(I)V

    return-void
.end method

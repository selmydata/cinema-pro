.class Lcom/sonymobile/cinemapro/research/ResearchUtil$sendSetCwbEventTask;
.super Ljava/lang/Object;
.source "ResearchUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/ResearchUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "sendSetCwbEventTask"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1032
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/research/ResearchUtil$sendSetCwbEventTask-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendSetCwbEventTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 1036
    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendSetCwbEvent()V

    return-void
.end method

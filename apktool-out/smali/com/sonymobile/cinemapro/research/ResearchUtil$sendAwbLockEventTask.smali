.class Lcom/sonymobile/cinemapro/research/ResearchUtil$sendAwbLockEventTask;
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
    name = "sendAwbLockEventTask"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 697
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/research/ResearchUtil$sendAwbLockEventTask-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendAwbLockEventTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 702
    const-string p0, "AWB_LOCK"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendAwbLockEvent(Ljava/lang/String;)V

    return-void
.end method

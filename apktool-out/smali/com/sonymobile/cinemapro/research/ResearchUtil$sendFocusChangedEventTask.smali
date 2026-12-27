.class Lcom/sonymobile/cinemapro/research/ResearchUtil$sendFocusChangedEventTask;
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
    name = "sendFocusChangedEventTask"
.end annotation


# instance fields
.field private final mAfkey:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;)V
    .locals 0

    .line 1250
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1251
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendFocusChangedEventTask;->mAfkey:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;Lcom/sonymobile/cinemapro/research/ResearchUtil$sendFocusChangedEventTask-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendFocusChangedEventTask;-><init>(Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1256
    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendFocusChangedEventTask;->mAfkey:Ljava/lang/String;

    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->-$$Nest$fgetmIsRecording(Lcom/sonymobile/cinemapro/research/ResearchUtil;)Z

    move-result v0

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendFocusChangedEvent(Ljava/lang/String;Z)V

    return-void
.end method

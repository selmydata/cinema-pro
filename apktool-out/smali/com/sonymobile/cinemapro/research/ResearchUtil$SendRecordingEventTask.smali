.class Lcom/sonymobile/cinemapro/research/ResearchUtil$SendRecordingEventTask;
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
    name = "SendRecordingEventTask"
.end annotation


# instance fields
.field private final mRecTimeMillis:I

.field private final mSettings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mStopOperation:Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;ILjava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 188
    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendRecordingEventTask;->mStopOperation:Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;

    .line 189
    iput p2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendRecordingEventTask;->mRecTimeMillis:I

    .line 190
    iput-object p3, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendRecordingEventTask;->mSettings:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;ILjava/util/Map;Lcom/sonymobile/cinemapro/research/ResearchUtil$SendRecordingEventTask-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendRecordingEventTask;-><init>(Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;ILjava/util/Map;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 195
    iget v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendRecordingEventTask;->mRecTimeMillis:I

    div-int/lit16 v0, v0, 0x3e8

    if-ltz v0, :cond_1

    .line 199
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendRecordingEventTask;->mStopOperation:Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;

    invoke-static {v1, v0, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->-$$Nest$mgetAllEnvironmentMapString(Lcom/sonymobile/cinemapro/research/ResearchUtil;ILcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;)Ljava/util/Map;

    move-result-object v0

    .line 201
    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendRecordingEventTask;->mSettings:Ljava/util/Map;

    if-nez p0, :cond_0

    new-instance p0, Landroid/util/ArrayMap;

    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    .line 198
    :cond_0
    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendRecordingEvent(Ljava/util/Map;Ljava/util/Map;)V

    :cond_1
    return-void
.end method

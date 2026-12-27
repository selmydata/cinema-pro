.class Lcom/sonymobile/cinemapro/research/ResearchUtil$SendGrabEventTask;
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
    name = "SendGrabEventTask"
.end annotation


# instance fields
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


# direct methods
.method private constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 225
    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendGrabEventTask;->mSettings:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/Map;Lcom/sonymobile/cinemapro/research/ResearchUtil$SendGrabEventTask-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendGrabEventTask;-><init>(Ljava/util/Map;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 231
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    const/4 v1, 0x0

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;->USER_STOP:Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;

    invoke-static {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->-$$Nest$mgetAllEnvironmentMapString(Lcom/sonymobile/cinemapro/research/ResearchUtil;ILcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;)Ljava/util/Map;

    move-result-object v0

    .line 233
    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SendGrabEventTask;->mSettings:Ljava/util/Map;

    if-nez p0, :cond_0

    new-instance p0, Landroid/util/ArrayMap;

    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    .line 230
    :cond_0
    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendGrabEvent(Ljava/util/Map;Ljava/util/Map;)V

    return-void
.end method

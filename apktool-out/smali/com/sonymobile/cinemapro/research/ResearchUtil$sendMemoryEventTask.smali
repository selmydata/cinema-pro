.class Lcom/sonymobile/cinemapro/research/ResearchUtil$sendMemoryEventTask;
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
    name = "sendMemoryEventTask"
.end annotation


# instance fields
.field private final mAction:Ljava/lang/String;

.field private final mMemoryOrRecall:Ljava/lang/String;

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
.method private constructor <init>(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1341
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1342
    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendMemoryEventTask;->mSettings:Ljava/util/Map;

    .line 1343
    iput-object p2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendMemoryEventTask;->mAction:Ljava/lang/String;

    .line 1344
    iput-object p3, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendMemoryEventTask;->mMemoryOrRecall:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/research/ResearchUtil$sendMemoryEventTask-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendMemoryEventTask;-><init>(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1349
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendMemoryEventTask;->mSettings:Ljava/util/Map;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendMemoryEventTask;->mAction:Ljava/lang/String;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendMemoryEventTask;->mMemoryOrRecall:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendEventMemory(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

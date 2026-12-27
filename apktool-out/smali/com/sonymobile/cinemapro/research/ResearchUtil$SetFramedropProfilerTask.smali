.class Lcom/sonymobile/cinemapro/research/ResearchUtil$SetFramedropProfilerTask;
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
    name = "SetFramedropProfilerTask"
.end annotation


# instance fields
.field mDropInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field mHistogram:[J

.field final synthetic this$0:Lcom/sonymobile/cinemapro/research/ResearchUtil;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;[JLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([J",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;>;)V"
        }
    .end annotation

    .line 956
    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SetFramedropProfilerTask;->this$0:Lcom/sonymobile/cinemapro/research/ResearchUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 957
    iput-object p2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SetFramedropProfilerTask;->mHistogram:[J

    .line 958
    iput-object p3, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SetFramedropProfilerTask;->mDropInfoList:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;[JLjava/util/List;Lcom/sonymobile/cinemapro/research/ResearchUtil$SetFramedropProfilerTask-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/research/ResearchUtil$SetFramedropProfilerTask;-><init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;[JLjava/util/List;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const/4 v0, 0x1

    move v1, v0

    .line 963
    :goto_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SetFramedropProfilerTask;->mHistogram:[J

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 964
    aget-wide v3, v2, v1

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    .line 965
    iget-object v1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SetFramedropProfilerTask;->this$0:Lcom/sonymobile/cinemapro/research/ResearchUtil;

    .line 966
    invoke-static {v2}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v2

    .line 965
    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->updateHistogramForFramedrop(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 971
    :cond_1
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 972
    iget-object v2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SetFramedropProfilerTask;->mDropInfoList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    .line 973
    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 974
    iget-object v2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SetFramedropProfilerTask;->mDropInfoList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    .line 975
    const-string v4, "{"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 976
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 977
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 978
    const-string v5, ":"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 979
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 980
    const-string v4, ","

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 982
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    sub-int/2addr v3, v0

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 983
    const-string v3, "},"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 985
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 986
    const-string v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 989
    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_5

    .line 990
    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$SetFramedropProfilerTask;->this$0:Lcom/sonymobile/cinemapro/research/ResearchUtil;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->updateDropInfoForFramedrop(Ljava/lang/String;)V

    :cond_5
    return-void
.end method

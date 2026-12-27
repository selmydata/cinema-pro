.class public Lcom/sonyericsson/album/video/dependency/dependencies/WfdPlaybackListenerDependency;
.super Lcom/sonyericsson/album/common/util/dependency/DependencyDescriber;
.source "WfdPlaybackListenerDependency.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 21
    invoke-direct {p0, v0}, Lcom/sonyericsson/album/common/util/dependency/DependencyDescriber;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public getCacheCondition()Lcom/sonyericsson/album/common/util/dependency/CachingRule;
    .locals 0

    .line 34
    sget-object p0, Lcom/sonyericsson/album/common/util/dependency/CachingRule;->ALWAYS:Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    return-object p0
.end method

.method public getResources(Landroid/content/Context;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/common/util/dependency/ResourceFactory$Resource;",
            ">;"
        }
    .end annotation

    .line 26
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 27
    const-string p1, "com.sonymobile.tvout.wifidisplay.playbackcontrol.OnPlaybackModeChangedListener"

    invoke-static {p1}, Lcom/sonyericsson/album/common/util/dependency/ResourceFactory;->createClassResource(Ljava/lang/String;)Lcom/sonyericsson/album/common/util/dependency/ResourceFactory$Resource;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.class public final enum Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;
.super Ljava/lang/Enum;
.source "VideoPlayerDependency.java"

# interfaces
.implements Lcom/sonyericsson/album/common/util/dependency/Dependency;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;",
        ">;",
        "Lcom/sonyericsson/album/common/util/dependency/Dependency;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;

.field public static final enum WFD_PLAYBACK_LISTENER:Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;


# instance fields
.field private final mClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lcom/sonyericsson/album/common/util/dependency/DependencyDescriber;",
            ">;"
        }
    .end annotation
.end field

.field private final mDescription:Ljava/lang/String;

.field private final mIsProprietary:Z


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;
    .locals 1

    .line 14
    sget-object v0, Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;->WFD_PLAYBACK_LISTENER:Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;

    filled-new-array {v0}, [Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 7

    .line 19
    new-instance v6, Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;

    const-class v3, Lcom/sonyericsson/album/video/dependency/dependencies/WfdPlaybackListenerDependency;

    const-string v4, "WFD Playback listener"

    const/4 v5, 0x1

    const-string v1, "WFD_PLAYBACK_LISTENER"

    const/4 v2, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;-><init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/String;Z)V

    sput-object v6, Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;->WFD_PLAYBACK_LISTENER:Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;

    .line 14
    invoke-static {}, Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;->$values()[Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;->$VALUES:[Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/sonyericsson/album/common/util/dependency/DependencyDescriber;",
            ">;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 31
    iput-object p3, p0, Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;->mClass:Ljava/lang/Class;

    .line 32
    iput-object p4, p0, Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;->mDescription:Ljava/lang/String;

    .line 33
    iput-boolean p5, p0, Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;->mIsProprietary:Z

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;
    .locals 1

    .line 14
    const-class v0, Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;
    .locals 1

    .line 14
    sget-object v0, Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;->$VALUES:[Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;

    invoke-virtual {v0}, [Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;

    return-object v0
.end method


# virtual methods
.method public getClz()Ljava/lang/Class;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lcom/sonyericsson/album/common/util/dependency/DependencyDescriber;",
            ">;"
        }
    .end annotation

    .line 48
    iget-object p0, p0, Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;->mClass:Ljava/lang/Class;

    return-object p0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;->mDescription:Ljava/lang/String;

    return-object p0
.end method

.method public isProprietary()Z
    .locals 0

    .line 43
    iget-boolean p0, p0, Lcom/sonyericsson/album/video/dependency/VideoPlayerDependency;->mIsProprietary:Z

    return p0
.end method

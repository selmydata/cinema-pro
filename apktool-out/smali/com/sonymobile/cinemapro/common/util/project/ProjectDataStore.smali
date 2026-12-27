.class public final Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore;
.super Ljava/lang/Object;
.source "ProjectDataStore.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$ContentMetadata;,
        Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$DatabaseMetadata;,
        Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$Method;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0005\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0003\u0003\u0004\u0005B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0006"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore;",
        "",
        "()V",
        "ContentMetadata",
        "DatabaseMetadata",
        "Method",
        "common_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

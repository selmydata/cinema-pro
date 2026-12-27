.class public final Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$Method;
.super Ljava/lang/Object;
.source "ProjectDataStore.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Method"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0005"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$Method;",
        "",
        "()V",
        "MIGRATION",
        "",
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
.field public static final INSTANCE:Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$Method;

.field public static final MIGRATION:Ljava/lang/String; = "migration"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$Method;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$Method;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$Method;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$Method;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 312
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

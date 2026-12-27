.class public final Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier;
.super Ljava/lang/Object;
.source "ProjectDatabaseCopyResultNotifier.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nProjectDatabaseCopyResultNotifier.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ProjectDatabaseCopyResultNotifier.kt\ncom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,34:1\n1855#2,2:35\n*S KotlinDebug\n*F\n+ 1 ProjectDatabaseCopyResultNotifier.kt\ncom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier\n*L\n15#1:35,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u000bB\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0006\u001a\u00020\u0007H\u0007J\u0010\u0010\u0008\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\u0005H\u0007J\u0010\u0010\n\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\u0005H\u0007R\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier;",
        "",
        "()V",
        "listeners",
        "Ljava/util/concurrent/CopyOnWriteArrayList;",
        "Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;",
        "notifyError",
        "",
        "registerListener",
        "listener",
        "unregisterListener",
        "DatabaseCopyResultListener",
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
.field public static final INSTANCE:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier;

.field private static final listeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier;

    .line 11
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final notifyError()V
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 15
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->reversed(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 35
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;

    .line 16
    invoke-interface {v1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;->onError()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static final registerListener(Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "listener"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static final unregisterListener(Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "listener"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

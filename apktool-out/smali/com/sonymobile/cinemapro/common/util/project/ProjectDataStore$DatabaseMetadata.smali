.class public final Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$DatabaseMetadata;
.super Ljava/lang/Object;
.source "ProjectDataStore.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DatabaseMetadata"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0006\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$DatabaseMetadata;",
        "",
        "()V",
        "INT_VALUE",
        "",
        "KEY",
        "KEY_PROJECT_VERSION",
        "REAL_VALUE",
        "TABLE",
        "TEXT_VALUE",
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
.field public static final INSTANCE:Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$DatabaseMetadata;

.field public static final INT_VALUE:Ljava/lang/String; = "int_value"

.field public static final KEY:Ljava/lang/String; = "key"

.field public static final KEY_PROJECT_VERSION:Ljava/lang/String; = "project_version"

.field public static final REAL_VALUE:Ljava/lang/String; = "real_value"

.field public static final TABLE:Ljava/lang/String; = "matadata"

.field public static final TEXT_VALUE:Ljava/lang/String; = "text_value"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$DatabaseMetadata;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$DatabaseMetadata;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$DatabaseMetadata;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$DatabaseMetadata;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 266
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

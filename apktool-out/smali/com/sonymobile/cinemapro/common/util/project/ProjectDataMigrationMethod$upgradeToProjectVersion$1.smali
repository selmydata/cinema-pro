.class final synthetic Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod$upgradeToProjectVersion$1;
.super Lkotlin/jvm/internal/FunctionReferenceImpl;
.source "ProjectDataMigrationMethod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function4;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1000
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/FunctionReferenceImpl;",
        "Lkotlin/jvm/functions/Function4<",
        "Landroid/content/Context;",
        "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
        "Ljava/lang/String;",
        "Landroid/database/sqlite/SQLiteDatabase;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 7

    const-class v3, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;

    const-string v5, "upgradeProjectVersionFrom1To2(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)Z"

    const/4 v6, 0x0

    const/4 v1, 0x4

    const-string v4, "upgradeProjectVersionFrom1To2"

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Lkotlin/jvm/internal/FunctionReferenceImpl;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final invoke(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Boolean;
    .locals 1

    const-string v0, "p0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "p1"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "p2"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "p3"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod$upgradeToProjectVersion$1;->receiver:Ljava/lang/Object;

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;

    invoke-static {p0, p1, p2, p3, p4}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;->access$upgradeProjectVersionFrom1To2(Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 28
    check-cast p1, Landroid/content/Context;

    check-cast p2, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    check-cast p3, Ljava/lang/String;

    check-cast p4, Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod$upgradeToProjectVersion$1;->invoke(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

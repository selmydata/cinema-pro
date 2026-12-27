.class final synthetic Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper$upgradeToVersion$1;
.super Lkotlin/jvm/internal/FunctionReferenceImpl;
.source "ProjectDatabaseOpenHelper.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1000
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/FunctionReferenceImpl;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroid/database/sqlite/SQLiteDatabase;",
        "Lkotlin/Unit;",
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

    const-class v3, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    const-string v5, "upgradeToVersion2(Landroid/database/sqlite/SQLiteDatabase;)V"

    const/4 v6, 0x0

    const/4 v1, 0x1

    const-string v4, "upgradeToVersion2"

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Lkotlin/jvm/internal/FunctionReferenceImpl;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 37
    check-cast p1, Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper$upgradeToVersion$1;->invoke(Landroid/database/sqlite/SQLiteDatabase;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    const-string v0, "p0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper$upgradeToVersion$1;->receiver:Ljava/lang/Object;

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;->access$upgradeToVersion2(Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.class public Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "AccessPermissionCheckActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u0016\u0018\u0000 \u00122\u00020\u0001:\u0001\u0012B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\u0008\u001a\u00020\u0004J\u0012\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u0014J\u0010\u0010\r\u001a\u00020\n2\u0006\u0010\u000e\u001a\u00020\u000cH\u0014J\u0008\u0010\u000f\u001a\u00020\nH\u0014J\u0006\u0010\u0010\u001a\u00020\nJ\u0006\u0010\u0011\u001a\u00020\nR\u001a\u0010\u0003\u001a\u00020\u0004X\u0084\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0003\u0010\u0005\"\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "()V",
        "isAccessPermissionRequesting",
        "",
        "()Z",
        "setAccessPermissionRequesting",
        "(Z)V",
        "needRequestStorageAccessPermission",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onSaveInstanceState",
        "outState",
        "onStart",
        "startCinemaProActivity",
        "startStorageAccessPermissionActivity",
        "Companion",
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
.field public static final Companion:Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity$Companion;

.field public static final KEY_ACCESS_PERMISSION_REQUESTING:Ljava/lang/String; = "ACCESS_PERMISSION_REQUESTING"

.field public static final KEY_STORAGE_TYPE:Ljava/lang/String; = "STORAGE_TYPE"

.field protected static currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# instance fields
.field private isAccessPermissionRequesting:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->Companion:Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity$Companion;

    .line 20
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected final isAccessPermissionRequesting()Z
    .locals 0

    .line 25
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->isAccessPermissionRequesting:Z

    return p0
.end method

.method public final needRequestStorageAccessPermission()Z
    .locals 1

    .line 53
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->isAccessPermissionRequesting:Z

    if-nez v0, :cond_0

    .line 54
    check-cast p0, Landroid/content/Context;

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 28
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    if-eqz p1, :cond_0

    .line 31
    const-string v0, "ACCESS_PERMISSION_REQUESTING"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->isAccessPermissionRequesting:Z

    .line 32
    const-string p0, "STORAGE_TYPE"

    const-class v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {p1, p0, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-eqz p0, :cond_0

    .line 33
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sput-object p0, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    :cond_0
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "outState"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 48
    const-string v0, "ACCESS_PERMISSION_REQUESTING"

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->isAccessPermissionRequesting:Z

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 49
    sget-object p0, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    check-cast p0, Ljava/io/Serializable;

    const-string v0, "STORAGE_TYPE"

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 39
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 40
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 41
    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/CinemaProPreferences;->setLastStorageType(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 42
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->startCinemaProActivity()V

    :cond_0
    return-void
.end method

.method protected final setAccessPermissionRequesting(Z)V
    .locals 0

    .line 25
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->isAccessPermissionRequesting:Z

    return-void
.end method

.method public final startCinemaProActivity()V
    .locals 5

    .line 66
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 67
    :cond_0
    const-class v1, Landroid/app/ActivityManager;

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.app.ActivityManager"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/app/ActivityManager;

    .line 68
    invoke-virtual {v1}, Landroid/app/ActivityManager;->getAppTasks()Ljava/util/List;

    move-result-object v1

    .line 69
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->getTaskId()I

    move-result v2

    .line 71
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager$AppTask;

    .line 72
    invoke-virtual {v3}, Landroid/app/ActivityManager$AppTask;->getTaskInfo()Landroid/app/ActivityManager$RecentTaskInfo;

    move-result-object v3

    .line 73
    iget v4, v3, Landroid/app/ActivityManager$RecentTaskInfo;->taskId:I

    if-eq v4, v2, :cond_1

    goto :goto_0

    .line 76
    :cond_1
    iget-object v1, v3, Landroid/app/ActivityManager$RecentTaskInfo;->baseActivity:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const v1, 0x8000

    .line 77
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 81
    :cond_2
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->startActivity(Landroid/content/Intent;)V

    .line 82
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->finish()V

    return-void
.end method

.method public final startStorageAccessPermissionActivity()V
    .locals 3

    .line 59
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->Companion:Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$Companion;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "getPackageName(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$Companion;->newIntent(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/content/Intent;

    move-result-object v0

    const/16 v1, 0x18

    .line 60
    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->startActivityForResult(Landroid/content/Intent;I)V

    const/4 v0, 0x1

    .line 62
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->isAccessPermissionRequesting:Z

    return-void
.end method

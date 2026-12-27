.class public final Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "StorageAccessPermissionActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$Companion;,
        Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nStorageAccessPermissionActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 StorageAccessPermissionActivity.kt\ncom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,250:1\n1855#2,2:251\n*S KotlinDebug\n*F\n+ 1 StorageAccessPermissionActivity.kt\ncom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity\n*L\n199#1:251,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u0000 \u001e2\u00020\u0001:\u0001\u001eB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u000b\u001a\u00020\u000cH\u0002J\u0010\u0010\r\u001a\u00020\u000c2\u0006\u0010\u000e\u001a\u00020\u000fH\u0002J\u0010\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0004H\u0002J\u0010\u0010\u0013\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0004H\u0002J\"\u0010\u0014\u001a\u00020\u000c2\u0006\u0010\u0015\u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u000f2\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0018H\u0014J\u0012\u0010\u0019\u001a\u00020\u000c2\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0014J\u0008\u0010\u001c\u001a\u00020\u000cH\u0014J\u0010\u0010\u001d\u001a\u00020\u000c2\u0006\u0010\u0012\u001a\u00020\u0004H\u0002R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "()V",
        "currentDialogType",
        "Lcom/sonymobile/cinemapro/common/util/storage/DialogType;",
        "currentShownDialog",
        "Landroidx/appcompat/app/AlertDialog;",
        "receiver",
        "Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver;",
        "storageType",
        "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
        "dismissDialog",
        "",
        "finish",
        "result",
        "",
        "getNegativeClickListener",
        "Landroid/content/DialogInterface$OnClickListener;",
        "dialogType",
        "getPositiveClickListener",
        "onActivityResult",
        "requestCode",
        "resultCode",
        "data",
        "Landroid/content/Intent;",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onDestroy",
        "showMessageDialog",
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
.field private static final ACTION_START_STORAGE_ACCESS_PERMISSION_ACTIVITY:Ljava/lang/String; = "com.sonymobile.cinemapro.permission.START_STORAGE_ACCESS_PERMISSION_ACTIVITY"

.field public static final CINEMA_PRO_STORAGE_TYPE_KEY:Ljava/lang/String; = "com.sonymobile.cinemapro.intent.extra.StorageType"

.field public static final Companion:Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$Companion;

.field private static final EXTERNAL_STORAGE_PROVIDER_AUTHORITY:Ljava/lang/String; = "com.android.externalstorage.documents"

.field private static final REQUEST_CODE_STORAGE_ACCESS:I = 0x3

.field public static final REQUEST_STORAGE_ACCESS_PERMISSION:I = 0x18

.field public static final RESULT_USER_CANCEL:I = 0x2


# instance fields
.field private currentDialogType:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

.field private currentShownDialog:Landroidx/appcompat/app/AlertDialog;

.field private receiver:Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver;

.field private storageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method public static synthetic $r8$lambda$5jN4SjJYWXQkgS-hcZybJWtBrK8(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->getNegativeClickListener$lambda$9(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$8lbr3-e4s4mU3ZvrY-6BDyVNwT0(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->getPositiveClickListener$lambda$7(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$B42j42vZTEEAQi3edivtmbslEAA(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->getPositiveClickListener$lambda$6(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ntmUhIb7ncZJ_bCRgyodkau7JXc(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->getNegativeClickListener$lambda$10(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$wir76zB1bSnmzwG1KFt97W72Fco(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->getNegativeClickListener$lambda$8(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->Companion:Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 52
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->storageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method

.method public static final synthetic access$dismissDialog(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->dismissDialog()V

    return-void
.end method

.method public static final synthetic access$finish(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;I)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->finish(I)V

    return-void
.end method

.method private final dismissDialog()V
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->currentShownDialog:Landroidx/appcompat/app/AlertDialog;

    if-eqz v0, :cond_1

    if-eqz v0, :cond_0

    .line 176
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 177
    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->currentShownDialog:Landroidx/appcompat/app/AlertDialog;

    .line 178
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->currentDialogType:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->getErrorDialogNumber(Lcom/sonymobile/cinemapro/common/util/storage/DialogType;)I

    move-result p0

    const v0, 0x7fffffff

    if-eq p0, v0, :cond_1

    .line 180
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->sendDialogClosedEvent(I)V

    :cond_1
    return-void
.end method

.method private final finish(I)V
    .locals 1

    .line 127
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 128
    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->setResult(ILandroid/content/Intent;)V

    .line 129
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->finishAndRemoveTask()V

    const/4 p1, 0x0

    .line 130
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->currentShownDialog:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private final getNegativeClickListener(Lcom/sonymobile/cinemapro/common/util/storage/DialogType;)Landroid/content/DialogInterface$OnClickListener;
    .locals 1

    .line 227
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    .line 242
    new-instance p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$$ExternalSyntheticLambda4;-><init>(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;)V

    goto :goto_0

    .line 236
    :cond_0
    new-instance p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$$ExternalSyntheticLambda3;-><init>(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;)V

    goto :goto_0

    .line 230
    :cond_1
    new-instance p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$$ExternalSyntheticLambda2;-><init>(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;)V

    :goto_0
    return-object p1
.end method

.method private static final getNegativeClickListener$lambda$10(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 243
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->dismissDialog()V

    const/4 p1, 0x2

    .line 244
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->finish(I)V

    return-void
.end method

.method private static final getNegativeClickListener$lambda$8(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 231
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->dismissDialog()V

    .line 232
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->NOT_AVAILABLE_STORAGE_INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->showMessageDialog(Lcom/sonymobile/cinemapro/common/util/storage/DialogType;)V

    return-void
.end method

.method private static final getNegativeClickListener$lambda$9(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 237
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->dismissDialog()V

    .line 238
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->NOT_AVAILABLE_STORAGE_SD_CARD:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->showMessageDialog(Lcom/sonymobile/cinemapro/common/util/storage/DialogType;)V

    return-void
.end method

.method private final getPositiveClickListener(Lcom/sonymobile/cinemapro/common/util/storage/DialogType;)Landroid/content/DialogInterface$OnClickListener;
    .locals 1

    .line 186
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-ne p1, v0, :cond_0

    .line 218
    new-instance p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$$ExternalSyntheticLambda1;-><init>(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;)V

    goto :goto_0

    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 193
    :cond_1
    new-instance p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$$ExternalSyntheticLambda0;-><init>(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;)V

    :goto_0
    return-object p1
.end method

.method private static final getPositiveClickListener$lambda$6(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;Landroid/content/DialogInterface;I)V
    .locals 3

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 195
    const-string p1, "storage"

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type android.os.storage.StorageManager"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/os/storage/StorageManager;

    .line 196
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->getIntent()Landroid/content/Intent;

    move-result-object p2

    .line 197
    const-string v0, "com.sonymobile.cinemapro.intent.extra.StorageType"

    const-class v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 196
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p2

    .line 197
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p2, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 199
    invoke-virtual {p1}, Landroid/os/storage/StorageManager;->getStorageVolumes()Ljava/util/List;

    move-result-object p1

    const-string v0, "getStorageVolumes(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->filterNotNull(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 251
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/storage/StorageVolume;

    .line 200
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolumeType(Landroid/os/storage/StorageVolume;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    if-ne p2, v0, :cond_0

    .line 202
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 201
    invoke-static {v0, p2}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getCinemaStorageRootId(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 204
    const-string v1, "com.android.externalstorage.documents"

    .line 203
    invoke-static {v1, v0}, Landroid/provider/DocumentsContract;->buildDocumentUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 205
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 206
    const-string v2, "android.provider.extra.INITIAL_URI"

    check-cast v0, Landroid/os/Parcelable;

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v0, 0x3

    .line 208
    invoke-virtual {p0, v1, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 213
    :cond_1
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->dismissDialog()V

    return-void
.end method

.method private static final getPositiveClickListener$lambda$7(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 219
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->dismissDialog()V

    const/4 p1, -0x1

    .line 220
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->finish(I)V

    return-void
.end method

.method public static final newIntent(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/content/Intent;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->Companion:Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$Companion;->newIntent(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method private final showMessageDialog(Lcom/sonymobile/cinemapro/common/util/storage/DialogType;)V
    .locals 8

    .line 134
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Show storage access permission dialog : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 135
    :cond_0
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 136
    sget v2, Lcom/sonymobile/cinemapro/common/R$layout;->dialog_access_permission:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    .line 138
    :cond_1
    sget v2, Lcom/sonymobile/cinemapro/common/R$id;->alert_dialog_header_txt:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/TextView;

    .line 139
    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->getMessageIds()[I

    move-result-object v4

    invoke-static {v4}, Lkotlin/collections/ArraysKt;->first([I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "getString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 140
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->getMessageIds()[I

    move-result-object v4

    array-length v4, v4

    const/4 v5, 0x1

    if-le v4, v5, :cond_2

    .line 141
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->getMessageIds()[I

    move-result-object v4

    array-length v4, v4

    :goto_0
    if-ge v5, v4, :cond_2

    .line 142
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "\n"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 143
    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->getMessageIds()[I

    move-result-object v7

    aget v7, v7, v5

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 146
    :cond_2
    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    sget v3, Lcom/sonymobile/cinemapro/common/R$style;->Theme_SomcCamera_AlertDialog:I

    invoke-direct {v2, v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 152
    invoke-virtual {v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    const/4 v0, 0x0

    .line 153
    invoke-virtual {v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 155
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->getTitleId()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    .line 156
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->getTitleId()I

    move-result v0

    invoke-virtual {v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 159
    :cond_3
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->getPositiveButtonId()I

    move-result v0

    if-eq v0, v1, :cond_4

    .line 161
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->getPositiveButtonId()I

    move-result v0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->getPositiveClickListener(Lcom/sonymobile/cinemapro/common/util/storage/DialogType;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v3

    .line 160
    invoke-virtual {v2, v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 164
    :cond_4
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->getNegativeButtonId()I

    move-result v0

    if-eq v0, v1, :cond_5

    .line 166
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->getNegativeButtonId()I

    move-result v0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->getNegativeClickListener(Lcom/sonymobile/cinemapro/common/util/storage/DialogType;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object v1

    .line 165
    invoke-virtual {v2, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 168
    :cond_5
    invoke-virtual {v2}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    .line 169
    invoke-virtual {v2}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->currentShownDialog:Landroidx/appcompat/app/AlertDialog;

    .line 170
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->currentDialogType:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 90
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 92
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onActivityResult :[request code="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", result code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 92
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x3

    if-ne p1, v0, :cond_7

    const/4 p1, -0x1

    if-ne p2, p1, :cond_4

    if-eqz p3, :cond_3

    .line 98
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_1

    goto :goto_0

    .line 100
    :cond_1
    invoke-static {p2}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p3

    .line 101
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->storageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getCinemaStorageRootId(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Ljava/lang/String;

    move-result-object v1

    .line 103
    invoke-static {p3, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    .line 104
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    invoke-virtual {p3, p2, v0}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V

    .line 107
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Persistent URI ="

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 108
    iget-object p2, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->storageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object p3, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne p2, p3, :cond_2

    .line 109
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->RECOMMEND_SD_CARD:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->showMessageDialog(Lcom/sonymobile/cinemapro/common/util/storage/DialogType;)V

    goto :goto_0

    .line 111
    :cond_2
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->finish(I)V

    :cond_3
    :goto_0
    return-void

    .line 116
    :cond_4
    iget-object p1, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->storageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object p2, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->ordinal()I

    move-result p1

    aget p1, p2, p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_6

    const/4 p2, 0x2

    if-eq p1, p2, :cond_5

    return-void

    .line 118
    :cond_5
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->NOT_AVAILABLE_STORAGE_SD_CARD:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    goto :goto_1

    .line 117
    :cond_6
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->NOT_AVAILABLE_STORAGE_INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    .line 121
    :goto_1
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->showMessageDialog(Lcom/sonymobile/cinemapro/common/util/storage/DialogType;)V

    :cond_7
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 57
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 58
    sget p1, Lcom/sonymobile/cinemapro/common/R$layout;->activity_empty_layout:I

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->setContentView(I)V

    .line 59
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "com.sonymobile.cinemapro.intent.extra.StorageType"

    const-class v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-eqz p1, :cond_0

    .line 60
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->storageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 63
    :cond_0
    new-instance p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver;

    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$onCreate$2;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$onCreate$2;-><init>(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;)V

    check-cast v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver$Listener;

    invoke-direct {p1, v0, v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver;-><init>(Landroid/app/Activity;Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver$Listener;)V

    .line 72
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver;->register()V

    .line 73
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->receiver:Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver;

    .line 76
    iget-object p1, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->storageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    return-void

    .line 78
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->ALLOW_ACCESS_SD_CARD:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    goto :goto_0

    .line 77
    :cond_2
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/DialogType;->ALLOW_ACCESS_INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/DialogType;

    .line 81
    :goto_0
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->showMessageDialog(Lcom/sonymobile/cinemapro/common/util/storage/DialogType;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 85
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 86
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->receiver:Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver;->unregister()V

    :cond_0
    return-void
.end method

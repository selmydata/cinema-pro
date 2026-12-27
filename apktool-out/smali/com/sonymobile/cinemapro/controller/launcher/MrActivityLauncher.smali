.class public final Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher;
.super Ljava/lang/Object;
.source "MrActivityLauncher.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\u0018\u0000 \u00032\u00020\u0001:\u0001\u0003B\u0005\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0004"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher;",
        "",
        "()V",
        "Companion",
        "SomcCinemaPro_release"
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
.field public static final Companion:Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher$Companion;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher;->Companion:Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final launchRecallSettingsActivity(Landroid/app/Activity;Lcom/sonymobile/cinemapro/setting/UserSettings;Z)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher;->Companion:Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher$Companion;->launchRecallSettingsActivity(Landroid/app/Activity;Lcom/sonymobile/cinemapro/setting/UserSettings;Z)V

    return-void
.end method

.method public static final launchSaveSettingsActivity(Landroid/app/Activity;Lcom/sonymobile/cinemapro/setting/UserSettings;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher;->Companion:Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher$Companion;->launchSaveSettingsActivity(Landroid/app/Activity;Lcom/sonymobile/cinemapro/setting/UserSettings;)V

    return-void
.end method

.class public Lcom/sonyericsson/album/video/common/AccessibilityHelper;
.super Ljava/lang/Object;
.source "AccessibilityHelper.java"


# static fields
.field private static final ANDROID:Ljava/lang/String; = "android"

.field private static final POPUP_BUTTON_DESCRIPTION:Ljava/lang/String; = "action_menu_overflow_description"

.field private static final STRING:Ljava/lang/String; = "string"

.field private static sPopupButtonDescription:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getPopupButtonDescription(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    if-eqz p0, :cond_2

    .line 38
    sget-object v0, Lcom/sonyericsson/album/video/common/AccessibilityHelper;->sPopupButtonDescription:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 39
    sget-object p0, Lcom/sonyericsson/album/video/common/AccessibilityHelper;->sPopupButtonDescription:Ljava/lang/String;

    return-object p0

    .line 43
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "action_menu_overflow_description"

    const-string v1, "string"

    const-string v2, "android"

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_1

    .line 46
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/sonyericsson/album/video/common/AccessibilityHelper;->sPopupButtonDescription:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 49
    :catch_0
    const-string p0, "Popup button description id is not found."

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    .line 52
    :cond_1
    :goto_0
    sget-object p0, Lcom/sonyericsson/album/video/common/AccessibilityHelper;->sPopupButtonDescription:Ljava/lang/String;

    return-object p0

    .line 35
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "context should not be null."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

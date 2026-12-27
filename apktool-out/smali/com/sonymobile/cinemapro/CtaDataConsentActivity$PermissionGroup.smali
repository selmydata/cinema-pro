.class final enum Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;
.super Ljava/lang/Enum;
.source "CtaDataConsentActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CtaDataConsentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "PermissionGroup"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

.field public static final enum CAMERA:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

.field public static final enum MIC:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

.field public static final enum READ_AUDIO_SOUND:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

.field public static final enum READ_IMAGES_VIDEOS:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

.field public static final enum STORAGE:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;


# instance fields
.field mPermissionDescriptionId:I

.field mPermissionName:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;
    .locals 5

    .line 331
    sget-object v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->CAMERA:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    sget-object v1, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->READ_IMAGES_VIDEOS:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    sget-object v2, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->MIC:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    sget-object v3, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->READ_AUDIO_SOUND:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    sget-object v4, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->STORAGE:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$mgetPermissionGroupLabel(Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->getPermissionGroupLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 332
    new-instance v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    const-string v1, "CAMERA"

    const/4 v2, 0x0

    const-string v3, "android.permission-group.CAMERA"

    const v4, 0x7f1002a1

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->CAMERA:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    .line 335
    new-instance v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    const/4 v1, 0x1

    const-string v2, "android.permission-group.READ_MEDIA_VISUAL"

    const-string v3, "READ_IMAGES_VIDEOS"

    invoke-direct {v0, v3, v1, v2, v4}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->READ_IMAGES_VIDEOS:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    .line 338
    new-instance v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    const-string v1, "MIC"

    const/4 v2, 0x2

    const-string v3, "android.permission-group.MICROPHONE"

    const v4, 0x7f1002a2

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->MIC:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    .line 341
    new-instance v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    const/4 v1, 0x3

    const-string v2, "android.permission-group.READ_MEDIA_AURAL"

    const-string v3, "READ_AUDIO_SOUND"

    invoke-direct {v0, v3, v1, v2, v4}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->READ_AUDIO_SOUND:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    .line 344
    new-instance v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    const-string v1, "android.permission-group.STORAGE"

    const v2, 0x7f1002a3

    const-string v3, "STORAGE"

    const/4 v4, 0x4

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->STORAGE:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    .line 331
    invoke-static {}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->$values()[Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->$VALUES:[Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 352
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 353
    iput-object p3, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->mPermissionName:Ljava/lang/String;

    .line 354
    iput p4, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->mPermissionDescriptionId:I

    return-void
.end method

.method private getPermissionGroupLabel(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    const-string v0, "getPermissionGroupLabel label :"

    .line 358
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v1, :cond_0

    const-string v1, "getPermissionGroupLabel() start"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 360
    :cond_0
    const-string v1, ""

    .line 361
    sget-object v2, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->READ_IMAGES_VIDEOS:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    if-ne p0, v2, :cond_1

    const p0, 0x7f1002a7

    .line 362
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 364
    :cond_1
    sget-object v2, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->READ_AUDIO_SOUND:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    if-ne p0, v2, :cond_2

    const p0, 0x7f1002a6

    .line 365
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 369
    :cond_2
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->mPermissionName:Ljava/lang/String;

    const/16 v4, 0x80

    .line 370
    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPermissionGroupInfo(Ljava/lang/String;I)Landroid/content/pm/PermissionGroupInfo;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 372
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/content/pm/PermissionGroupInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 373
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 374
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    .line 375
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->mPermissionName:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    aput-object p0, p1, v0

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 380
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "getPermissionGroupLabel(): "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    :cond_3
    :goto_0
    move-object p0, v1

    .line 384
    :goto_1
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_4

    const-string p1, "getPermissionGroupLabel() end"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_4
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;
    .locals 1

    .line 331
    const-class v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;
    .locals 1

    .line 331
    sget-object v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->$VALUES:[Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/CtaDataConsentActivity$PermissionGroup;

    return-object v0
.end method

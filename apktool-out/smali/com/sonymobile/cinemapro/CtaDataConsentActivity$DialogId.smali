.class final enum Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;
.super Ljava/lang/Enum;
.source "CtaDataConsentActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CtaDataConsentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "DialogId"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

.field public static final enum CTA_PERMISSIONS:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

.field public static final enum CTA_PERSONAL_DATA:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

.field public static final enum CTA_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;


# instance fields
.field final isCancelable:Z

.field final negativeButtonResourceID:I

.field final positiveButtonResourceID:I

.field final titleResourceID:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;
    .locals 3

    .line 54
    sget-object v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->CTA_PERMISSIONS:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    sget-object v1, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->CTA_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    sget-object v2, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->CTA_PERSONAL_DATA:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    filled-new-array {v0, v1, v2}, [Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 15

    .line 56
    new-instance v7, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    const v5, 0x7f10022d

    const/4 v6, 0x0

    const-string v1, "CTA_PERMISSIONS"

    const/4 v2, 0x0

    const v3, 0x7f10025c

    const v4, 0x7f100229

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;-><init>(Ljava/lang/String;IIIIZ)V

    sput-object v7, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->CTA_PERMISSIONS:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    .line 62
    new-instance v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    const v13, 0x7f10022a

    const/4 v14, 0x0

    const-string v9, "CTA_PRIVACY_POLICY"

    const/4 v10, 0x1

    const v11, 0x7f10025d

    const v12, 0x7f100227

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;-><init>(Ljava/lang/String;IIIIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->CTA_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    .line 68
    new-instance v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    const/4 v6, -0x1

    const/4 v7, 0x0

    const-string v2, "CTA_PERSONAL_DATA"

    const/4 v3, 0x2

    const v4, 0x7f100296

    const v5, 0x7f10024b

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;-><init>(Ljava/lang/String;IIIIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->CTA_PERSONAL_DATA:Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    .line 54
    invoke-static {}, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->$values()[Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->$VALUES:[Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIIIZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIZ)V"
        }
    .end annotation

    .line 83
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 84
    iput p3, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->titleResourceID:I

    .line 85
    iput p4, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->positiveButtonResourceID:I

    .line 86
    iput p5, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->negativeButtonResourceID:I

    .line 87
    iput-boolean p6, p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->isCancelable:Z

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;
    .locals 1

    .line 54
    const-class v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;
    .locals 1

    .line 54
    sget-object v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->$VALUES:[Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/CtaDataConsentActivity$DialogId;

    return-object v0
.end method

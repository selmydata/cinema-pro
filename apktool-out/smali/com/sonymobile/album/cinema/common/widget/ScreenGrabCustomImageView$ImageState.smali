.class public final enum Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;
.super Ljava/lang/Enum;
.source "ScreenGrabCustomImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ImageState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

.field public static final enum NONE:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

.field public static final enum TRANSLATING:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;
    .locals 2

    .line 69
    sget-object v0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;->NONE:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    sget-object v1, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;->TRANSLATING:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    filled-new-array {v0, v1}, [Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 70
    new-instance v0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;->NONE:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    new-instance v0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    const-string v1, "TRANSLATING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;->TRANSLATING:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    .line 69
    invoke-static {}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;->$values()[Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;->$VALUES:[Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 69
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;
    .locals 1

    .line 69
    const-class v0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;
    .locals 1

    .line 69
    sget-object v0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;->$VALUES:[Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    invoke-virtual {v0}, [Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    return-object v0
.end method

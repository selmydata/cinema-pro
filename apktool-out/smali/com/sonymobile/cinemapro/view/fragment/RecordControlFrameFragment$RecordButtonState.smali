.class public final enum Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;
.super Ljava/lang/Enum;
.source "RecordControlFrameFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RecordButtonState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

.field public static final enum CANCELED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

.field public static final enum PRESSED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

.field public static final enum RELEASED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;
    .locals 3

    .line 52
    sget-object v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->PRESSED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    sget-object v1, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->RELEASED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    sget-object v2, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->CANCELED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    filled-new-array {v0, v1, v2}, [Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 53
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    const-string v1, "PRESSED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->PRESSED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    .line 54
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    const-string v1, "RELEASED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->RELEASED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    .line 55
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    const-string v1, "CANCELED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->CANCELED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    .line 52
    invoke-static {}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->$values()[Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->$VALUES:[Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 52
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;
    .locals 1

    .line 52
    const-class v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;
    .locals 1

    .line 52
    sget-object v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->$VALUES:[Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    return-object v0
.end method

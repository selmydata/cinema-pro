.class synthetic Lcom/sonymobile/cinemapro/view/tutorial/TutorialFactory$1;
.super Ljava/lang/Object;
.source "TutorialFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/tutorial/TutorialFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$view$tutorial$TutorialType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    invoke-static {}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;->values()[Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialFactory$1;->$SwitchMap$com$sonymobile$cinemapro$view$tutorial$TutorialType:[I

    return-void
.end method

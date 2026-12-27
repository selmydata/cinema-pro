.class synthetic Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$1;
.super Ljava/lang/Object;
.source "AudioLevelWidget.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$view$widget$AudioLevelWidget$DisplayType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 236
    invoke-static {}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->values()[Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$1;->$SwitchMap$com$sonymobile$cinemapro$view$widget$AudioLevelWidget$DisplayType:[I

    :try_start_0
    sget-object v1, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->TYPE_BUTTON:Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$1;->$SwitchMap$com$sonymobile$cinemapro$view$widget$AudioLevelWidget$DisplayType:[I

    sget-object v1, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->TYPE_DISPLAY:Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/AudioLevelWidget$DisplayType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method

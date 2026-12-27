.class Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask$1;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->updateUserSettings([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;

.field final synthetic val$projectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

.field final synthetic val$values:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3193
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask$1;->this$1:Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask$1;->val$values:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask$1;->val$projectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 3196
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask$1;->this$1:Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 3199
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask$1;->val$values:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 3200
    iget-object v4, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask$1;->this$1:Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;

    iget-object v4, v4, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v4

    invoke-interface {v4, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3204
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask$1;->this$1:Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 3205
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask$1;->this$1:Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 3206
    sget-object v2, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result v0

    invoke-virtual {v2, v1, v0}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getFpsSupportedLens(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;I)Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 3209
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask$1;->this$1:Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3210
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask$1;->this$1:Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-interface {v1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->changeCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    .line 3213
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask$1;->this$1:Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask$1;->val$projectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask$1;->this$1:Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->-$$Nest$fgetmStartPickerActivityState(Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;)Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$monProjectLoadCompleted(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;)V

    return-void
.end method

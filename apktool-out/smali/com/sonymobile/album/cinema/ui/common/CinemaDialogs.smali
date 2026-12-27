.class public abstract Lcom/sonymobile/album/cinema/ui/common/CinemaDialogs;
.super Ljava/lang/Object;
.source "CinemaDialogs.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static newCombineDifferentFpsDescriptionDialog(Landroid/content/Context;)Landroidx/fragment/app/DialogFragment;
    .locals 2

    .line 235
    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogFragments;->alert(Landroid/content/Context;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cinema_arch_rec_description_different_fps_txt:I

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    .line 236
    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setMessage(I[Ljava/lang/String;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_ok_txt:I

    .line 237
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setAffirmativeAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    .line 238
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->build()Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    move-result-object p0

    return-object p0
.end method

.method public static newCombineErrorDialog(Landroid/content/Context;)Landroidx/fragment/app/DialogFragment;
    .locals 2

    .line 242
    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogFragments;->alert(Landroid/content/Context;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_error_dialog_creation_common_error_txt:I

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    .line 243
    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setMessage(I[Ljava/lang/String;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_ok_txt:I

    .line 244
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setAffirmativeAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    .line 245
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->build()Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    move-result-object p0

    return-object p0
.end method

.method public static newCombineStorageFullErrorDialog(Landroid/content/Context;)Landroidx/fragment/app/DialogFragment;
    .locals 2

    .line 249
    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogFragments;->alert(Landroid/content/Context;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_error_dialog_memory_error_txt:I

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    .line 250
    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setMessage(I[Ljava/lang/String;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_ok_txt:I

    .line 251
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setAffirmativeAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    .line 252
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->build()Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    move-result-object p0

    return-object p0
.end method

.method public static newDeleteDialog(Landroid/content/Context;I)Landroidx/fragment/app/DialogFragment;
    .locals 3

    .line 203
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/sonymobile/album/cinema/R$plurals;->cine_arch_dialog_delete_txt:I

    .line 204
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, p1, v2}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 206
    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogFragments;->alert(Landroid/content/Context;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    move-result-object p0

    .line 207
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setMessage(Ljava/lang/String;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    sget p1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_delete_txt:I

    .line 208
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setAffirmativeAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    sget p1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_cancel_txt:I

    .line 209
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setDismissiveAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    .line 210
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->build()Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    move-result-object p0

    return-object p0
.end method

.method public static newDeleteProjectDialog(Landroid/content/Context;)Landroidx/fragment/app/DialogFragment;
    .locals 2

    .line 214
    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogFragments;->alert(Landroid/content/Context;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_delete_project_title_txt:I

    .line 215
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setTitle(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_delete_project_txt:I

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    .line 216
    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setMessage(I[Ljava/lang/String;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_delete_txt:I

    .line 217
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setAffirmativeAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_cancel_txt:I

    .line 218
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setDismissiveAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    .line 219
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->build()Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    move-result-object p0

    return-object p0
.end method

.method public static newDetailDialog(Landroid/content/Context;JILandroid/net/Uri;IILcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)Landroidx/fragment/app/DialogFragment;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    .line 69
    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->getCinemaMediaItems(Landroid/content/Context;Landroid/net/Uri;)Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;

    move-result-object v2

    .line 71
    new-instance v3, Landroid/text/SpannableStringBuilder;

    invoke-direct {v3}, Landroid/text/SpannableStringBuilder;-><init>()V

    sget v4, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_date_txt:I

    .line 73
    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 74
    invoke-static/range {p0 .. p0}, Landroid/text/format/DateFormat;->getLongDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v6

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 76
    invoke-static/range {p0 .. p0}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v6

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 72
    invoke-static {v4, v5}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    .line 77
    const-string v4, "\n\n"

    invoke-virtual {v3, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    sget v5, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_size_txt:I

    .line 79
    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    move/from16 v6, p3

    int-to-long v6, v6

    .line 80
    invoke-static {v0, v6, v7}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v6

    .line 78
    invoke-static {v5, v6}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    .line 81
    invoke-virtual {v3, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    sget v5, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_saved_to_txt:I

    .line 83
    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 86
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getVolumeName()Ljava/lang/String;

    move-result-object v2

    .line 84
    invoke-static {v0, v2}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateSavedToDetailDialogValue(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 82
    invoke-static {v5, v2}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    .line 87
    invoke-virtual {v2, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    sget v3, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_file_path_txt:I

    .line 89
    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 90
    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateFilePathDetailDialogValue(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    .line 88
    invoke-static {v3, v1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v1

    .line 93
    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v1

    sget v2, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_width_txt:I

    .line 95
    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 96
    invoke-static/range {p5 .. p5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 94
    invoke-static {v2, v3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v1

    .line 97
    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v1

    sget v2, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_height_txt:I

    .line 99
    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 100
    invoke-static/range {p6 .. p6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 98
    invoke-static {v2, v3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v1

    if-eqz p7, :cond_a

    .line 103
    invoke-virtual/range {p7 .. p7}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getResolution()Ljava/lang/String;

    move-result-object v2

    .line 104
    invoke-virtual/range {p7 .. p7}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getProjectFps()Ljava/lang/String;

    move-result-object v3

    .line 105
    invoke-virtual/range {p7 .. p7}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getFps()Ljava/lang/String;

    move-result-object v5

    .line 106
    invoke-virtual/range {p7 .. p7}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getLook()Ljava/lang/String;

    move-result-object v6

    .line 107
    invoke-virtual/range {p7 .. p7}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getLens()Ljava/lang/String;

    move-result-object v7

    .line 108
    invoke-virtual/range {p7 .. p7}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getStabilizer()Ljava/lang/String;

    move-result-object v8

    .line 109
    invoke-virtual/range {p7 .. p7}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getWhiteBalance()Ljava/lang/String;

    move-result-object v9

    .line 110
    invoke-virtual/range {p7 .. p7}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getTemperature()Ljava/lang/String;

    move-result-object v10

    .line 111
    invoke-virtual/range {p7 .. p7}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getAb()F

    move-result v11

    .line 112
    invoke-virtual/range {p7 .. p7}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getGm()F

    move-result v12

    .line 113
    invoke-virtual/range {p7 .. p7}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getIso()I

    move-result v13

    .line 114
    invoke-virtual/range {p7 .. p7}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getShutterAngle()F

    move-result v14

    .line 115
    invoke-virtual/range {p7 .. p7}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getFocus()Ljava/lang/String;

    move-result-object v15

    .line 116
    invoke-virtual/range {p7 .. p7}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getAudioLevel()Ljava/lang/String;

    move-result-object v16

    if-eqz v2, :cond_0

    move-object/from16 p1, v15

    .line 119
    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v15

    move/from16 p2, v14

    sget v14, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_resolution_txt:I

    .line 120
    invoke-virtual {v0, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 122
    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->getStringResId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 120
    invoke-static {v14, v2}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 119
    invoke-virtual {v15, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    goto :goto_0

    :cond_0
    move/from16 p2, v14

    move-object/from16 p1, v15

    :goto_0
    if-eqz v3, :cond_1

    .line 125
    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    sget v14, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_project_fps_txt:I

    .line 126
    invoke-virtual {v0, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 128
    invoke-static {v3}, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->getStringResId(Ljava/lang/String;)I

    move-result v15

    invoke-virtual {v0, v15}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v15

    .line 126
    invoke-static {v14, v15}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 125
    invoke-virtual {v2, v14}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_1
    if-eqz v5, :cond_2

    .line 131
    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    sget v14, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_fps_txt:I

    .line 133
    invoke-virtual {v0, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 135
    invoke-static {v0, v5, v3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateFpsDetailDialogValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 132
    invoke-static {v14, v3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 131
    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_2
    if-eqz v6, :cond_3

    .line 138
    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    sget v3, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_look_txt:I

    .line 140
    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 141
    invoke-static {v6}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->getStringResId(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 139
    invoke-static {v3, v6}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 138
    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_3
    if-eqz v7, :cond_4

    .line 144
    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    sget v3, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_lens_txt:I

    .line 146
    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 145
    invoke-static {v3, v7}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 144
    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_4
    if-eqz v8, :cond_5

    .line 150
    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    sget v3, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_stabilizer_txt:I

    .line 151
    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 153
    invoke-static {v8}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Stabilizer;->getStringResId(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 151
    invoke-static {v3, v6}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 150
    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_5
    if-eqz v9, :cond_6

    .line 156
    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    sget v3, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_white_balance_txt:I

    .line 157
    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 160
    invoke-static {v0, v9, v10, v11, v12}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateWhiteBalanceDetailDialogValue(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;FF)Ljava/lang/String;

    move-result-object v6

    .line 157
    invoke-static {v3, v6}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 156
    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_6
    if-eqz v13, :cond_7

    .line 164
    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    sget v3, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_iso_txt:I

    .line 166
    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 167
    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 165
    invoke-static {v3, v6}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 164
    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_7
    const/4 v2, 0x0

    cmpl-float v2, p2, v2

    if-eqz v2, :cond_8

    .line 170
    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    sget v3, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_shutter_angle_txt:I

    .line 171
    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 175
    invoke-static {v5}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->isDropFrame(Ljava/lang/String;)Z

    move-result v6

    invoke-static {v5}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->getIntValue(Ljava/lang/String;)I

    move-result v5

    move/from16 v7, p2

    .line 174
    invoke-static {v7, v6, v5}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateShutterAngleDetailDialogValue(FZI)Ljava/lang/String;

    move-result-object v5

    .line 171
    invoke-static {v3, v5}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 170
    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_8
    if-eqz p1, :cond_9

    .line 178
    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    sget v3, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_focus_txt:I

    .line 180
    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 181
    invoke-static/range {p1 .. p1}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->getStringResId(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 179
    invoke-static {v3, v5}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 178
    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_9
    if-eqz v16, :cond_a

    .line 184
    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    sget v3, Lcom/sonymobile/album/cinema/R$string;->cine_common_dialog_detail_audio_level_txt:I

    .line 185
    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 187
    invoke-static/range {v16 .. v16}, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->getStringResId(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 185
    invoke-static {v3, v4}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;->generateDetailDialogText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 184
    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 190
    :cond_a
    new-instance v2, Landroid/text/style/TextAppearanceSpan;

    sget v3, Lcom/sonymobile/album/cinema/R$style;->TextAppearance_AppCompat:I

    invoke-direct {v2, v0, v3}, Landroid/text/style/TextAppearanceSpan;-><init>(Landroid/content/Context;I)V

    .line 192
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    const/16 v4, 0x21

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 194
    invoke-static/range {p0 .. p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogFragments;->alert(Landroid/content/Context;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    move-result-object v0

    sget v2, Lcom/sonymobile/album/cinema/R$string;->cinema_arch_dialog_message_detail_title_txt:I

    .line 195
    invoke-virtual {v0, v2}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setTitle(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    .line 196
    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    sget v1, Lcom/sonymobile/album/cinema/R$string;->cinema_arch_dialog_button_close_txt:I

    .line 197
    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setAffirmativeAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    .line 198
    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->build()Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    move-result-object v0

    return-object v0
.end method

.method public static newMemoryErrorDialog(Landroid/content/Context;)Landroidx/fragment/app/DialogFragment;
    .locals 2

    .line 278
    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogFragments;->alert(Landroid/content/Context;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_error_dialog_title_memory_error_txt:I

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    .line 279
    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setMessage(I[Ljava/lang/String;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_ok_txt:I

    .line 280
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setAffirmativeAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    .line 281
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->build()Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    move-result-object p0

    return-object p0
.end method

.method public static newPermissionDialog(Landroid/content/Context;Ljava/lang/String;I)Landroidx/fragment/app/DialogFragment;
    .locals 3

    .line 41
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    sget v1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_permission_message_1_txt:I

    .line 42
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 41
    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    .line 43
    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    .line 44
    const-string v2, " "

    invoke-virtual {v0, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    .line 45
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/PermissionUtils;->getStoragePermissionName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    const-string v0, "\n"

    .line 46
    invoke-virtual {p1, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    .line 47
    invoke-virtual {p1, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    .line 48
    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    .line 49
    invoke-virtual {p1, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    sget p2, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_permission_message_3_txt:I

    .line 50
    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    .line 52
    new-instance p2, Landroid/text/style/TextAppearanceSpan;

    sget v0, Lcom/sonymobile/album/cinema/R$style;->TextAppearance_AppCompat:I

    invoke-direct {p2, p0, v0}, Landroid/text/style/TextAppearanceSpan;-><init>(Landroid/content/Context;I)V

    .line 54
    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    const/16 v1, 0x21

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2, v0, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 56
    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogFragments;->alert(Landroid/content/Context;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    move-result-object p0

    sget p2, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_permission_title_txt:I

    .line 57
    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setTitle(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    .line 58
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    sget p1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_app_info_txt:I

    .line 59
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setAffirmativeAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    sget p1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_cancel_txt:I

    .line 60
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setDismissiveAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    .line 61
    invoke-virtual {p0, v2}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setDismissible(Z)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    .line 62
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->build()Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    move-result-object p0

    return-object p0
.end method

.method public static newProjectCreateDialog(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;
    .locals 1

    .line 257
    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->create(Landroid/content/Context;)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_new_project_title_txt:I

    .line 258
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->setTitle(I)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_project_name_subtitle_txt:I

    .line 259
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->setMessage(I)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;

    move-result-object p0

    .line 260
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->setDefaultProjectName(Ljava/lang/String;)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;

    move-result-object p0

    .line 261
    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;

    move-result-object p0

    sget p1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_ok_txt:I

    .line 262
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->setAffirmativeAction(I)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;

    move-result-object p0

    sget p1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_cancel_txt:I

    .line 263
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->setDismissiveAction(I)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;

    move-result-object p0

    .line 264
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->build()Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    return-object p0
.end method

.method public static newRenameProjectDialog(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroidx/fragment/app/DialogFragment;
    .locals 1

    .line 224
    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->create(Landroid/content/Context;)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_rename_project_title_txt:I

    .line 225
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->setTitle(I)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_project_name_subtitle_txt:I

    .line 226
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->setMessage(I)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;

    move-result-object p0

    .line 227
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->setDefaultProjectName(Ljava/lang/String;)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;

    move-result-object p0

    .line 228
    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;

    move-result-object p0

    sget p1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_ok_txt:I

    .line 229
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->setAffirmativeAction(I)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;

    move-result-object p0

    sget p1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_cancel_txt:I

    .line 230
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->setDismissiveAction(I)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;

    move-result-object p0

    .line 231
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$Builder;->build()Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    move-result-object p0

    return-object p0
.end method

.method public static newShortcutSuggestionDialog(Landroid/content/Context;)Landroidx/fragment/app/DialogFragment;
    .locals 2

    .line 268
    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogFragments;->alert(Landroid/content/Context;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_create_shortcut_title_txt:I

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    .line 269
    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setMessage(I[Ljava/lang/String;)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_do_not_show_again_txt:I

    .line 270
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setOptionalAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_yes_txt:I

    .line 271
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setAffirmativeAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_button_no_txt:I

    .line 272
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->setAlternativeAction(I)Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$BuilderBase;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;

    .line 273
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment$Builder;->build()Lcom/sonymobile/album/cinema/common/dialog/BaseDialogFragment;

    move-result-object p0

    return-object p0
.end method

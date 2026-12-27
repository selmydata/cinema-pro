.class Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;
.super Ljava/lang/Object;
.source "ResearchUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/ResearchUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "sendChangeAbGmEventTask"
.end annotation


# instance fields
.field private mAbGm:[F

.field private mTarget:Ljava/lang/String;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/research/ResearchUtil;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;[FLcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 0

    .line 1097
    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->this$0:Lcom/sonymobile/cinemapro/research/ResearchUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1098
    iput-object p2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mAbGm:[F

    .line 1100
    instance-of p1, p3, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    const-string p2, ""

    if-eqz p1, :cond_0

    .line 1101
    sget-object p1, Lcom/sonymobile/cinemapro/research/ResearchUtil$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I

    check-cast p3, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->ordinal()I

    move-result p3

    aget p1, p1, p3

    packed-switch p1, :pswitch_data_0

    .line 1139
    iput-object p2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mTarget:Ljava/lang/String;

    goto :goto_0

    .line 1136
    :pswitch_0
    const-string p1, "TEMPERATURE3"

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mTarget:Ljava/lang/String;

    goto :goto_0

    .line 1133
    :pswitch_1
    const-string p1, "TEMPERATURE2"

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mTarget:Ljava/lang/String;

    goto :goto_0

    .line 1130
    :pswitch_2
    const-string p1, "TEMPERATURE1"

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mTarget:Ljava/lang/String;

    goto :goto_0

    .line 1127
    :pswitch_3
    const-string p1, "CUSTOM3"

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mTarget:Ljava/lang/String;

    goto :goto_0

    .line 1124
    :pswitch_4
    const-string p1, "CUSTOM2"

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mTarget:Ljava/lang/String;

    goto :goto_0

    .line 1121
    :pswitch_5
    const-string p1, "CUSTOM1"

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mTarget:Ljava/lang/String;

    goto :goto_0

    .line 1118
    :pswitch_6
    const-string p1, "AUTO"

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mTarget:Ljava/lang/String;

    goto :goto_0

    .line 1115
    :pswitch_7
    const-string p1, "SHADE"

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mTarget:Ljava/lang/String;

    goto :goto_0

    .line 1112
    :pswitch_8
    const-string p1, "CLOUDY"

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mTarget:Ljava/lang/String;

    goto :goto_0

    .line 1109
    :pswitch_9
    const-string p1, "DAYLIGHT"

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mTarget:Ljava/lang/String;

    goto :goto_0

    .line 1106
    :pswitch_a
    const-string p1, "FLUORESCENT"

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mTarget:Ljava/lang/String;

    goto :goto_0

    .line 1103
    :pswitch_b
    const-string p1, "INCANDESCENT"

    iput-object p1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mTarget:Ljava/lang/String;

    goto :goto_0

    .line 1143
    :cond_0
    iput-object p2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mTarget:Ljava/lang/String;

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;[FLcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;-><init>(Lcom/sonymobile/cinemapro/research/ResearchUtil;[FLcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1149
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->this$0:Lcom/sonymobile/cinemapro/research/ResearchUtil;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mAbGm:[F

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->-$$Nest$mconvertAbValue(Lcom/sonymobile/cinemapro/research/ResearchUtil;[F)Ljava/lang/String;

    move-result-object v0

    .line 1150
    iget-object v1, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->this$0:Lcom/sonymobile/cinemapro/research/ResearchUtil;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mAbGm:[F

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->-$$Nest$mconvertGmValue(Lcom/sonymobile/cinemapro/research/ResearchUtil;[F)Ljava/lang/String;

    move-result-object v1

    .line 1151
    iget-object p0, p0, Lcom/sonymobile/cinemapro/research/ResearchUtil$sendChangeAbGmEventTask;->mTarget:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendChangeAbGmEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

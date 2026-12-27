.class public Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;
.super Ljava/lang/Object;
.source "UserSettingValueHolder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$NormalState;,
        Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;,
        Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ForceChangedState;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final DELIMITER:Ljava/lang/String; = "-"

.field public static final NO_VALUE:Ljava/lang/String; = "NO_VALUE"

.field public static final REGULAR_EXPRESSION:Ljava/lang/String; = "@"

.field public static final REPLACEMENT_MINUS:Ljava/lang/String; = "%"

.field public static final STORED_POSITION_CURRENT_VALUE:I = 0x1

.field public static final STORED_POSITION_FLOAT_VALUE:I = 0x6

.field public static final STORED_POSITION_INT_VALUE:I = 0x4

.field public static final STORED_POSITION_ORIGINAL_VALUE:I = 0x2

.field public static final STORED_POSITION_PARAMETER_STATE:I = 0x0

.field public static final STORED_POSITION_RECOMMENDED_VALUE:I = 0x3

.field public static final STORED_POSITION_STRING_VALUE:I = 0x5

.field public static final TAG:Ljava/lang/String; = "UserSettingValueHolder"


# instance fields
.field private mChanged:Z

.field private mDefaultValue:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private mFloatValue:F

.field private mIntValue:I

.field private mOptions:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TT;"
        }
    .end annotation
.end field

.field private mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "TT;>.ParameterState;"
        }
    .end annotation
.end field

.field private mStringValue:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fputmChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mChanged:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmState(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    return-void
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_0

    .line 80
    const-string v0, "Create UserSettingValueHolder with null default value "

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 82
    :cond_0
    iput-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mDefaultValue:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 83
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$NormalState;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$NormalState;-><init>(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    .line 84
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getCurrentValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    instance-of p1, p1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingIntValue;

    if-eqz p1, :cond_1

    .line 85
    iget-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getCurrentValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingIntValue;

    invoke-interface {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingIntValue;->getInitialIntValue()I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mIntValue:I

    .line 87
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getCurrentValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    instance-of p1, p1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingStringValue;

    if-eqz p1, :cond_2

    .line 88
    iget-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getCurrentValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingStringValue;

    .line 89
    invoke-interface {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingStringValue;->getInitialStringValue()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mStringValue:Ljava/lang/String;

    .line 91
    :cond_2
    iget-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getCurrentValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    instance-of p1, p1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingFloatValue;

    if-eqz p1, :cond_3

    .line 92
    iget-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getCurrentValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingFloatValue;

    invoke-interface {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingFloatValue;->getInitialFloatValue()F

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mFloatValue:F

    .line 94
    :cond_3
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->onApplied()V

    return-void
.end method

.method private deserialize(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 508
    const-string p0, "deserialize failed."

    const-string v0, "NO_VALUE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 511
    :cond_0
    const-string v0, "@"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 512
    array-length v0, p1

    const/4 v2, 0x2

    if-ge v0, v2, :cond_1

    return-object v1

    :cond_1
    const/4 v0, 0x0

    .line 517
    :try_start_0
    aget-object v0, p1, v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v2, 0x1

    .line 518
    aget-object p1, p1, v2

    invoke-static {v0, p1}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 526
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_2

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 524
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_2

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_2
    move-exception p1

    .line 522
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_2

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_3
    move-exception p1

    .line 520
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_2

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-object v1
.end method

.method private getParameterState(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "TT;>.ParameterState;"
        }
    .end annotation

    .line 542
    const-string v0, "getParameterState failed"

    .line 544
    :try_start_0
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const/4 v1, 0x1

    .line 545
    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p1, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_8
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 563
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_0

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception p0

    .line 561
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_0

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_2
    move-exception p0

    .line 559
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_0

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_3
    move-exception p0

    .line 557
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_0

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_4
    move-exception p0

    .line 555
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_0

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_5
    move-exception p0

    .line 553
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_0

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_6
    move-exception p0

    .line 551
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_0

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_7
    move-exception p0

    .line 549
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_0

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_8
    move-exception p0

    .line 547
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_0

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method private serialize(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 490
    const-string p0, "NO_VALUE"

    return-object p0

    .line 492
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "@"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public applyCurrentValue()V
    .locals 0

    .line 166
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->applyCurrentValue()V

    return-void
.end method

.method public applyRecommendedValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 156
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->applyRecommendedValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public canChanged()V
    .locals 1

    const/4 v0, 0x1

    .line 217
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mChanged:Z

    return-void
.end method

.method public createValueString()Ljava/lang/String;
    .locals 5

    .line 369
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 370
    iget-object v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 372
    iget-object v2, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getCurrentValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->serialize(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 373
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 374
    iget-object v2, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getOriginalValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->serialize(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 375
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 376
    iget-object v2, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getRecommendedValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->serialize(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 379
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 380
    iget-object v2, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getCurrentValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    instance-of v2, v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingIntValue;

    const-string v3, "NO_VALUE"

    if-eqz v2, :cond_0

    .line 381
    iget v2, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mIntValue:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 383
    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 387
    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 388
    iget-object v2, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getCurrentValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    instance-of v2, v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingStringValue;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mStringValue:Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 389
    const-string v4, "%"

    invoke-virtual {v2, v1, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 391
    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 395
    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 396
    iget-object v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getCurrentValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    instance-of v1, v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingFloatValue;

    if-eqz v1, :cond_2

    .line 397
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mFloatValue:F

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 399
    :cond_2
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 402
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public forceChange(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 138
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->forceChange(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Z

    move-result p0

    return p0
.end method

.method public get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 120
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getCurrentValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0
.end method

.method public getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 196
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mDefaultValue:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    return-object p0
.end method

.method public getFloat()F
    .locals 0

    .line 613
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mFloatValue:F

    return p0
.end method

.method public getInt()I
    .locals 0

    .line 598
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mIntValue:I

    return p0
.end method

.method public getOptions()[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[TT;"
        }
    .end annotation

    .line 102
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mOptions:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, [Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getOriginalValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 124
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getOriginalValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0
.end method

.method public getRecommendedValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 128
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getRecommendedValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0
.end method

.method public getString()Ljava/lang/String;
    .locals 0

    .line 631
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mStringValue:Ljava/lang/String;

    return-object p0
.end method

.method public hasChanged()Z
    .locals 0

    .line 201
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mChanged:Z

    return p0
.end method

.method public onApplied()V
    .locals 1

    const/4 v0, 0x0

    .line 209
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mChanged:Z

    return-void
.end method

.method public parseValueString(Ljava/lang/String;)V
    .locals 8

    if-nez p1, :cond_0

    return-void

    .line 416
    :cond_0
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mChanged:Z

    if-eqz v0, :cond_1

    return-void

    .line 419
    :cond_1
    const-string v0, "-"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 420
    array-length v1, p1

    const/4 v2, 0x4

    if-ge v1, v2, :cond_2

    return-void

    :cond_2
    const/4 v1, 0x0

    .line 424
    aget-object v1, p1, v1

    invoke-direct {p0, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->getParameterState(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    move-result-object v1

    if-nez v1, :cond_3

    return-void

    :cond_3
    const/4 v3, 0x1

    .line 430
    aget-object v3, p1, v3

    invoke-direct {p0, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->deserialize(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v3

    if-nez v3, :cond_4

    return-void

    :cond_4
    const/4 v4, 0x2

    .line 435
    aget-object v4, p1, v4

    invoke-direct {p0, v4}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->deserialize(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v4

    const/4 v5, 0x3

    .line 437
    aget-object v5, p1, v5

    invoke-direct {p0, v5}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->deserialize(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v5

    .line 439
    instance-of v6, v3, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingIntValue;

    const-string v7, "parseInt failed"

    if-eqz v6, :cond_5

    .line 440
    array-length v6, p1

    if-le v6, v2, :cond_5

    .line 442
    :try_start_0
    aget-object v2, p1, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mIntValue:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 444
    sget-boolean v6, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v6, :cond_5

    invoke-static {v7, v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 449
    :cond_5
    :goto_0
    instance-of v2, v3, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingStringValue;

    if-eqz v2, :cond_6

    .line 450
    array-length v2, p1

    const/4 v6, 0x5

    if-le v2, v6, :cond_6

    .line 451
    aget-object v2, p1, v6

    const-string v6, "%"

    .line 452
    invoke-virtual {v2, v6, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 453
    const-string v2, "NO_VALUE"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 454
    iput-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mStringValue:Ljava/lang/String;

    .line 459
    :cond_6
    instance-of v0, v3, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingFloatValue;

    if-eqz v0, :cond_7

    .line 460
    array-length v0, p1

    const/4 v2, 0x6

    if-le v0, v2, :cond_7

    .line 462
    :try_start_1
    aget-object p1, p1, v2

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mFloatValue:F
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 464
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_7

    invoke-static {v7, p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 471
    :cond_7
    :goto_1
    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->setCurrentValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 472
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->setOriginalValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 473
    invoke-virtual {v1, v5}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->setRecommendedValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 474
    iput-object v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    return-void
.end method

.method public reset()Z
    .locals 0

    .line 146
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->reset()Z

    move-result p0

    return p0
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 111
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->setCurrentValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public setDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 175
    iget-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mDefaultValue:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->setCurrentValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 176
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mDefaultValue:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    return-object p0
.end method

.method public setFloat(F)V
    .locals 0

    .line 605
    iput p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mFloatValue:F

    return-void
.end method

.method public setInt(I)V
    .locals 0

    .line 590
    iput p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mIntValue:I

    return-void
.end method

.method public setOptions([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TT;)V"
        }
    .end annotation

    .line 98
    invoke-virtual {p1}, [Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mOptions:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    return-void
.end method

.method public setString(Ljava/lang/String;)V
    .locals 0

    .line 622
    iput-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mStringValue:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 575
    iget-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    if-nez v0, :cond_0

    .line 576
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 579
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 580
    iget-object v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getCurrentValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    const-string v2, "NO_VALUE"

    invoke-static {v1, v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 581
    iget-object v3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getOriginalValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v3

    invoke-static {v3, v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 582
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mState:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder$ParameterState;->getRecommendedValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    invoke-static {p0, v2}, Ljava/util/Objects;->toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 583
    const-string v2, "%s(%s|%s|%s)"

    filled-new-array {v0, v1, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v2, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public updateDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TT;"
        }
    .end annotation

    .line 185
    iput-object p1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->mDefaultValue:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    return-object p1
.end method

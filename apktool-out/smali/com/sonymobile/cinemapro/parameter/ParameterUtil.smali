.class public Lcom/sonymobile/cinemapro/parameter/ParameterUtil;
.super Ljava/lang/Object;
.source "ParameterUtil.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "ParameterUtil"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adjustToSupportedValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ">(",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "TT;>;)V"
        }
    .end annotation

    .line 47
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->getOptions()[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    .line 49
    array-length v1, v0

    invoke-static {v1}, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->getSelectability(I)Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    move-result-object v1

    .line 51
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->INVALID:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    if-ne v1, v2, :cond_0

    return-void

    .line 55
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const/4 v3, 0x0

    .line 56
    aget-object v3, v0, v3

    .line 58
    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->FIXED:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    if-ne v1, v4, :cond_1

    if-eq v2, v3, :cond_2

    .line 61
    invoke-virtual {p0, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    goto :goto_0

    .line 63
    :cond_1
    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->SELECTABLE:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    if-ne v1, v4, :cond_2

    .line 64
    invoke-static {v2, v3, v0}, Lcom/sonymobile/cinemapro/parameter/ParameterUtil;->getPrimaryValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    if-eq v2, v0, :cond_2

    .line 66
    invoke-virtual {p0, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static applyCurrentValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ">(",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "TT;>;TT;)TT;"
        }
    .end annotation

    .line 175
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    .line 176
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->getRecommendedValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 177
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->applyCurrentValue()V

    goto :goto_0

    .line 179
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 181
    :goto_0
    sget-object p1, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->SELECTABLE:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->setSelectability(Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;)V

    .line 182
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0
.end method

.method public static applyRecommendedValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ">(",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "TT;>;TT;)TT;"
        }
    .end annotation

    .line 144
    invoke-interface {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    .line 145
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->applyRecommendedValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 146
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->SELECTABLE:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->setSelectability(Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;)V

    return-object p1
.end method

.method public static copy(Ljava/util/Map;Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/configuration/UserSettingKey;",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "*>;>;",
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/configuration/UserSettingKey;",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "*>;>;)V"
        }
    .end annotation

    .line 194
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 195
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_1

    goto :goto_0

    .line 198
    :cond_1
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isCommon()Z

    move-result v1

    if-nez v1, :cond_0

    .line 199
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->hasChanged()Z

    move-result v1

    .line 200
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->onApplied()V

    .line 201
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    .line 202
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->createValueString()Ljava/lang/String;

    move-result-object v3

    .line 201
    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->parseValueString(Ljava/lang/String;)V

    if-eqz v1, :cond_2

    .line 204
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->canChanged()V

    goto :goto_0

    .line 206
    :cond_2
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->onApplied()V

    goto :goto_0

    :cond_3
    return-void
.end method

.method public static forceChange(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ">(",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "TT;>;TT;)TT;"
        }
    .end annotation

    .line 101
    invoke-interface {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    .line 102
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isInvalid()Z

    move-result v1

    if-nez v1, :cond_0

    .line 103
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->forceChange(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Z

    .line 104
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->FORCE_CHANGED:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->setSelectability(Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;)V

    :cond_0
    return-object p1
.end method

.method public static getPrimaryValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ">(TT;TT;[TT;)TT;"
        }
    .end annotation

    .line 83
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p2, v1

    if-ne p0, v2, :cond_0

    return-object p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method public static reset(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ">(",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 126
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    .line 127
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isInvalid()Z

    move-result v1

    if-nez v1, :cond_0

    .line 128
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->reset()Z

    .line 129
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->SELECTABLE:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->setSelectability(Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;)V

    .line 131
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0
.end method

.method public static reset(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ">(",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "TT;>;TT;)TT;"
        }
    .end annotation

    .line 158
    invoke-interface {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    .line 159
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isInvalid()Z

    move-result v1

    if-nez v1, :cond_0

    .line 160
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->reset()Z

    .line 161
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 162
    sget-object p1, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->SELECTABLE:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->setSelectability(Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;)V

    .line 164
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0
.end method

.method public static unavailable(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ">(",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "TT;>;TT;)TT;"
        }
    .end annotation

    .line 111
    invoke-interface {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    .line 112
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isInvalid()Z

    move-result v1

    if-nez v1, :cond_0

    .line 113
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 114
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->UNAVAILABLE:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->setSelectability(Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;)V

    :cond_0
    return-object p1
.end method

.method public static updateDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ">(",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "TT;>;)",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder<",
            "TT;>;"
        }
    .end annotation

    .line 19
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->getOptions()[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    .line 21
    array-length v1, v0

    invoke-static {v1}, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->getSelectability(I)Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    move-result-object v1

    .line 23
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->INVALID:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    if-ne v1, v2, :cond_0

    return-object p0

    .line 27
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    const/4 v3, 0x0

    .line 28
    aget-object v3, v0, v3

    .line 30
    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->FIXED:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    if-ne v1, v4, :cond_1

    if-eq v2, v3, :cond_2

    .line 33
    invoke-virtual {p0, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->updateDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    goto :goto_0

    .line 35
    :cond_1
    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->SELECTABLE:Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    if-ne v1, v4, :cond_2

    .line 36
    invoke-static {v2, v3, v0}, Lcom/sonymobile/cinemapro/parameter/ParameterUtil;->getPrimaryValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    if-eq v2, v0, :cond_2

    .line 37
    invoke-virtual {p0, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->updateDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    :cond_2
    :goto_0
    return-object p0
.end method

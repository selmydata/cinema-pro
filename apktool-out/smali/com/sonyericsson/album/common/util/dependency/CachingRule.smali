.class public final enum Lcom/sonyericsson/album/common/util/dependency/CachingRule;
.super Ljava/lang/Enum;
.source "CachingRule.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonyericsson/album/common/util/dependency/CachingRule;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonyericsson/album/common/util/dependency/CachingRule;

.field public static final enum ALWAYS:Lcom/sonyericsson/album/common/util/dependency/CachingRule;

.field public static final enum ALWAYS_BUT_REFRESH:Lcom/sonyericsson/album/common/util/dependency/CachingRule;

.field public static final enum NEVER:Lcom/sonyericsson/album/common/util/dependency/CachingRule;


# direct methods
.method private static synthetic $values()[Lcom/sonyericsson/album/common/util/dependency/CachingRule;
    .locals 3

    .line 11
    sget-object v0, Lcom/sonyericsson/album/common/util/dependency/CachingRule;->ALWAYS:Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    sget-object v1, Lcom/sonyericsson/album/common/util/dependency/CachingRule;->NEVER:Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    sget-object v2, Lcom/sonyericsson/album/common/util/dependency/CachingRule;->ALWAYS_BUT_REFRESH:Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    filled-new-array {v0, v1, v2}, [Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 13
    new-instance v0, Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    const-string v1, "ALWAYS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonyericsson/album/common/util/dependency/CachingRule;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonyericsson/album/common/util/dependency/CachingRule;->ALWAYS:Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    .line 15
    new-instance v0, Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    const-string v1, "NEVER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonyericsson/album/common/util/dependency/CachingRule;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonyericsson/album/common/util/dependency/CachingRule;->NEVER:Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    .line 17
    new-instance v0, Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    const-string v1, "ALWAYS_BUT_REFRESH"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonyericsson/album/common/util/dependency/CachingRule;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonyericsson/album/common/util/dependency/CachingRule;->ALWAYS_BUT_REFRESH:Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    .line 11
    invoke-static {}, Lcom/sonyericsson/album/common/util/dependency/CachingRule;->$values()[Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/album/common/util/dependency/CachingRule;->$VALUES:[Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 11
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonyericsson/album/common/util/dependency/CachingRule;
    .locals 1

    .line 11
    const-class v0, Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    return-object p0
.end method

.method public static values()[Lcom/sonyericsson/album/common/util/dependency/CachingRule;
    .locals 1

    .line 11
    sget-object v0, Lcom/sonyericsson/album/common/util/dependency/CachingRule;->$VALUES:[Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    invoke-virtual {v0}, [Lcom/sonyericsson/album/common/util/dependency/CachingRule;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    return-object v0
.end method

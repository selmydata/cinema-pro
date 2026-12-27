.class public final Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo;
.super Ljava/lang/Object;
.source "CameraSensorInfo.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u000cB\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u0008\u001a\n\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u00062\u0006\u0010\t\u001a\u00020\u0005H\u0007J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\t\u001a\u00020\u0005H\u0007R \u0010\u0003\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00070\u00060\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo;",
        "",
        "()V",
        "INFO_MAP",
        "",
        "",
        "",
        "Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;",
        "getInfo",
        "sensorName",
        "isSensorNameSupported",
        "",
        "Info",
        "SomcCinemaPro_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final INFO_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final INSTANCE:Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 24

    new-instance v0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo;->INSTANCE:Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo;

    .line 13
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo;->INFO_MAP:Ljava/util/Map;

    .line 17
    new-instance v8, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    const v1, 0x3fd9999a    # 1.7f

    .line 18
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const/16 v6, 0x18

    const/4 v7, 0x2

    const v2, 0x7f10015c

    const v3, 0x7f1001cc

    const/16 v5, 0x18

    move-object v1, v8

    .line 17
    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v8}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "SEM12BC6"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    const v2, 0x4019999a    # 2.4f

    .line 21
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v15, 0x3c

    const/16 v16, 0x3

    const v11, 0x7f100161

    const v12, 0x7f1001d3

    const/16 v14, 0x3c

    move-object v10, v1

    .line 20
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v3, "SEM12BC7"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    const v3, 0x400ccccd    # 2.2f

    .line 24
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v15, 0x10

    const/16 v16, 0x1

    const v11, 0x7f10015b

    const v12, 0x7f1001ca

    const/16 v14, 0x10

    move-object v10, v1

    .line 23
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v4, "SEM12BC8"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    const v4, 0x3ff33333    # 1.9f

    .line 28
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v15, 0x18

    const/16 v16, 0x2

    const v11, 0x7f10015c

    const v12, 0x7f1001cd

    const/16 v14, 0x18

    move-object v10, v1

    .line 27
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    .line 29
    new-instance v5, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 30
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v20

    const/16 v22, 0x30

    const/16 v23, 0x2

    const v18, 0x7f10015e

    const v19, 0x7f1001d0

    const/16 v21, 0x30

    move-object/from16 v17, v5

    .line 29
    invoke-direct/range {v17 .. v23}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    filled-new-array {v1, v5}, [Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    move-result-object v1

    .line 26
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 25
    const-string v4, "SEM52BC0"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 34
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v15, 0x10

    const/16 v16, 0x1

    const v11, 0x7f10015b

    const v12, 0x7f1001ca

    const/16 v14, 0x10

    move-object v10, v1

    .line 33
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v4, "SEM12BC9"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 37
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    move-object v10, v1

    .line 36
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v4, "SEM12BC5"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 40
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v15, 0x18

    const/16 v16, 0x2

    const v11, 0x7f10015c

    const v12, 0x7f1001cc

    const/16 v14, 0x18

    move-object v10, v1

    .line 39
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v4, "SEM12BC4"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    const v4, 0x40133333    # 2.3f

    .line 43
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const v5, 0x40333333    # 2.8f

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    const/4 v6, 0x2

    new-array v7, v6, [Ljava/lang/Float;

    const/4 v8, 0x0

    aput-object v4, v7, v8

    const/16 v17, 0x1

    aput-object v5, v7, v17

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v15, 0x7d

    const/16 v16, 0x3

    const v11, 0x7f100163

    const v12, 0x7f1001d6

    const/16 v14, 0x55

    move-object v10, v1

    .line 42
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 41
    const-string v7, "LGI12BC0"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    const/high16 v7, 0x40000000    # 2.0f

    .line 46
    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    new-array v6, v6, [Ljava/lang/Float;

    aput-object v7, v6, v8

    aput-object v10, v6, v17

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v15, 0x18

    const/16 v16, 0x2

    const v11, 0x7f10015c

    const v12, 0x7f1001ce

    const/16 v14, 0x18

    move-object v10, v1

    .line 45
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 44
    const-string v6, "SIP12BG0"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 49
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v15, 0x32

    const/16 v16, 0x3

    const v11, 0x7f10015f

    const v12, 0x7f1001d1

    const/16 v14, 0x32

    move-object v10, v1

    .line 48
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v6, "SEM12BS9"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 52
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v15, 0x10

    const/16 v16, 0x1

    const v11, 0x7f10015b

    const v12, 0x7f1001ca

    const/16 v14, 0x10

    move-object v10, v1

    .line 51
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v6, "SEM12BS8"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 55
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v15, 0x18

    const/16 v16, 0x2

    const v11, 0x7f10015c

    const v12, 0x7f1001cc

    const/16 v14, 0x18

    move-object v10, v1

    .line 54
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v6, "SEM12BC2"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 58
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v15, 0x10

    const/16 v16, 0x1

    const v11, 0x7f10015b

    const v12, 0x7f1001ca

    const/16 v14, 0x10

    move-object v10, v1

    .line 57
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v6, "SEM12BS7"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 62
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v15, 0x46

    const/16 v16, 0x3

    const v11, 0x7f100162

    const v12, 0x7f1001d4

    const/16 v14, 0x46

    move-object v10, v1

    .line 61
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    .line 63
    new-instance v4, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 64
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v20

    const/16 v22, 0x69

    const/16 v23, 0x3

    const v18, 0x7f10015a

    const v19, 0x7f1001c9

    const/16 v21, 0x69

    move-object/from16 v17, v4

    .line 63
    invoke-direct/range {v17 .. v23}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    filled-new-array {v1, v4}, [Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    move-result-object v1

    .line 60
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 59
    const-string v4, "LGI12BS0"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 68
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v15, 0x18

    const/16 v16, 0x2

    const v11, 0x7f10015c

    const v12, 0x7f1001cc

    const/16 v14, 0x18

    move-object v10, v1

    .line 67
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v4, "SEM12BC0"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 71
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v15, 0x46

    const/16 v16, 0x3

    const v11, 0x7f100162

    const v12, 0x7f1001d5

    const/16 v14, 0x46

    move-object v10, v1

    .line 70
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v4, "SEM20BS0"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 74
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v15, 0x10

    const/16 v16, 0x1

    const v11, 0x7f10015b

    const v12, 0x7f1001ca

    const/16 v14, 0x10

    move-object v10, v1

    .line 73
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v4, "SEM12BS5"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 77
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v15, 0x18

    const/16 v16, 0x2

    const v11, 0x7f10015c

    const v12, 0x7f1001cc

    const/16 v14, 0x18

    move-object v10, v1

    .line 76
    invoke-direct/range {v10 .. v16}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v4, "SEM12BC1"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 80
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    const/16 v10, 0x46

    const/4 v11, 0x3

    const v6, 0x7f100162

    const v7, 0x7f1001d5

    const/16 v9, 0x46

    move-object v5, v1

    .line 79
    invoke-direct/range {v5 .. v11}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v4, "SEM20BS1"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 83
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    const/16 v10, 0x10

    const/4 v11, 0x1

    const v6, 0x7f10015b

    const v7, 0x7f1001ca

    const/16 v9, 0x10

    move-object v5, v1

    .line 82
    invoke-direct/range {v5 .. v11}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v3, "SEM12BS6"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    const v3, 0x3fcccccd    # 1.6f

    .line 86
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    const/16 v9, 0x1a

    const/4 v10, 0x2

    const v5, 0x7f10015d

    const v6, 0x7f1001cf

    const/16 v8, 0x1a

    move-object v4, v1

    .line 85
    invoke-direct/range {v4 .. v10}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v4, "SEM12BW1"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 89
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    const/16 v10, 0x1a

    const/4 v11, 0x2

    const v6, 0x7f10015d

    const v7, 0x7f1001cf

    move-object v5, v1

    .line 88
    invoke-direct/range {v5 .. v11}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v4, "SEM12BC3"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 92
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    const/16 v10, 0x34

    const/4 v11, 0x3

    const v6, 0x7f100160

    const v7, 0x7f1001d2

    const/16 v9, 0x34

    move-object v5, v1

    .line 91
    invoke-direct/range {v5 .. v11}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v4, "SEM12BS4"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 95
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    const/16 v10, 0x1a

    const/4 v11, 0x2

    const v6, 0x7f10015d

    const v7, 0x7f1001cf

    const/16 v9, 0x1a

    move-object v5, v1

    .line 94
    invoke-direct/range {v5 .. v11}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v4, "SEM12BS1"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 98
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    const/16 v10, 0x34

    const/4 v11, 0x3

    const v6, 0x7f100160

    const v7, 0x7f1001d2

    const/16 v9, 0x34

    move-object v5, v1

    .line 97
    invoke-direct/range {v5 .. v11}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v4, "SEM12BS2"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 101
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    const/16 v10, 0x10

    const/4 v11, 0x1

    const v6, 0x7f10015b

    const v7, 0x7f1001cb

    const/16 v9, 0x10

    move-object v5, v1

    .line 100
    invoke-direct/range {v5 .. v11}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v4, "SUN13BS1"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 104
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    const/16 v10, 0x1a

    const/4 v11, 0x2

    const v6, 0x7f10015d

    const v7, 0x7f1001cf

    const/16 v9, 0x1a

    move-object v5, v1

    .line 103
    invoke-direct/range {v5 .. v11}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v3, "SEM12BW0"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 107
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    const/16 v9, 0x10

    const/4 v10, 0x1

    const v5, 0x7f10015b

    const v6, 0x7f1001cb

    const/16 v8, 0x10

    move-object v4, v1

    .line 106
    invoke-direct/range {v4 .. v10}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v3, "SOI20BS0"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 110
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    move-object v4, v1

    .line 109
    invoke-direct/range {v4 .. v10}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;-><init>(IILjava/util/List;III)V

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "SOI20BS2"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final getInfo(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "sensorName"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo;->INFO_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static final isSensorNameSupported(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "sensorName"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    move-object v0, p0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 136
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo;->INFO_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

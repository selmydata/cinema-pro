.class interface abstract Lcom/sonymobile/album/cinema/common/app/LazyLoader$Listener;
.super Ljava/lang/Object;
.source "LazyLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/app/LazyLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Listener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract onLoadCanceled(Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoader<",
            "TR;>;)V"
        }
    .end annotation
.end method

.method public abstract onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoader;",
            "TR;)V"
        }
    .end annotation
.end method

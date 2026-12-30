.class Lkm/mq4/side/MusicSource$Hint$1;
.super Ljava/lang/Object;
.source "MusicSource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MusicSource$Hint;->onAttachedToWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/MusicSource$Hint;


# direct methods
.method constructor <init>(Lkm/mq4/side/MusicSource$Hint;)V
    .registers 2

    .prologue
    .line 307
    iput-object p1, p0, Lkm/mq4/side/MusicSource$Hint$1;->this$0:Lkm/mq4/side/MusicSource$Hint;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .prologue
    .line 308
    # invokes: Lkm/mq4/side/MusicSource;->look()V
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$000()V

    return-void
.end method

.class Lkm/mq4/side/MusicFace$2$1;
.super Ljava/lang/Object;
.source "MusicFace.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MusicFace$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lkm/mq4/side/MusicFace$2;


# direct methods
.method constructor <init>(Lkm/mq4/side/MusicFace$2;)V
    .registers 2

    .prologue
    .line 140
    iput-object p1, p0, Lkm/mq4/side/MusicFace$2$1;->this$1:Lkm/mq4/side/MusicFace$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 140
    iget-object v0, p0, Lkm/mq4/side/MusicFace$2$1;->this$1:Lkm/mq4/side/MusicFace$2;

    iget-object v0, v0, Lkm/mq4/side/MusicFace$2;->this$0:Lkm/mq4/side/MusicFace;

    const/4 v1, 0x0

    # invokes: Lkm/mq4/side/MusicFace;->updateViz(Z)V
    invoke-static {v0, v1}, Lkm/mq4/side/MusicFace;->access$200(Lkm/mq4/side/MusicFace;Z)V

    return-void
.end method

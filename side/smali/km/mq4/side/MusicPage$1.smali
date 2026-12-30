.class Lkm/mq4/side/MusicPage$1;
.super Ljava/lang/Object;
.source "MusicPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/MusicPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/MusicPage;


# direct methods
.method constructor <init>(Lkm/mq4/side/MusicPage;)V
    .registers 2

    .prologue
    .line 31
    iput-object p1, p0, Lkm/mq4/side/MusicPage$1;->this$0:Lkm/mq4/side/MusicPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 32
    iget-object v0, p0, Lkm/mq4/side/MusicPage$1;->this$0:Lkm/mq4/side/MusicPage;

    # invokes: Lkm/mq4/side/MusicPage;->fill()V
    invoke-static {v0}, Lkm/mq4/side/MusicPage;->access$000(Lkm/mq4/side/MusicPage;)V

    return-void
.end method

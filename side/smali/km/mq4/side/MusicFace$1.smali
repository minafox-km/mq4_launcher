.class Lkm/mq4/side/MusicFace$1;
.super Ljava/lang/Object;
.source "MusicFace.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/MusicFace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/MusicFace;


# direct methods
.method constructor <init>(Lkm/mq4/side/MusicFace;)V
    .registers 2

    .prologue
    .line 74
    iput-object p1, p0, Lkm/mq4/side/MusicFace$1;->this$0:Lkm/mq4/side/MusicFace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 75
    iget-object v0, p0, Lkm/mq4/side/MusicFace$1;->this$0:Lkm/mq4/side/MusicFace;

    invoke-virtual {v0}, Lkm/mq4/side/MusicFace;->invalidate()V

    return-void
.end method

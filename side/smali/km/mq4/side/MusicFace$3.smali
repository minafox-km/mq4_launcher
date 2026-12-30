.class Lkm/mq4/side/MusicFace$3;
.super Ljava/lang/Object;
.source "MusicFace.java"

# interfaces
.implements Landroid/media/audiofx/Visualizer$OnDataCaptureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/MusicFace;->updateViz(Z)V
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
    .line 226
    iput-object p1, p0, Lkm/mq4/side/MusicFace$3;->this$0:Lkm/mq4/side/MusicFace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFftDataCapture(Landroid/media/audiofx/Visualizer;[BI)V
    .registers 5

    .prologue
    .line 228
    iget-object v0, p0, Lkm/mq4/side/MusicFace$3;->this$0:Lkm/mq4/side/MusicFace;

    # invokes: Lkm/mq4/side/MusicFace;->onFft([BI)V
    invoke-static {v0, p2, p3}, Lkm/mq4/side/MusicFace;->access$700(Lkm/mq4/side/MusicFace;[BI)V

    return-void
.end method

.method public onWaveFormDataCapture(Landroid/media/audiofx/Visualizer;[BI)V
    .registers 4

    .prologue
    .line 227
    return-void
.end method

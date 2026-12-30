.class Lcom/gen5w/launcher/render/MusicSource$4$1;
.super Ljava/lang/Object;
.source "MusicSource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/MusicSource$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/MusicSource$4;

.field final synthetic val$mode:I


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/MusicSource$4;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 269
    iput-object p1, p0, Lcom/gen5w/launcher/render/MusicSource$4$1;->this$0:Lcom/gen5w/launcher/render/MusicSource$4;

    iput p2, p0, Lcom/gen5w/launcher/render/MusicSource$4$1;->val$mode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 271
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->inFront()Z

    move-result v0

    if-eqz v0, :cond_b

    iget v0, p0, Lcom/gen5w/launcher/render/MusicSource$4$1;->val$mode:I

    # invokes: Lcom/gen5w/launcher/render/MusicSource;->screen(I)V
    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->access$1200(I)V

    .line 272
    :cond_b
    return-void
.end method

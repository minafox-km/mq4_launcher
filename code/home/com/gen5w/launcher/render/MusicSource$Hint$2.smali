.class Lcom/gen5w/launcher/render/MusicSource$Hint$2;
.super Ljava/lang/Object;
.source "MusicSource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/MusicSource$Hint;->hide()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/MusicSource$Hint;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/MusicSource$Hint;)V
    .registers 2

    .prologue
    .line 346
    iput-object p1, p0, Lcom/gen5w/launcher/render/MusicSource$Hint$2;->this$0:Lcom/gen5w/launcher/render/MusicSource$Hint;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 347
    iget-object v0, p0, Lcom/gen5w/launcher/render/MusicSource$Hint$2;->this$0:Lcom/gen5w/launcher/render/MusicSource$Hint;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/render/MusicSource$Hint;->setVisibility(I)V

    return-void
.end method

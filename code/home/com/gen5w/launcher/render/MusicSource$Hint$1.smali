.class Lcom/gen5w/launcher/render/MusicSource$Hint$1;
.super Ljava/lang/Object;
.source "MusicSource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/MusicSource$Hint;->onAttachedToWindow()V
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
    .line 313
    iput-object p1, p0, Lcom/gen5w/launcher/render/MusicSource$Hint$1;->this$0:Lcom/gen5w/launcher/render/MusicSource$Hint;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .prologue
    .line 314
    # invokes: Lcom/gen5w/launcher/render/MusicSource;->look()V
    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->access$000()V

    return-void
.end method

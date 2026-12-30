.class Lcom/gen5w/launcher/render/Setup$1;
.super Ljava/lang/Thread;
.source "Setup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/Setup;->ask()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/Setup;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/Setup;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 106
    iput-object p1, p0, Lcom/gen5w/launcher/render/Setup$1;->this$0:Lcom/gen5w/launcher/render/Setup;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 108
    :goto_0
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup$1;->this$0:Lcom/gen5w/launcher/render/Setup;

    # getter for: Lcom/gen5w/launcher/render/Setup;->asker:Ljava/lang/Thread;
    invoke-static {v0}, Lcom/gen5w/launcher/render/Setup;->access$000(Lcom/gen5w/launcher/render/Setup;)Ljava/lang/Thread;

    move-result-object v0

    if-ne v0, p0, :cond_14

    .line 109
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->fetch()Ljava/util/Map;

    move-result-object v1

    .line 110
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup$1;->this$0:Lcom/gen5w/launcher/render/Setup;

    # getter for: Lcom/gen5w/launcher/render/Setup;->asker:Ljava/lang/Thread;
    invoke-static {v0}, Lcom/gen5w/launcher/render/Setup;->access$000(Lcom/gen5w/launcher/render/Setup;)Ljava/lang/Thread;

    move-result-object v0

    if-eq v0, p0, :cond_15

    .line 116
    :cond_14
    return-void

    .line 111
    :cond_15
    iget-object v2, p0, Lcom/gen5w/launcher/render/Setup$1;->this$0:Lcom/gen5w/launcher/render/Setup;

    if-nez v1, :cond_48

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    :goto_1e
    # setter for: Lcom/gen5w/launcher/render/Setup;->data:Ljava/util/Map;
    invoke-static {v2, v0}, Lcom/gen5w/launcher/render/Setup;->access$102(Lcom/gen5w/launcher/render/Setup;Ljava/util/Map;)Ljava/util/Map;

    .line 112
    iget-object v2, p0, Lcom/gen5w/launcher/render/Setup$1;->this$0:Lcom/gen5w/launcher/render/Setup;

    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup$1;->this$0:Lcom/gen5w/launcher/render/Setup;

    # getter for: Lcom/gen5w/launcher/render/Setup;->data:Ljava/util/Map;
    invoke-static {v0}, Lcom/gen5w/launcher/render/Setup;->access$100(Lcom/gen5w/launcher/render/Setup;)Ljava/util/Map;

    move-result-object v3

    if-eqz v1, :cond_4a

    const/4 v0, 0x1

    :goto_2c
    iget-object v1, p0, Lcom/gen5w/launcher/render/Setup$1;->this$0:Lcom/gen5w/launcher/render/Setup;

    # getter for: Lcom/gen5w/launcher/render/Setup;->data:Ljava/util/Map;
    invoke-static {v1}, Lcom/gen5w/launcher/render/Setup;->access$100(Lcom/gen5w/launcher/render/Setup;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/render/ObdPage;->tyres(Ljava/util/Map;)[D

    move-result-object v1

    invoke-static {v3, v0, v1}, Lcom/gen5w/launcher/render/ObdPage;->state(Ljava/util/Map;Z[D)[Ljava/lang/String;

    move-result-object v0

    # setter for: Lcom/gen5w/launcher/render/Setup;->link:[Ljava/lang/String;
    invoke-static {v2, v0}, Lcom/gen5w/launcher/render/Setup;->access$202(Lcom/gen5w/launcher/render/Setup;[Ljava/lang/String;)[Ljava/lang/String;

    .line 113
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup$1;->this$0:Lcom/gen5w/launcher/render/Setup;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Setup;->postInvalidate()V

    .line 114
    const-wide/16 v0, 0x7d0

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    :cond_48
    move-object v0, v1

    .line 111
    goto :goto_1e

    .line 112
    :cond_4a
    const/4 v0, 0x0

    goto :goto_2c
.end method

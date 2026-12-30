.class Lcom/gen5w/launcher/render/StatusLine$3;
.super Ljava/lang/Thread;
.source "StatusLine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/StatusLine;->read(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/StatusLine;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/StatusLine;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 238
    iput-object p1, p0, Lcom/gen5w/launcher/render/StatusLine$3;->this$0:Lcom/gen5w/launcher/render/StatusLine;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    .line 240
    sget-boolean v0, Lcom/gen5w/launcher/render/StatusLine;->hands:Z

    if-nez v0, :cond_b

    sget v0, Lcom/gen5w/launcher/render/StatusLine;->level:I

    if-gez v0, :cond_b

    # invokes: Lcom/gen5w/launcher/render/StatusLine;->before()V
    invoke-static {}, Lcom/gen5w/launcher/render/StatusLine;->access$000()V

    .line 241
    :cond_b
    const-string v0, ""

    .line 242
    :goto_d
    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine$3;->this$0:Lcom/gen5w/launcher/render/StatusLine;

    # getter for: Lcom/gen5w/launcher/render/StatusLine;->reader:Ljava/lang/Thread;
    invoke-static {v1}, Lcom/gen5w/launcher/render/StatusLine;->access$100(Lcom/gen5w/launcher/render/StatusLine;)Ljava/lang/Thread;

    move-result-object v1

    if-ne v1, p0, :cond_88

    .line 243
    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine$3;->this$0:Lcom/gen5w/launcher/render/StatusLine;

    invoke-virtual {v1}, Lcom/gen5w/launcher/render/StatusLine;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/gen5w/launcher/render/MusicSource;->watch(Landroid/content/Context;Z)V

    .line 244
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->fetch()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/render/StatusLine;->obdOf(Ljava/util/Map;)I

    move-result v1

    sput v1, Lcom/gen5w/launcher/render/StatusLine;->obd:I

    .line 245
    # invokes: Lcom/gen5w/launcher/render/StatusLine;->routes()Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/StatusLine;->access$200()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/render/StatusLine;->route(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/render/StatusLine;->netOf(Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/gen5w/launcher/render/StatusLine;->net:I

    .line 246
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget v2, Lcom/gen5w/launcher/render/StatusLine;->obd:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/gen5w/launcher/render/StatusLine;->net:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->linked()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->linked()I

    move-result v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-static {v2, v4, v5}, Lcom/gen5w/launcher/render/StatusLine;->known(IJ)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 247
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_81

    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine$3;->this$0:Lcom/gen5w/launcher/render/StatusLine;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/StatusLine;->postInvalidate()V

    .line 249
    :cond_81
    const-wide/16 v2, 0xfa0

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    move-object v0, v1

    .line 250
    goto :goto_d

    .line 251
    :cond_88
    return-void
.end method

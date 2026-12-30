.class final Lkm/mq4/side/MusicSource$Check;
.super Ljava/lang/Object;
.source "MusicSource.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/MusicSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Check"
.end annotation


# instance fields
.field private final id:I

.field private final mode:I

.field private final step:I

.field private final to:I


# direct methods
.method constructor <init>(IIII)V
    .registers 5

    .prologue
    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 174
    iput p1, p0, Lkm/mq4/side/MusicSource$Check;->id:I

    .line 175
    iput p2, p0, Lkm/mq4/side/MusicSource$Check;->to:I

    .line 176
    iput p3, p0, Lkm/mq4/side/MusicSource$Check;->mode:I

    .line 177
    iput p4, p0, Lkm/mq4/side/MusicSource$Check;->step:I

    .line 178
    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    .line 181
    iget v0, p0, Lkm/mq4/side/MusicSource$Check;->id:I

    # getter for: Lkm/mq4/side/MusicSource;->turn:I
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$600()I

    move-result v1

    if-eq v0, v1, :cond_9

    .line 193
    :goto_8
    return-void

    .line 182
    :cond_9
    # invokes: Lkm/mq4/side/MusicSource;->look()V
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$000()V

    .line 183
    # getter for: Lkm/mq4/side/MusicSource;->now:I
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$200()I

    move-result v0

    invoke-static {v0}, Lkm/mq4/side/MusicSource;->slotOf(I)I

    move-result v0

    iget v1, p0, Lkm/mq4/side/MusicSource$Check;->to:I

    if-ne v0, v1, :cond_65

    const/4 v0, 0x1

    .line 184
    :goto_19
    iget v1, p0, Lkm/mq4/side/MusicSource$Check;->step:I

    if-nez v1, :cond_48

    iget v1, p0, Lkm/mq4/side/MusicSource$Check;->mode:I

    const/16 v2, 0x73

    if-ne v1, v2, :cond_48

    if-nez v0, :cond_48

    .line 185
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CarPlay: play (mode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    # getter for: Lkm/mq4/side/MusicSource;->now:I
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$200()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lkm/mq4/side/MusicSource;->note(Ljava/lang/String;)V
    invoke-static {v1}, Lkm/mq4/side/MusicSource;->access$700(Ljava/lang/String;)V

    .line 186
    invoke-static {}, Lkm/mq4/side/MediaFeed;->play()V

    .line 189
    :cond_48
    :try_start_48
    # getter for: Lkm/mq4/side/MusicSource;->app:Landroid/content/Context;
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$800()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.hkmc.request.widgetupdate"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_56
    .catch Ljava/lang/Throwable; {:try_start_48 .. :try_end_56} :catch_80

    .line 191
    :goto_56
    if-nez v0, :cond_5d

    iget v1, p0, Lkm/mq4/side/MusicSource$Check;->step:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_67

    :cond_5d
    iget v1, p0, Lkm/mq4/side/MusicSource$Check;->id:I

    iget v2, p0, Lkm/mq4/side/MusicSource$Check;->to:I

    # invokes: Lkm/mq4/side/MusicSource;->done(IIZ)V
    invoke-static {v1, v2, v0}, Lkm/mq4/side/MusicSource;->access$400(IIZ)V

    goto :goto_8

    .line 183
    :cond_65
    const/4 v0, 0x0

    goto :goto_19

    .line 192
    :cond_67
    # getter for: Lkm/mq4/side/MusicSource;->worker:Landroid/os/Handler;
    invoke-static {}, Lkm/mq4/side/MusicSource;->access$500()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lkm/mq4/side/MusicSource$Check;

    iget v2, p0, Lkm/mq4/side/MusicSource$Check;->id:I

    iget v3, p0, Lkm/mq4/side/MusicSource$Check;->to:I

    iget v4, p0, Lkm/mq4/side/MusicSource$Check;->mode:I

    iget v5, p0, Lkm/mq4/side/MusicSource$Check;->step:I

    add-int/lit8 v5, v5, 0x1

    invoke-direct {v1, v2, v3, v4, v5}, Lkm/mq4/side/MusicSource$Check;-><init>(IIII)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_8

    .line 190
    :catch_80
    move-exception v1

    goto :goto_56
.end method

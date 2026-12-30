.class Lcom/gen5w/launcher/render/KmPaint$1;
.super Ljava/lang/Object;
.source "KmPaint.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmPaint;->open(Landroid/view/View;Landroid/graphics/SurfaceTexture;II)Landroid/view/Surface;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$done:[Z

.field final synthetic val$p:Lcom/gen5w/launcher/render/KmPaint;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/KmPaint;[Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 184
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmPaint$1;->val$p:Lcom/gen5w/launcher/render/KmPaint;

    iput-object p2, p0, Lcom/gen5w/launcher/render/KmPaint$1;->val$done:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 187
    .line 189
    :try_start_1
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint$1;->val$p:Lcom/gen5w/launcher/render/KmPaint;

    # invokes: Lcom/gen5w/launcher/render/KmPaint;->start()Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPaint;->access$000(Lcom/gen5w/launcher/render/KmPaint;)Z
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_6} :catch_2a

    move-result v0

    .line 193
    :goto_7
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmPaint$1;->val$done:[Z

    monitor-enter v2

    .line 194
    :try_start_a
    iget-object v3, p0, Lcom/gen5w/launcher/render/KmPaint$1;->val$done:[Z

    const/4 v4, 0x1

    aget-boolean v3, v3, v4

    if-eqz v3, :cond_48

    .line 198
    :goto_11
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint$1;->val$done:[Z

    const/4 v3, 0x0

    aput-boolean v1, v0, v3

    .line 199
    if-nez v1, :cond_1d

    .line 200
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint$1;->val$p:Lcom/gen5w/launcher/render/KmPaint;

    # invokes: Lcom/gen5w/launcher/render/KmPaint;->stop()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPaint;->access$100(Lcom/gen5w/launcher/render/KmPaint;)V

    .line 202
    :cond_1d
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint$1;->val$done:[Z

    const/4 v1, 0x1

    const/4 v3, 0x1

    aput-boolean v3, v0, v1

    .line 203
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmPaint$1;->val$done:[Z

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 204
    monitor-exit v2
    :try_end_29
    .catchall {:try_start_a .. :try_end_29} :catchall_45

    .line 205
    return-void

    .line 190
    :catch_2a
    move-exception v0

    .line 191
    const-string v2, "KmMap"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "paint: start: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v1

    goto :goto_7

    .line 204
    :catchall_45
    move-exception v0

    :try_start_46
    monitor-exit v2
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_45

    throw v0

    :cond_48
    move v1, v0

    goto :goto_11
.end method

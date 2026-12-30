.class Lcom/gen5w/launcher/svc/PreferredHomeHelper$1;
.super Ljava/lang/Object;
.source "PreferredHomeHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/PreferredHomeHelper;->runCommandCapture([Ljava/lang/String;J)Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$readerRef:Ljava/io/BufferedReader;

.field final synthetic val$sb:Ljava/lang/StringBuilder;


# direct methods
.method constructor <init>(Ljava/io/BufferedReader;Ljava/lang/StringBuilder;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 393
    iput-object p1, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper$1;->val$readerRef:Ljava/io/BufferedReader;

    iput-object p2, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper$1;->val$sb:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 398
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper$1;->val$readerRef:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_33

    .line 399
    iget-object v1, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper$1;->val$sb:Ljava/lang/StringBuilder;

    monitor-enter v1
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_b} :catch_32

    .line 400
    :try_start_b
    iget-object v2, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper$1;->val$sb:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/16 v3, 0x5dc

    if-ge v2, v3, :cond_2d

    .line 401
    iget-object v2, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper$1;->val$sb:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_24

    iget-object v2, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper$1;->val$sb:Ljava/lang/StringBuilder;

    const-string v3, " | "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 402
    :cond_24
    iget-object v2, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper$1;->val$sb:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 404
    :cond_2d
    monitor-exit v1

    goto :goto_0

    :catchall_2f
    move-exception v0

    monitor-exit v1
    :try_end_31
    .catchall {:try_start_b .. :try_end_31} :catchall_2f

    :try_start_31
    throw v0
    :try_end_32
    .catch Ljava/lang/Throwable; {:try_start_31 .. :try_end_32} :catch_32

    .line 406
    :catch_32
    move-exception v0

    .line 408
    :cond_33
    return-void
.end method

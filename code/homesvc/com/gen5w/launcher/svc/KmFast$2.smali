.class Lcom/gen5w/launcher/svc/KmFast$2;
.super Ljava/lang/Thread;
.source "KmFast.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmFast;->carplay()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$was:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .prologue
    .line 468
    iput p2, p0, Lcom/gen5w/launcher/svc/KmFast$2;->val$was:I

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 471
    const-wide/32 v0, 0xafc8

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 472
    const-string v0, "com.daudio.app.dipo"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmFast;->pid(Ljava/lang/String;)I

    move-result v0

    .line 473
    iget v1, p0, Lcom/gen5w/launcher/svc/KmFast$2;->val$was:I

    if-lez v1, :cond_25

    iget v1, p0, Lcom/gen5w/launcher/svc/KmFast$2;->val$was:I

    if-eq v0, v1, :cond_25

    .line 474
    const-string v0, "CarPlay app went down, left to the car from now on"

    # invokes: Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmFast;->access$200(Ljava/lang/String;)V

    .line 476
    :try_start_19
    new-instance v0, Ljava/io/FileOutputStream;

    # getter for: Lcom/gen5w/launcher/svc/KmFast;->FAILED2:Ljava/io/File;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->access$300()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_19 .. :try_end_25} :catch_26

    .line 481
    :cond_25
    :goto_25
    return-void

    .line 477
    :catch_26
    move-exception v0

    .line 478
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmFast;->access$200(Ljava/lang/String;)V

    goto :goto_25
.end method

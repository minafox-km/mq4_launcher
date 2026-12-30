.class Lcom/gen5w/launcher/svc/KmRoad$Tyres$1;
.super Ljava/lang/Thread;
.source "KmRoad.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmRoad$Tyres;->read(I)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ms:I

.field final synthetic val$s:Landroid/net/LocalSocket;


# direct methods
.method constructor <init>(Ljava/lang/String;ILandroid/net/LocalSocket;)V
    .registers 4

    .prologue
    .line 404
    iput p2, p0, Lcom/gen5w/launcher/svc/KmRoad$Tyres$1;->val$ms:I

    iput-object p3, p0, Lcom/gen5w/launcher/svc/KmRoad$Tyres$1;->val$s:Landroid/net/LocalSocket;

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 407
    iget v0, p0, Lcom/gen5w/launcher/svc/KmRoad$Tyres$1;->val$ms:I

    int-to-long v0, v0

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 409
    :try_start_6
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmRoad$Tyres$1;->val$s:Landroid/net/LocalSocket;

    invoke-virtual {v0}, Landroid/net/LocalSocket;->shutdownInput()V
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_b} :catch_c

    .line 412
    :goto_b
    return-void

    .line 410
    :catch_c
    move-exception v0

    goto :goto_b
.end method

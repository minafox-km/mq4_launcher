.class Lcom/gen5w/launcher/svc/KmKeep$1;
.super Ljava/lang/Thread;
.source "KmKeep.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmKeep;->back(Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$p:Ljava/lang/Process;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Process;)V
    .registers 3

    .prologue
    .line 56
    iput-object p2, p0, Lcom/gen5w/launcher/svc/KmKeep$1;->val$p:Ljava/lang/Process;

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 60
    const-wide/32 v0, 0x9c40

    :try_start_3
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 61
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmKeep$1;->val$p:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_b} :catch_c

    .line 65
    :goto_b
    return-void

    .line 62
    :catch_c
    move-exception v0

    goto :goto_b
.end method

.class Lcom/gen5w/launcher/svc/KmCaller$2;
.super Ljava/lang/Thread;
.source "KmCaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmCaller;->follow(Lcom/gen5w/launcher/svc/KmCaller$Told;)V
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
    .line 90
    iput-object p2, p0, Lcom/gen5w/launcher/svc/KmCaller$2;->val$p:Ljava/lang/Process;

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 93
    const-wide/32 v0, 0x1b7740

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 94
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmCaller$2;->val$p:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 95
    return-void
.end method

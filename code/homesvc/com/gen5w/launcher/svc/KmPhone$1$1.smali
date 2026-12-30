.class Lcom/gen5w/launcher/svc/KmPhone$1$1;
.super Ljava/lang/Thread;
.source "KmPhone.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmPhone$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/svc/KmPhone$1;

.field final synthetic val$o:Lcom/gen5w/launcher/svc/KmOut;

.field final synthetic val$s:Landroid/net/LocalSocket;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/svc/KmPhone$1;Ljava/lang/String;Landroid/net/LocalSocket;Lcom/gen5w/launcher/svc/KmOut;)V
    .registers 5

    .prologue
    .line 63
    iput-object p1, p0, Lcom/gen5w/launcher/svc/KmPhone$1$1;->this$0:Lcom/gen5w/launcher/svc/KmPhone$1;

    iput-object p3, p0, Lcom/gen5w/launcher/svc/KmPhone$1$1;->val$s:Landroid/net/LocalSocket;

    iput-object p4, p0, Lcom/gen5w/launcher/svc/KmPhone$1$1;->val$o:Lcom/gen5w/launcher/svc/KmOut;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 66
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmPhone$1$1;->val$s:Landroid/net/LocalSocket;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmPhone$1$1;->val$o:Lcom/gen5w/launcher/svc/KmOut;

    # invokes: Lcom/gen5w/launcher/svc/KmPhone;->listen(Landroid/net/LocalSocket;Lcom/gen5w/launcher/svc/KmOut;)V
    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/KmPhone;->access$100(Landroid/net/LocalSocket;Lcom/gen5w/launcher/svc/KmOut;)V

    .line 67
    return-void
.end method

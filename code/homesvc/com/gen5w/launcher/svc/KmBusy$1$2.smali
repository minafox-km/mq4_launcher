.class Lcom/gen5w/launcher/svc/KmBusy$1$2;
.super Ljava/lang/Thread;
.source "KmBusy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmBusy$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/svc/KmBusy$1;

.field final synthetic val$b:Lcom/gen5w/launcher/svc/KmBusy;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/svc/KmBusy$1;Ljava/lang/String;Lcom/gen5w/launcher/svc/KmBusy;)V
    .registers 4

    .prologue
    .line 79
    iput-object p1, p0, Lcom/gen5w/launcher/svc/KmBusy$1$2;->this$0:Lcom/gen5w/launcher/svc/KmBusy$1;

    iput-object p3, p0, Lcom/gen5w/launcher/svc/KmBusy$1$2;->val$b:Lcom/gen5w/launcher/svc/KmBusy;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 82
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmBusy$1$2;->val$b:Lcom/gen5w/launcher/svc/KmBusy;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmBusy;->allBack()V

    .line 83
    return-void
.end method

.class Lcom/gen5w/launcher/svc/KmBusy$1$1;
.super Ljava/lang/Object;
.source "KmBusy.java"

# interfaces
.implements Lcom/gen5w/launcher/svc/KmBusy$Behind;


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


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/svc/KmBusy$1;)V
    .registers 2

    .prologue
    .line 73
    iput-object p1, p0, Lcom/gen5w/launcher/svc/KmBusy$1$1;->this$0:Lcom/gen5w/launcher/svc/KmBusy$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public set(II)V
    .registers 3

    .prologue
    .line 76
    invoke-static {p1, p2}, Landroid/os/Process;->setThreadPriority(II)V

    .line 77
    return-void
.end method

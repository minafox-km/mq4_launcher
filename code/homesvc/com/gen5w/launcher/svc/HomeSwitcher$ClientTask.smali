.class final Lcom/gen5w/launcher/svc/HomeSwitcher$ClientTask;
.super Ljava/lang/Object;
.source "HomeSwitcher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/HomeSwitcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ClientTask"
.end annotation


# instance fields
.field private final client:Landroid/net/LocalSocket;

.field final synthetic this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/svc/HomeSwitcher;Landroid/net/LocalSocket;)V
    .registers 3

    .prologue
    .line 1318
    iput-object p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$ClientTask;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1319
    iput-object p2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$ClientTask;->client:Landroid/net/LocalSocket;

    .line 1320
    return-void
.end method


# virtual methods
.method closeQuietly()V
    .registers 2

    .prologue
    .line 1328
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$ClientTask;->client:Landroid/net/LocalSocket;

    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    .line 1329
    return-void
.end method

.method public run()V
    .registers 3

    .prologue
    .line 1324
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$ClientTask;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$ClientTask;->client:Landroid/net/LocalSocket;

    # invokes: Lcom/gen5w/launcher/svc/HomeSwitcher;->handleClient(Landroid/net/LocalSocket;)V
    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$3100(Lcom/gen5w/launcher/svc/HomeSwitcher;Landroid/net/LocalSocket;)V

    .line 1325
    return-void
.end method

.class Lcom/gen5w/launcher/MainActivity$14;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/MainActivity;->requestWindowModeRecreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/MainActivity;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/MainActivity;)V
    .registers 2

    .line 827
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$14;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 830
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$14;->this$0:Lcom/gen5w/launcher/MainActivity;

    const/4 v1, 0x0

    # setter for: Lcom/gen5w/launcher/MainActivity;->recreatePending:Z
    invoke-static {v0, v1}, Lcom/gen5w/launcher/MainActivity;->access$2002(Lcom/gen5w/launcher/MainActivity;Z)Z

    .line 831
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$14;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_13

    .line 832
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$14;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-virtual {v0}, Lcom/gen5w/launcher/MainActivity;->recreate()V

    :cond_13
    return-void
.end method

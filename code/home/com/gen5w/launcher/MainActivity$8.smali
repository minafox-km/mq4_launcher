.class Lcom/gen5w/launcher/MainActivity$8;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/MainActivity;->openEnginePanel()V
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

    .line 522
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$8;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 525
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$8;->this$0:Lcom/gen5w/launcher/MainActivity;

    # invokes: Lcom/gen5w/launcher/MainActivity;->syncHomeAnimationsAndOverlayState()V
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$1700(Lcom/gen5w/launcher/MainActivity;)V

    return-void
.end method

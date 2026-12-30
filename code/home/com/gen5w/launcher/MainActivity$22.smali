.class Lcom/gen5w/launcher/MainActivity$22;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/MainActivity;->buildDeadmanBanner()V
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

    .line 1157
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$22;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 1160
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$22;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->soundPlayer:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    invoke-static {v0}, Lcom/gen5w/launcher/MainActivity;->access$3400(Lcom/gen5w/launcher/MainActivity;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->playClick(Landroid/view/View;)V

    .line 1161
    iget-object p1, p0, Lcom/gen5w/launcher/MainActivity$22;->this$0:Lcom/gen5w/launcher/MainActivity;

    const-string v0, "CONFIRM"

    # invokes: Lcom/gen5w/launcher/MainActivity;->pollSwitcher(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/gen5w/launcher/MainActivity;->access$800(Lcom/gen5w/launcher/MainActivity;Ljava/lang/String;)V

    return-void
.end method

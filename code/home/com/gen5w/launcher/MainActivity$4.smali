.class Lcom/gen5w/launcher/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/gen5w/launcher/ipc/DriveModeStore$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/MainActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 147
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$4;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDriveModeChanged(Ljava/lang/String;)V
    .registers 3

    .line 150
    iget-object v0, p0, Lcom/gen5w/launcher/MainActivity$4;->this$0:Lcom/gen5w/launcher/MainActivity;

    # invokes: Lcom/gen5w/launcher/MainActivity;->applyDriveModePalette(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/gen5w/launcher/MainActivity;->access$1000(Lcom/gen5w/launcher/MainActivity;Ljava/lang/String;)V

    return-void
.end method

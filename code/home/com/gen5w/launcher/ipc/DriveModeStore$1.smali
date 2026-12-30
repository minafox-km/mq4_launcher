.class Lcom/gen5w/launcher/ipc/DriveModeStore$1;
.super Landroid/database/ContentObserver;
.source "DriveModeStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ipc/DriveModeStore;->start(Landroid/content/Context;Lcom/gen5w/launcher/ipc/DriveModeStore$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .registers 2

    .line 48
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    const/4 p1, 0x1

    .line 51
    # invokes: Lcom/gen5w/launcher/ipc/DriveModeStore;->read(Z)V
    invoke-static {p1}, Lcom/gen5w/launcher/ipc/DriveModeStore;->access$000(Z)V

    return-void
.end method

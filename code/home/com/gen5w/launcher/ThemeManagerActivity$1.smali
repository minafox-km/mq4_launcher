.class Lcom/gen5w/launcher/ThemeManagerActivity$1;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ThemeManagerActivity;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity;)V
    .registers 2

    .line 128
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$1;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 131
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$1;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->resumed:Z
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$000(Lcom/gen5w/launcher/ThemeManagerActivity;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 132
    :cond_9
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$1;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$100(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$1;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->switcherDialog:Lcom/gen5w/launcher/SwitcherOverlayDialog;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$100(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/SwitcherOverlayDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->getVisibility()I

    move-result v0

    if-nez v0, :cond_27

    const-string v0, "STATUS"

    .line 133
    new-instance v1, Lcom/gen5w/launcher/ThemeManagerActivity$1$1;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$1$1;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity$1;)V

    invoke-static {v0, v1}, Lcom/gen5w/launcher/ipc/SwitcherClient;->sendAsync(Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$Callback;)V

    .line 143
    :cond_27
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$1;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->mainHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$400(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

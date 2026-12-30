.class interface abstract Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;
.super Ljava/lang/Object;
.source "SwitcherOverlayDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/SwitcherOverlayDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Actions"
.end annotation


# virtual methods
.method public abstract getCurrentPack()Lcom/gen5w/launcher/model/ThemePack;
.end method

.method public abstract getPackSourceMode()Ljava/lang/String;
.end method

.method public abstract onCloseRequested()V
.end method

.method public abstract onOpenStockTesterRequested()V
.end method

.method public abstract onOpenThemesRequested()V
.end method

.method public abstract onSendSwitcherCmd(Ljava/lang/String;)V
.end method

.method public abstract onSwitchPackSourceAndReload()V
.end method

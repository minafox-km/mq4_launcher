.class Lcom/gen5w/launcher/ThemeManagerActivity$44;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Lcom/gen5w/launcher/ThemedSettingsLabOverlay$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;->openThemedSettingsLabOverlay()V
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

    .line 1946
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$44;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCloseRequested()V
    .registers 3

    .line 1949
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$44;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$1400(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 1950
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$44;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->themedSettingsLab:Lcom/gen5w/launcher/ThemedSettingsLabOverlay;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$1400(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/ThemedSettingsLabOverlay;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/ThemedSettingsLabOverlay;->setVisibility(I)V

    :cond_13
    return-void
.end method

.class Lcom/gen5w/launcher/ThemeManagerActivity$18;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;->importUsbZipAsync(Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity;Landroid/content/Context;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V
    .registers 4

    .line 743
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$18;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$18;->val$appCtx:Landroid/content/Context;

    iput-object p3, p0, Lcom/gen5w/launcher/ThemeManagerActivity$18;->val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 747
    :try_start_0
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$18;->val$appCtx:Landroid/content/Context;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$18;->val$entry:Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    iget-object v1, v1, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->zipFile:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/ThemePackManager;->importFromUsbZipAndActivate(Landroid/content/Context;Ljava/io/File;)Lcom/gen5w/launcher/model/ThemePack;

    .line 748
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$18;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->mainHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$400(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gen5w/launcher/ThemeManagerActivity$18$1;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$18$1;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity$18;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_17} :catch_18

    goto :goto_27

    :catch_18
    move-exception v0

    .line 758
    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$18;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->mainHandler:Landroid/os/Handler;
    invoke-static {v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$400(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/gen5w/launcher/ThemeManagerActivity$18$2;

    invoke-direct {v2, p0, v0}, Lcom/gen5w/launcher/ThemeManagerActivity$18$2;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity$18;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_27
    return-void
.end method

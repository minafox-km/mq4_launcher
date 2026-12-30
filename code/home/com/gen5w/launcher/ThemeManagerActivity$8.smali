.class Lcom/gen5w/launcher/ThemeManagerActivity$8;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;->reloadInstalledPacks()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$seq:I


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity;Landroid/content/Context;I)V
    .registers 4

    .line 433
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8;->val$appCtx:Landroid/content/Context;

    iput p3, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8;->val$seq:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 436
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8;->val$appCtx:Landroid/content/Context;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8;->val$appCtx:Landroid/content/Context;

    const-string v2, "gen5w_launcher_prefs"

    const/4 v3, 0x0

    .line 438
    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "theme_pack_source"

    const-string v3, "auto"

    .line 439
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 436
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/ThemePackLoader;->load(Landroid/content/Context;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object v4

    .line 440
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8;->val$appCtx:Landroid/content/Context;

    invoke-static {v0}, Lcom/gen5w/launcher/render/ThemePackManager;->getAvailableInternalBytes(Landroid/content/Context;)J

    move-result-wide v0

    const-wide/32 v2, 0x100000

    div-long v5, v0, v2

    .line 441
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8;->val$appCtx:Landroid/content/Context;

    invoke-static {v0}, Lcom/gen5w/launcher/render/ThemePackManager;->discoverAllPacks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v7

    .line 442
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$8;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->mainHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$400(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;

    move-object v2, v1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/gen5w/launcher/ThemeManagerActivity$8$1;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity$8;Lcom/gen5w/launcher/model/ThemePack;JLjava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

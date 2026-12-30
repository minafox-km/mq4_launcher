.class Lcom/gen5w/launcher/ThemeManagerActivity$40;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;->startStoreDownload(Lcom/gen5w/launcher/store/StoreThemeListing;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

.field final synthetic val$activateNow:Z

.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$dlSeq:I

.field final synthetic val$listing:Lcom/gen5w/launcher/store/StoreThemeListing;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity;Landroid/content/Context;Lcom/gen5w/launcher/store/StoreThemeListing;IZ)V
    .registers 6

    .line 1684
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$appCtx:Landroid/content/Context;

    iput-object p3, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$listing:Lcom/gen5w/launcher/store/StoreThemeListing;

    iput p4, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$dlSeq:I

    iput-boolean p5, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$activateNow:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 1687
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$appCtx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "store_downloads"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1688
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_16

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1689
    :cond_16
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$listing:Lcom/gen5w/launcher/store/StoreThemeListing;

    iget-object v3, v3, Lcom/gen5w/launcher/store/StoreThemeListing;->id:Ljava/lang/String;

    invoke-static {v3}, Lcom/gen5w/launcher/render/ThemePackManager;->sanitizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$dlSeq:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "_dl.zip"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1691
    :try_start_3e
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$appCtx:Landroid/content/Context;

    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$listing:Lcom/gen5w/launcher/store/StoreThemeListing;

    iget-wide v2, v2, Lcom/gen5w/launcher/store/StoreThemeListing;->fileSizeBytes:J

    invoke-static {v0, v2, v3}, Lcom/gen5w/launcher/render/ThemePackManager;->ensureSpaceForDownload(Landroid/content/Context;J)V

    .line 1692
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->storeClient:Lcom/gen5w/launcher/store/ThemeStoreClient;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3200(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/store/ThemeStoreClient;

    move-result-object v2

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$listing:Lcom/gen5w/launcher/store/StoreThemeListing;

    iget-object v3, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->downloadUrl:Ljava/lang/String;

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$listing:Lcom/gen5w/launcher/store/StoreThemeListing;

    iget-object v5, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->sha256:Ljava/lang/String;

    new-instance v6, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;

    invoke-direct {v6, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity$40;)V

    new-instance v7, Lcom/gen5w/launcher/ThemeManagerActivity$40$2;

    invoke-direct {v7, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$40$2;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity$40;)V

    move-object v4, v1

    invoke-virtual/range {v2 .. v7}, Lcom/gen5w/launcher/store/ThemeStoreClient;->downloadPackageStreamed(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Lcom/gen5w/launcher/store/ThemeStoreClient$ProgressListener;Lcom/gen5w/launcher/store/ThemeStoreClient$CancelFlag;)V

    .line 1735
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->mainHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$400(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/gen5w/launcher/ThemeManagerActivity$40$3;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/ThemeManagerActivity$40$3;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity$40;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1747
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$appCtx:Landroid/content/Context;

    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$listing:Lcom/gen5w/launcher/store/StoreThemeListing;

    iget-boolean v3, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$activateNow:Z

    invoke-static {v0, v1, v2, v3}, Lcom/gen5w/launcher/render/ThemePackManager;->installDownloadedZip(Landroid/content/Context;Ljava/io/File;Lcom/gen5w/launcher/store/StoreThemeListing;Z)Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;

    move-result-object v0

    .line 1753
    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->mainHandler:Landroid/os/Handler;
    invoke-static {v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$400(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;

    invoke-direct {v3, p0, v0}, Lcom/gen5w/launcher/ThemeManagerActivity$40$4;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity$40;Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_89
    .catch Ljava/lang/Throwable; {:try_start_3e .. :try_end_89} :catch_92
    .catchall {:try_start_3e .. :try_end_89} :catchall_90

    .line 1800
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_aa

    goto :goto_a7

    :catchall_90
    move-exception v0

    goto :goto_ab

    :catch_92
    move-exception v0

    .line 1780
    :try_start_93
    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->mainHandler:Landroid/os/Handler;
    invoke-static {v2}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$400(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/gen5w/launcher/ThemeManagerActivity$40$5;

    invoke-direct {v3, p0, v0}, Lcom/gen5w/launcher/ThemeManagerActivity$40$5;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity$40;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_a1
    .catchall {:try_start_93 .. :try_end_a1} :catchall_90

    .line 1800
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_aa

    .line 1801
    :goto_a7
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_aa
    return-void

    .line 1800
    :goto_ab
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_b4

    .line 1801
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 1803
    :cond_b4
    throw v0
.end method

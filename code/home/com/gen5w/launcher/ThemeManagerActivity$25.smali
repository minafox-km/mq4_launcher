.class Lcom/gen5w/launcher/ThemeManagerActivity$25;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity;->fetchStoreCatalogAsync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

.field final synthetic val$catParam:Ljava/lang/String;

.field final synthetic val$qParam:Ljava/lang/String;

.field final synthetic val$seq:I


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    .line 977
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    iput-object p2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->val$catParam:Ljava/lang/String;

    iput-object p3, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->val$qParam:Ljava/lang/String;

    iput p4, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->val$seq:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 980
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->storeClient:Lcom/gen5w/launcher/store/ThemeStoreClient;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$3200(Lcom/gen5w/launcher/ThemeManagerActivity;)Lcom/gen5w/launcher/store/ThemeStoreClient;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->val$catParam:Ljava/lang/String;

    iget-object v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->val$qParam:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/gen5w/launcher/store/ThemeStoreClient;->fetchCatalog(Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;

    move-result-object v0

    .line 981
    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$25;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->mainHandler:Landroid/os/Handler;
    invoke-static {v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$400(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;

    invoke-direct {v2, p0, v0}, Lcom/gen5w/launcher/ThemeManagerActivity$25$1;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity$25;Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

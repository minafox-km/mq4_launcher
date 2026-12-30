.class Lcom/gen5w/launcher/ThemeManagerActivity$40$2;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Lcom/gen5w/launcher/store/ThemeStoreClient$CancelFlag;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity$40;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity$40;)V
    .registers 2

    .line 1728
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$2;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isCancelled()Z
    .registers 3

    .line 1731
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$2;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->downloadCancelRequested:Z
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4200(Lcom/gen5w/launcher/ThemeManagerActivity;)Z

    move-result v0

    if-nez v0, :cond_1b

    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$2;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->val$dlSeq:I

    iget-object v1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$2;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v1, v1, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->activeDownloadSeq:I
    invoke-static {v1}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$4600(Lcom/gen5w/launcher/ThemeManagerActivity;)I

    move-result v1

    if-eq v0, v1, :cond_19

    goto :goto_1b

    :cond_19
    const/4 v0, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 v0, 0x1

    :goto_1c
    return v0
.end method

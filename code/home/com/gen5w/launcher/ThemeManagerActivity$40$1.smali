.class Lcom/gen5w/launcher/ThemeManagerActivity$40$1;
.super Ljava/lang/Object;
.source "ThemeManagerActivity.java"

# interfaces
.implements Lcom/gen5w/launcher/store/ThemeStoreClient$ProgressListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ThemeManagerActivity$40;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private lastUiPostMs:J

.field final synthetic this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ThemeManagerActivity$40;)V
    .registers 4

    .line 1696
    iput-object p1, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 1697
    iput-wide v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->lastUiPostMs:J

    return-void
.end method


# virtual methods
.method public onProgress(JJ)V
    .registers 13

    .line 1701
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, p1, v2

    if-lez v4, :cond_19

    cmp-long v2, p1, p3

    if-gez v2, :cond_19

    .line 1702
    iget-wide v2, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->lastUiPostMs:J

    sub-long v4, v0, v2

    const-wide/16 v2, 0x78

    cmp-long v6, v4, v2

    if-gez v6, :cond_19

    return-void

    .line 1705
    :cond_19
    iput-wide v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->lastUiPostMs:J

    .line 1706
    iget-object v0, p0, Lcom/gen5w/launcher/ThemeManagerActivity$40$1;->this$1:Lcom/gen5w/launcher/ThemeManagerActivity$40;

    iget-object v0, v0, Lcom/gen5w/launcher/ThemeManagerActivity$40;->this$0:Lcom/gen5w/launcher/ThemeManagerActivity;

    # getter for: Lcom/gen5w/launcher/ThemeManagerActivity;->mainHandler:Landroid/os/Handler;
    invoke-static {v0}, Lcom/gen5w/launcher/ThemeManagerActivity;->access$400(Lcom/gen5w/launcher/ThemeManagerActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v7, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p3

    move-wide v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/gen5w/launcher/ThemeManagerActivity$40$1$1;-><init>(Lcom/gen5w/launcher/ThemeManagerActivity$40$1;JJ)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

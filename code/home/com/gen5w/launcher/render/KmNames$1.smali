.class Lcom/gen5w/launcher/render/KmNames$1;
.super Ljava/lang/Thread;
.source "KmNames.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmNames;->tap(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/content/Context;)V
    .registers 3

    .prologue
    .line 77
    iput-object p2, p0, Lcom/gen5w/launcher/render/KmNames$1;->val$c:Landroid/content/Context;

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 80
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmNames$1;->val$c:Landroid/content/Context;

    # invokes: Lcom/gen5w/launcher/render/KmNames;->back(Landroid/content/Context;)V
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmNames;->access$000(Landroid/content/Context;)V

    .line 81
    return-void
.end method

.class Lcom/gen5w/launcher/render/NaviStrip$2;
.super Ljava/lang/Object;
.source "NaviStrip.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/NaviStrip;->look()J
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$b:Landroid/graphics/Bitmap;

.field final synthetic val$panel:Z

.field final synthetic val$q:Lcom/gen5w/launcher/render/Playing;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/Playing;Landroid/graphics/Bitmap;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 159
    iput-object p1, p0, Lcom/gen5w/launcher/render/NaviStrip$2;->val$q:Lcom/gen5w/launcher/render/Playing;

    iput-object p2, p0, Lcom/gen5w/launcher/render/NaviStrip$2;->val$b:Landroid/graphics/Bitmap;

    iput-boolean p3, p0, Lcom/gen5w/launcher/render/NaviStrip$2;->val$panel:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 160
    iget-object v0, p0, Lcom/gen5w/launcher/render/NaviStrip$2;->val$q:Lcom/gen5w/launcher/render/Playing;

    iget-object v1, p0, Lcom/gen5w/launcher/render/NaviStrip$2;->val$b:Landroid/graphics/Bitmap;

    iget-boolean v2, p0, Lcom/gen5w/launcher/render/NaviStrip$2;->val$panel:Z

    # invokes: Lcom/gen5w/launcher/render/NaviStrip;->put(Lcom/gen5w/launcher/render/Playing;Landroid/graphics/Bitmap;Z)V
    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/render/NaviStrip;->access$700(Lcom/gen5w/launcher/render/Playing;Landroid/graphics/Bitmap;Z)V

    return-void
.end method

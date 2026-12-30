.class Lcom/gen5w/launcher/render/KmNames$3;
.super Ljava/lang/Object;
.source "KmNames.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmNames;->plainly(Lcom/gen5w/launcher/render/MapCard;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$card:Lcom/gen5w/launcher/render/MapCard;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/MapCard;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 169
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmNames$3;->val$card:Lcom/gen5w/launcher/render/MapCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 172
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmNames$3;->val$card:Lcom/gen5w/launcher/render/MapCard;

    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->anew(Landroid/view/View;)V

    .line 173
    return-void
.end method

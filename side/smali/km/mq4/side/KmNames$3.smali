.class Lkm/mq4/side/KmNames$3;
.super Ljava/lang/Object;
.source "KmNames.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkm/mq4/side/KmNames;->plainly(Lkm/mq4/side/MapCard;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$card:Lkm/mq4/side/MapCard;


# direct methods
.method constructor <init>(Lkm/mq4/side/MapCard;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 169
    iput-object p1, p0, Lkm/mq4/side/KmNames$3;->val$card:Lkm/mq4/side/MapCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 172
    iget-object v0, p0, Lkm/mq4/side/KmNames$3;->val$card:Lkm/mq4/side/MapCard;

    invoke-static {v0}, Lkm/mq4/side/MapCard;->anew(Landroid/view/View;)V

    .line 173
    return-void
.end method

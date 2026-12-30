.class Lcom/gen5w/launcher/MainActivity$5;
.super Landroid/widget/FrameLayout;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/MainActivity;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/MainActivity;Landroid/content/Context;)V
    .registers 3

    .line 172
    iput-object p1, p0, Lcom/gen5w/launcher/MainActivity$5;->this$0:Lcom/gen5w/launcher/MainActivity;

    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onSizeChanged(IIII)V
    .registers 5

    .line 175
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    if-lez p1, :cond_1f

    if-lez p2, :cond_1f

    .line 176
    iget-object p3, p0, Lcom/gen5w/launcher/MainActivity$5;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->lastLayoutW:I
    invoke-static {p3}, Lcom/gen5w/launcher/MainActivity;->access$1100(Lcom/gen5w/launcher/MainActivity;)I

    move-result p3

    if-ne p1, p3, :cond_17

    iget-object p3, p0, Lcom/gen5w/launcher/MainActivity$5;->this$0:Lcom/gen5w/launcher/MainActivity;

    # getter for: Lcom/gen5w/launcher/MainActivity;->lastLayoutH:I
    invoke-static {p3}, Lcom/gen5w/launcher/MainActivity;->access$1200(Lcom/gen5w/launcher/MainActivity;)I

    move-result p3

    if-eq p2, p3, :cond_1f

    .line 179
    :cond_17
    new-instance p3, Lcom/gen5w/launcher/MainActivity$5$1;

    invoke-direct {p3, p0, p1, p2}, Lcom/gen5w/launcher/MainActivity$5$1;-><init>(Lcom/gen5w/launcher/MainActivity$5;II)V

    invoke-virtual {p0, p3}, Lcom/gen5w/launcher/MainActivity$5;->post(Ljava/lang/Runnable;)Z

    :cond_1f
    return-void
.end method

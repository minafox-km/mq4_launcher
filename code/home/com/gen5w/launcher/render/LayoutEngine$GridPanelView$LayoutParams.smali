.class final Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;
.super Landroid/view/ViewGroup$LayoutParams;
.source "LayoutEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "LayoutParams"
.end annotation


# instance fields
.field final colSpan:I

.field final fixedH:I

.field final fixedW:I

.field final hGrav:I

.field final mBottom:I

.field final mLeft:I

.field final mRight:I

.field final mTop:I

.field final rowSpan:I

.field final vGrav:I


# direct methods
.method constructor <init>(IIIIIIIIII)V
    .registers 12

    const/4 v0, -0x1

    .line 2145
    invoke-direct {p0, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const/4 v0, 0x1

    .line 2146
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->colSpan:I

    .line 2147
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->rowSpan:I

    .line 2148
    iput p3, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->mLeft:I

    .line 2149
    iput p4, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->mTop:I

    .line 2150
    iput p5, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->mRight:I

    .line 2151
    iput p6, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->mBottom:I

    .line 2152
    iput p7, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->fixedW:I

    .line 2153
    iput p8, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->fixedH:I

    .line 2154
    iput p9, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->hGrav:I

    .line 2155
    iput p10, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->vGrav:I

    return-void
.end method

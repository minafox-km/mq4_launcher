.class Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar$1;
.super Ljava/lang/Object;
.source "HorizontalPagerView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/render/HorizontalPagerView;Lcom/gen5w/launcher/model/IndicatorStyle;ILcom/gen5w/launcher/render/AssetResolver;FFF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;

.field final synthetic val$idx:I

.field final synthetic val$pager:Lcom/gen5w/launcher/render/HorizontalPagerView;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;Lcom/gen5w/launcher/render/HorizontalPagerView;I)V
    .registers 4

    .line 404
    iput-object p1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar$1;->this$0:Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;

    iput-object p2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar$1;->val$pager:Lcom/gen5w/launcher/render/HorizontalPagerView;

    iput p3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar$1;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 407
    iget-object p1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar$1;->val$pager:Lcom/gen5w/launcher/render/HorizontalPagerView;

    iget v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar$1;->val$idx:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->setCurrentPage(IZ)V

    return-void
.end method

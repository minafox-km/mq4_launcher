.class Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar$2;
.super Ljava/lang/Object;
.source "HorizontalPagerView.java"

# interfaces
.implements Lcom/gen5w/launcher/render/HorizontalPagerView$OnPageChangeListener;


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


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;)V
    .registers 2

    .line 417
    iput-object p1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar$2;->this$0:Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageSelected(I)V
    .registers 3

    .line 420
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar$2;->this$0:Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->updateActive(I)V

    return-void
.end method

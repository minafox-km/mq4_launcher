.class public final Lcom/gen5w/launcher/render/LayoutEngine$EvHeroBinding;
.super Ljava/lang/Object;
.source "LayoutEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/LayoutEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "EvHeroBinding"
.end annotation


# instance fields
.field final auxDetail:Landroid/widget/TextView;

.field final gaugeView:Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;

.field final socValue:Landroid/widget/TextView;

.field final statusChip:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;)V
    .registers 5

    .line 991
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 992
    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$EvHeroBinding;->socValue:Landroid/widget/TextView;

    .line 993
    iput-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$EvHeroBinding;->statusChip:Landroid/widget/TextView;

    .line 994
    iput-object p3, p0, Lcom/gen5w/launcher/render/LayoutEngine$EvHeroBinding;->auxDetail:Landroid/widget/TextView;

    .line 995
    iput-object p4, p0, Lcom/gen5w/launcher/render/LayoutEngine$EvHeroBinding;->gaugeView:Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;

    return-void
.end method

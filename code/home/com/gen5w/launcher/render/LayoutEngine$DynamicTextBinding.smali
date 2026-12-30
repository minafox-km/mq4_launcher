.class public final Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;
.super Ljava/lang/Object;
.source "LayoutEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/LayoutEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DynamicTextBinding"
.end annotation


# instance fields
.field final badgeView:Landroid/widget/TextView;

.field final spec:Lcom/gen5w/launcher/model/WidgetSpec;

.field final subBlankUsesValue:Z

.field final subView:Landroid/widget/TextView;

.field final titleBlankUsesValue:Z

.field final titleView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/model/WidgetSpec;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;ZZ)V
    .registers 7

    .line 955
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 956
    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    .line 957
    iput-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->titleView:Landroid/widget/TextView;

    .line 958
    iput-object p3, p0, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->subView:Landroid/widget/TextView;

    .line 959
    iput-object p4, p0, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->badgeView:Landroid/widget/TextView;

    .line 960
    iput-boolean p5, p0, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->titleBlankUsesValue:Z

    .line 961
    iput-boolean p6, p0, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->subBlankUsesValue:Z

    return-void
.end method

.method constructor <init>(Lcom/gen5w/launcher/model/WidgetSpec;Landroid/widget/TextView;Landroid/widget/TextView;Z)V
    .registers 12

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p4

    .line 951
    invoke-direct/range {v0 .. v6}, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;-><init>(Lcom/gen5w/launcher/model/WidgetSpec;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;ZZ)V

    return-void
.end method

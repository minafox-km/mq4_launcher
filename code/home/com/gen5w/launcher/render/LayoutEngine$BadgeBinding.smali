.class public final Lcom/gen5w/launcher/render/LayoutEngine$BadgeBinding;
.super Ljava/lang/Object;
.source "LayoutEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/LayoutEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BadgeBinding"
.end annotation


# instance fields
.field final spec:Lcom/gen5w/launcher/model/WidgetSpec;

.field final valueView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/model/WidgetSpec;Landroid/widget/TextView;)V
    .registers 3

    .line 936
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 937
    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$BadgeBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    .line 938
    iput-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$BadgeBinding;->valueView:Landroid/widget/TextView;

    return-void
.end method

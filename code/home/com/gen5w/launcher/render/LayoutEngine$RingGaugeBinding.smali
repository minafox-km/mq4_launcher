.class public final Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;
.super Ljava/lang/Object;
.source "LayoutEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/LayoutEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RingGaugeBinding"
.end annotation


# instance fields
.field final gauge:Lcom/gen5w/launcher/render/CircularRingGaugeView;

.field final spec:Lcom/gen5w/launcher/model/WidgetSpec;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/model/WidgetSpec;Lcom/gen5w/launcher/render/CircularRingGaugeView;)V
    .registers 3

    .line 979
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 980
    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    .line 981
    iput-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;->gauge:Lcom/gen5w/launcher/render/CircularRingGaugeView;

    return-void
.end method

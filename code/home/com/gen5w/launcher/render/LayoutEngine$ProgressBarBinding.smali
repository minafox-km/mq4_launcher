.class public final Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;
.super Ljava/lang/Object;
.source "LayoutEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/LayoutEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ProgressBarBinding"
.end annotation


# instance fields
.field final bar:Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;

.field final spec:Lcom/gen5w/launcher/model/WidgetSpec;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/model/WidgetSpec;Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;)V
    .registers 3

    .line 969
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 970
    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    .line 971
    iput-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;->bar:Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;

    return-void
.end method

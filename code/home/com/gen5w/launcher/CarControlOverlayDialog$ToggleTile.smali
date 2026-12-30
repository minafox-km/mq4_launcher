.class final Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;
.super Ljava/lang/Object;
.source "CarControlOverlayDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/CarControlOverlayDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ToggleTile"
.end annotation


# instance fields
.field active:Z

.field final baseLabel:Ljava/lang/String;

.field onColor:I

.field final view:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Ljava/lang/String;I)V
    .registers 4

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->view:Landroid/widget/TextView;

    .line 48
    iput-object p2, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->baseLabel:Ljava/lang/String;

    .line 49
    iput p3, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->onColor:I

    return-void
.end method

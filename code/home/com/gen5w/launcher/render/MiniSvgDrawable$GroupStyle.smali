.class final Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;
.super Ljava/lang/Object;
.source "MiniSvgDrawable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/MiniSvgDrawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GroupStyle"
.end annotation


# instance fields
.field final fill:Ljava/lang/String;

.field final stroke:Ljava/lang/String;

.field final strokeWidth:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;->fill:Ljava/lang/String;

    .line 41
    iput-object p2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;->stroke:Ljava/lang/String;

    .line 42
    iput-object p3, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;->strokeWidth:Ljava/lang/String;

    return-void
.end method

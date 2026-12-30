.class public final Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;
.super Ljava/lang/Object;
.source "LayoutEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/LayoutEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AnimSwitchBinding"
.end annotation


# instance fields
.field final assets:Lcom/gen5w/launcher/render/AssetResolver;

.field final cases:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final cover:Z

.field current:Ljava/lang/String;

.field final fallback:Ljava/lang/String;

.field final fps:I

.field final key:Ljava/lang/String;

.field final layer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gen5w/launcher/render/AnimatedMediaLayer;Lcom/gen5w/launcher/render/AssetResolver;IZLjava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/render/AnimatedMediaLayer;",
            "Lcom/gen5w/launcher/render/AssetResolver;",
            "IZ",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->key:Ljava/lang/String;

    .line 107
    iput-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->cases:Ljava/util/Map;

    .line 108
    iput-object p3, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->fallback:Ljava/lang/String;

    .line 109
    iput-object p4, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->layer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    .line 110
    iput-object p5, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    .line 111
    iput p6, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->fps:I

    .line 112
    iput-boolean p7, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->cover:Z

    .line 113
    iput-object p8, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->current:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method apply(Ljava/lang/String;)V
    .registers 8

    if-nez p1, :cond_5

    const-string p1, ""

    goto :goto_9

    .line 117
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 118
    :goto_9
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->cases:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->cases:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :goto_19
    move-object v2, p1

    goto :goto_1e

    :cond_1b
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->fallback:Ljava/lang/String;

    goto :goto_19

    :goto_1e
    if-eqz v2, :cond_3e

    .line 119
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3e

    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->current:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2f

    goto :goto_3e

    .line 122
    :cond_2f
    iput-object v2, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->current:Ljava/lang/String;

    .line 123
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->layer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    iget v3, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->fps:I

    iget-boolean v4, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->cover:Z

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setFrames(Lcom/gen5w/launcher/render/AssetResolver;Ljava/lang/String;IZI)V

    return-void

    :cond_3e
    :goto_3e
    return-void
.end method

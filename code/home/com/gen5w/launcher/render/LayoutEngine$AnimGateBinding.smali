.class public final Lcom/gen5w/launcher/render/LayoutEngine$AnimGateBinding;
.super Ljava/lang/Object;
.source "LayoutEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/LayoutEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AnimGateBinding"
.end annotation


# instance fields
.field final key:Ljava/lang/String;

.field final layer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V
    .registers 3

    .line 184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 185
    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimGateBinding;->key:Ljava/lang/String;

    .line 186
    iput-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$AnimGateBinding;->layer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    return-void
.end method

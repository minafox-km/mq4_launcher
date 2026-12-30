.class final Lcom/gen5w/launcher/render/KmMode$Kept;
.super Ljava/lang/Object;
.source "KmMode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/KmMode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Kept"
.end annotation


# instance fields
.field private all:I

.field private card:Lcom/gen5w/launcher/render/MapCard;

.field private place:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static find(Landroid/view/View;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List",
            "<",
            "Lcom/gen5w/launcher/render/MapCard;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 192
    instance-of v0, p0, Lcom/gen5w/launcher/render/MapCard;

    if-eqz v0, :cond_a

    .line 193
    check-cast p0, Lcom/gen5w/launcher/render/MapCard;

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 200
    :cond_9
    return-void

    .line 194
    :cond_a
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_9

    .line 195
    check-cast p0, Landroid/view/ViewGroup;

    .line 196
    const/4 v0, 0x0

    :goto_11
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_9

    .line 197
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/gen5w/launcher/render/KmMode$Kept;->find(Landroid/view/View;Ljava/util/List;)V

    .line 196
    add-int/lit8 v0, v0, 0x1

    goto :goto_11
.end method

.method static of(Landroid/view/ViewGroup;)Lcom/gen5w/launcher/render/KmMode$Kept;
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 204
    :try_start_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 205
    invoke-static {p0, v3}, Lcom/gen5w/launcher/render/KmMode$Kept;->find(Landroid/view/View;Ljava/util/List;)V

    move v2, v0

    .line 206
    :goto_a
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_7d

    .line 207
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/MapCard;

    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->shows(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v0

    if-eqz v0, :cond_60

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/MapCard;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/MapCard;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_60

    .line 208
    new-instance v1, Lcom/gen5w/launcher/render/KmMode$Kept;

    invoke-direct {v1}, Lcom/gen5w/launcher/render/KmMode$Kept;-><init>()V

    .line 209
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/MapCard;

    iput-object v0, v1, Lcom/gen5w/launcher/render/KmMode$Kept;->card:Lcom/gen5w/launcher/render/MapCard;

    .line 210
    iput v2, v1, Lcom/gen5w/launcher/render/KmMode$Kept;->place:I

    .line 211
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    iput v0, v1, Lcom/gen5w/launcher/render/KmMode$Kept;->all:I

    .line 212
    const-string v0, "detachViewFromParent"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Landroid/view/View;

    aput-object v4, v2, v3

    # invokes: Lcom/gen5w/launcher/render/KmMode;->group(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/KmMode;->access$200(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, v1, Lcom/gen5w/launcher/render/KmMode$Kept;->card:Lcom/gen5w/launcher/render/MapCard;

    invoke-virtual {v2}, Lcom/gen5w/launcher/render/MapCard;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v5, v1, Lcom/gen5w/launcher/render/KmMode$Kept;->card:Lcom/gen5w/launcher/render/MapCard;

    aput-object v5, v3, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5e
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_5e} :catch_64

    move-object v0, v1

    .line 219
    :goto_5f
    return-object v0

    .line 206
    :cond_60
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_a

    .line 216
    :catch_64
    move-exception v0

    .line 217
    const-string v1, "KmMode"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "keep: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    :cond_7d
    const/4 v0, 0x0

    goto :goto_5f
.end method


# virtual methods
.method back(Landroid/view/ViewGroup;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v9, 0x3

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 223
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 224
    invoke-static {p1, v1}, Lcom/gen5w/launcher/render/KmMode$Kept;->find(Landroid/view/View;Ljava/util/List;)V

    .line 225
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    iget v2, p0, Lcom/gen5w/launcher/render/KmMode$Kept;->all:I

    if-ne v0, v2, :cond_6d

    iget v0, p0, Lcom/gen5w/launcher/render/KmMode$Kept;->place:I

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/MapCard;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/MapCard;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_6d

    .line 226
    iget v0, p0, Lcom/gen5w/launcher/render/KmMode$Kept;->place:I

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/MapCard;

    .line 227
    invoke-virtual {v0}, Lcom/gen5w/launcher/render/MapCard;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 228
    invoke-virtual {v0}, Lcom/gen5w/launcher/render/MapCard;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 229
    const-string v3, "attachViewToParent"

    new-array v4, v9, [Ljava/lang/Class;

    const-class v5, Landroid/view/View;

    aput-object v5, v4, v6

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v7

    const-class v5, Landroid/view/ViewGroup$LayoutParams;

    aput-object v5, v4, v8

    # invokes: Lcom/gen5w/launcher/render/KmMode;->group(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/KmMode;->access$200(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v9, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmMode$Kept;->card:Lcom/gen5w/launcher/render/MapCard;

    aput-object v5, v4, v6

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v7

    aput-object v2, v4, v8

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 230
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 231
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmMode$Kept;->card:Lcom/gen5w/launcher/render/MapCard;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/MapCard;->requestLayout()V

    .line 232
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmMode$Kept;->card:Lcom/gen5w/launcher/render/MapCard;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/MapCard;->invalidate()V

    .line 236
    :goto_6c
    return-void

    .line 234
    :cond_6d
    const-string v0, "removeDetachedView"

    new-array v1, v8, [Ljava/lang/Class;

    const-class v2, Landroid/view/View;

    aput-object v2, v1, v6

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v7

    # invokes: Lcom/gen5w/launcher/render/KmMode;->group(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmMode;->access$200(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v8, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmMode$Kept;->card:Lcom/gen5w/launcher/render/MapCard;

    aput-object v2, v1, v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v1, v7

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6c
.end method

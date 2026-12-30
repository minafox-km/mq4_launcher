.class final Lcom/gen5w/launcher/render/KmWay;
.super Ljava/lang/Object;
.source "KmWay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/KmWay$Step;,
        Lcom/gen5w/launcher/render/KmWay$Line;
    }
.end annotation


# static fields
.field private static final CELL:F = 64.0f

.field private static final FAR:F = 5000.0f

.field private static final SURE:D = 1.3


# instance fields
.field private by:[[I

.field private final cells:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Long;",
            "[I>;"
        }
    .end annotation
.end field

.field edge:F

.field private final ends:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private from:[I

.field private final kinds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field leg:F

.field final metre:D

.field final midX:D

.field final midY:D

.field private final names:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final near:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Long;",
            "[I>;"
        }
    .end annotation
.end field

.field private nodes:I

.field private out:[[I

.field private final pairs:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final radius:F

.field rest:F

.field private road:[I

.field private segs:I

.field stopAt:F

.field private to:[I

.field private x:[F

.field private y:[F


# direct methods
.method constructor <init>(DDDF)V
    .registers 11

    .prologue
    const v2, 0x7f7fffff    # Float.MAX_VALUE

    const/16 v1, 0x1000

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    const/high16 v0, 0x428c0000    # 70.0f

    iput v0, p0, Lcom/gen5w/launcher/render/KmWay;->leg:F

    .line 27
    iput v2, p0, Lcom/gen5w/launcher/render/KmWay;->rest:F

    .line 29
    iput v2, p0, Lcom/gen5w/launcher/render/KmWay;->stopAt:F

    .line 30
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    .line 31
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    .line 33
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    .line 34
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    .line 35
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->road:[I

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->names:Ljava/util/List;

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->kinds:Ljava/util/List;

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->near:Ljava/util/HashMap;

    .line 40
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->cells:Ljava/util/HashMap;

    .line 41
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->pairs:Ljava/util/HashSet;

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->ends:Ljava/util/List;

    .line 68
    iput-wide p1, p0, Lcom/gen5w/launcher/render/KmWay;->midX:D

    .line 69
    iput-wide p3, p0, Lcom/gen5w/launcher/render/KmWay;->midY:D

    .line 70
    iput-wide p5, p0, Lcom/gen5w/launcher/render/KmWay;->metre:D

    .line 71
    iput p7, p0, Lcom/gen5w/launcher/render/KmWay;->radius:F

    .line 72
    return-void
.end method

.method private arrives(Lcom/gen5w/launcher/render/KmWay$Step;FFF)F
    .registers 15

    .prologue
    .line 333
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget v1, p1, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v3, v0, v1

    .line 334
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget v1, p1, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v4, v0, v1

    .line 335
    iget-object v2, p1, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    move v0, p3

    move v1, p2

    .line 338
    :cond_10
    :goto_10
    if-eqz v2, :cond_2e

    .line 339
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget v1, v2, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v1, v0, v1

    .line 340
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget v5, v2, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v0, v0, v5

    .line 341
    sub-float v5, v3, v1

    float-to-double v6, v5

    sub-float v5, v4, v0

    float-to-double v8, v5

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    const-wide/high16 v8, 0x402c000000000000L    # 14.0

    cmpl-double v5, v6, v8

    if-ltz v5, :cond_3f

    .line 350
    :cond_2e
    sub-float v2, v3, v1

    float-to-double v6, v2

    sub-float v2, v4, v0

    float-to-double v8, v2

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    const-wide/high16 v8, 0x4008000000000000L    # 3.0

    cmpg-double v2, v6, v8

    if-gez v2, :cond_46

    :goto_3e
    return p4

    .line 344
    :cond_3f
    iget-object v2, v2, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    .line 345
    if-nez v2, :cond_10

    move v0, p3

    move v1, p2

    .line 347
    goto :goto_10

    .line 350
    :cond_46
    sub-float v1, v3, v1

    sub-float v0, v4, v0

    invoke-static {v1, v0}, Lcom/gen5w/launcher/render/KmWay;->bearing(FF)F

    move-result p4

    goto :goto_3e
.end method

.method private static at(Ljava/util/List;F)I
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<[F>;F)I"
        }
    .end annotation

    .prologue
    const/4 v5, 0x0

    const/4 v10, 0x0

    const/4 v3, 0x1

    .line 862
    move v2, v3

    move v4, v5

    .line 863
    :goto_5
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_63

    .line 864
    add-int/lit8 v0, v2, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 865
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 866
    aget v6, v1, v10

    aget v7, v0, v10

    sub-float/2addr v6, v7

    float-to-double v6, v6

    aget v8, v1, v3

    aget v9, v0, v3

    sub-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    double-to-float v6, v6

    .line 867
    add-float v7, v4, v6

    const/high16 v8, 0x3f000000    # 0.5f

    add-float/2addr v8, p1

    cmpl-float v7, v7, v8

    if-lez v7, :cond_5c

    cmpl-float v7, v6, v5

    if-lez v7, :cond_5c

    .line 868
    sub-float v4, p1, v4

    div-float/2addr v4, v6

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 869
    const/4 v5, 0x2

    new-array v5, v5, [F

    aget v6, v0, v10

    aget v7, v1, v10

    aget v8, v0, v10

    sub-float/2addr v7, v8

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    aput v6, v5, v10

    aget v6, v0, v3

    aget v1, v1, v3

    aget v0, v0, v3

    sub-float v0, v1, v0

    mul-float/2addr v0, v4

    add-float/2addr v0, v6

    aput v0, v5, v3

    invoke-interface {p0, v2, v5}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 874
    :goto_5b
    return v2

    .line 872
    :cond_5c
    add-float v1, v4, v6

    .line 863
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    move v4, v1

    goto :goto_5

    .line 874
    :cond_63
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v2, v0, -0x1

    goto :goto_5b
.end method

.method private static away(FFFF)F
    .registers 11

    .prologue
    const/4 v0, 0x0

    .line 110
    sub-float v1, p2, p0

    .line 111
    sub-float v2, p3, p1

    .line 112
    mul-float v3, v1, v1

    mul-float v4, v2, v2

    add-float/2addr v3, v4

    .line 113
    cmpl-float v4, v3, v0

    if-nez v4, :cond_1a

    .line 114
    :goto_e
    mul-float/2addr v1, v0

    add-float/2addr v1, p0

    float-to-double v4, v1

    mul-float/2addr v0, v2

    add-float/2addr v0, p1

    float-to-double v0, v0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v0, v0

    return v0

    .line 113
    :cond_1a
    const/high16 v4, 0x3f800000    # 1.0f

    mul-float v5, p0, v1

    mul-float v6, p1, v2

    add-float/2addr v5, v6

    neg-float v5, v5

    div-float v3, v5, v3

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_e
.end method

.method private back(Lcom/gen5w/launcher/render/KmWay$Line;Ljava/util/List;IFFLcom/gen5w/launcher/render/KmWay$Step;Ljava/util/HashMap;)V
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gen5w/launcher/render/KmWay$Line;",
            "Ljava/util/List",
            "<[F>;IFF",
            "Lcom/gen5w/launcher/render/KmWay$Step;",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "[F>;)V"
        }
    .end annotation

    .prologue
    .line 816
    :goto_0
    move-object/from16 v0, p6

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    if-eqz v2, :cond_d

    .line 817
    move-object/from16 v0, p6

    iget-object v0, v0, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    move-object/from16 p6, v0

    goto :goto_0

    .line 819
    :cond_d
    new-instance v3, Ljava/util/ArrayList;

    move-object/from16 v0, p2

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 820
    invoke-static {v3}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 821
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .line 822
    move-object/from16 v0, p0

    iget v2, v0, Lcom/gen5w/launcher/render/KmWay;->edge:F

    const/4 v4, 0x0

    cmpl-float v2, v2, v4

    if-lez v2, :cond_65

    .line 823
    move-object/from16 v0, p6

    iget v2, v0, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v0, p7

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    const/4 v4, 0x3

    aget v2, v2, v4

    float-to-int v5, v2

    .line 824
    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v6, v6, v5

    aput v6, v2, v4

    const/4 v4, 0x1

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v6, v6, v5

    aput v6, v2, v4

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 825
    move-object/from16 v0, p6

    iget v4, v0, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    move-object/from16 v0, p6

    iget v6, v0, Lcom/gen5w/launcher/render/KmWay$Step;->road:I

    const/high16 v7, -0x40800000    # -1.0f

    move-object/from16 v2, p0

    move/from16 v8, p4

    move/from16 v9, p5

    invoke-direct/range {v2 .. v9}, Lcom/gen5w/launcher/render/KmWay;->onward(Ljava/util/List;IIIFFF)I

    .line 827
    :cond_65
    const/16 v2, 0x3e8

    move/from16 v0, p3

    if-ne v0, v2, :cond_e8

    const/4 v2, 0x1

    :goto_6c
    int-to-float v2, v2

    const/high16 v4, 0x41100000    # 9.0f

    move-object/from16 v0, p0

    iget v5, v0, Lcom/gen5w/launcher/render/KmWay;->leg:F

    const v6, 0x3eb851ec    # 0.36f

    mul-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    mul-float v8, v2, v4

    .line 828
    const/4 v4, 0x0

    .line 829
    const/4 v2, -0x1

    move-object/from16 v0, p1

    iput v2, v0, Lcom/gen5w/launcher/render/KmWay$Line;->sure:I

    .line 830
    const/4 v2, 0x0

    move v6, v2

    move v7, v4

    :goto_86
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    if-ge v6, v2, :cond_185

    .line 831
    const/4 v2, 0x0

    add-int/lit8 v4, v6, -0x1

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 832
    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    .line 833
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    add-int/lit8 v9, v6, 0x1

    invoke-static {v5, v9}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    .line 834
    const/4 v9, 0x0

    aget v9, v5, v9

    const/4 v10, 0x0

    aget v10, v2, v10

    sub-float/2addr v9, v10

    .line 835
    const/4 v10, 0x1

    aget v5, v5, v10

    const/4 v10, 0x1

    aget v10, v2, v10

    sub-float/2addr v5, v10

    .line 836
    float-to-double v10, v9

    float-to-double v12, v5

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v10

    double-to-float v10, v10

    .line 837
    const/4 v11, 0x0

    aget v11, v4, v11

    const/4 v12, 0x0

    aget v12, v2, v12

    sub-float/2addr v11, v12

    float-to-double v12, v11

    const/4 v11, 0x1

    aget v11, v4, v11

    const/4 v14, 0x1

    aget v2, v2, v14

    sub-float v2, v11, v2

    float-to-double v14, v2

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v12

    double-to-float v11, v12

    .line 838
    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v2, v10, v2

    if-gez v2, :cond_ea

    move v4, v7

    .line 830
    :goto_e3
    add-int/lit8 v2, v6, 0x1

    move v6, v2

    move v7, v4

    goto :goto_86

    .line 827
    :cond_e8
    const/4 v2, -0x1

    goto :goto_6c

    .line 842
    :cond_ea
    const/4 v2, 0x2

    new-array v12, v2, [F

    const/4 v2, 0x0

    const/4 v13, 0x0

    aget v13, v4, v13

    div-float/2addr v5, v10

    mul-float/2addr v5, v8

    sub-float v5, v13, v5

    aput v5, v12, v2

    const/4 v2, 0x1

    const/4 v5, 0x1

    aget v4, v4, v5

    div-float v5, v9, v10

    mul-float/2addr v5, v8

    add-float/2addr v4, v5

    aput v4, v12, v2

    .line 843
    move-object/from16 v0, p1

    iget v2, v0, Lcom/gen5w/launcher/render/KmWay$Line;->sure:I

    if-gez v2, :cond_17c

    add-float v2, v7, v11

    move-object/from16 v0, p0

    iget v4, v0, Lcom/gen5w/launcher/render/KmWay;->leg:F

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v4, v5

    cmpl-float v2, v2, v4

    if-ltz v2, :cond_17c

    if-lez v6, :cond_17c

    .line 844
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    move-object/from16 v0, p2

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 845
    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget v9, v0, Lcom/gen5w/launcher/render/KmWay;->leg:F

    const v10, 0x3f333333    # 0.7f

    mul-float/2addr v9, v10

    sub-float/2addr v9, v7

    const v10, 0x3dcccccd    # 0.1f

    invoke-static {v10, v11}, Ljava/lang/Math;->max(FF)F

    move-result v10

    div-float/2addr v9, v10

    invoke-static {v5, v9}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 846
    const/4 v5, 0x2

    new-array v5, v5, [F

    const/4 v9, 0x0

    const/4 v10, 0x0

    aget v10, v2, v10

    const/4 v13, 0x0

    aget v13, v12, v13

    const/4 v14, 0x0

    aget v14, v2, v14

    sub-float/2addr v13, v14

    mul-float/2addr v13, v4

    add-float/2addr v10, v13

    aput v10, v5, v9

    const/4 v9, 0x1

    const/4 v10, 0x1

    aget v10, v2, v10

    const/4 v13, 0x1

    aget v13, v12, v13

    const/4 v14, 0x1

    aget v2, v2, v14

    sub-float v2, v13, v2

    mul-float/2addr v2, v4

    add-float/2addr v2, v10

    aput v2, v5, v9

    move-object/from16 v0, p2

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 847
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    move-object/from16 v0, p1

    iput v2, v0, Lcom/gen5w/launcher/render/KmWay$Line;->sure:I

    .line 848
    move-object/from16 v0, p0

    iget v2, v0, Lcom/gen5w/launcher/render/KmWay;->edge:F

    const/4 v4, 0x0

    cmpg-float v2, v2, v4

    if-gtz v2, :cond_17c

    .line 858
    :cond_17b
    :goto_17b
    return-void

    .line 852
    :cond_17c
    add-float v4, v7, v11

    .line 853
    move-object/from16 v0, p2

    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_e3

    .line 855
    :cond_185
    move-object/from16 v0, p1

    iget v2, v0, Lcom/gen5w/launcher/render/KmWay$Line;->sure:I

    if-gez v2, :cond_17b

    .line 856
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    move-object/from16 v0, p1

    iput v2, v0, Lcom/gen5w/launcher/render/KmWay$Line;->sure:I

    goto :goto_17b
.end method

.method private static bearing(FF)F
    .registers 6

    .prologue
    .line 324
    float-to-double v0, p0

    neg-float v2, p1

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method private static begin(Lcom/gen5w/launcher/render/KmWay$Step;Ljava/util/HashMap;)[F
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gen5w/launcher/render/KmWay$Step;",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "[F>;)[F"
        }
    .end annotation

    .prologue
    .line 898
    :goto_0
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    if-eqz v0, :cond_7

    .line 899
    iget-object p0, p0, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    goto :goto_0

    .line 901
    :cond_7
    iget v0, p0, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    return-object v0
.end method

.method private static between(FF)F
    .registers 5

    .prologue
    const/high16 v2, 0x43b40000    # 360.0f

    .line 328
    sub-float v0, p1, p0

    rem-float/2addr v0, v2

    const/high16 v1, 0x44070000    # 540.0f

    add-float/2addr v0, v1

    rem-float/2addr v0, v2

    const/high16 v1, 0x43340000    # 180.0f

    sub-float/2addr v0, v1

    return v0
.end method

.method private cross(II)V
    .registers 14

    .prologue
    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    .line 273
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v0, v0, p1

    .line 274
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v1, v1, p1

    .line 275
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v2, v2, p2

    .line 276
    iget-object v3, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v3, v3, p2

    .line 277
    if-eq v0, v1, :cond_1f

    if-eq v2, v3, :cond_1f

    if-eq v0, v2, :cond_1f

    if-eq v0, v3, :cond_1f

    if-eq v1, v2, :cond_1f

    if-ne v1, v3, :cond_20

    .line 296
    :cond_1f
    :goto_1f
    return-void

    .line 280
    :cond_20
    iget-object v4, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v4, v4, v1

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v5, v5, v0

    sub-float/2addr v4, v5

    .line 281
    iget-object v5, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v1, v5, v1

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v5, v5, v0

    sub-float/2addr v1, v5

    .line 282
    iget-object v5, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v5, v5, v3

    iget-object v6, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v6, v6, v2

    sub-float/2addr v5, v6

    .line 283
    iget-object v6, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v3, v6, v3

    iget-object v6, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v6, v6, v2

    sub-float/2addr v3, v6

    .line 284
    mul-float v6, v4, v3

    mul-float v7, v1, v5

    sub-float/2addr v6, v7

    .line 285
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const v8, 0x3a83126f    # 0.001f

    cmpg-float v7, v7, v8

    if-ltz v7, :cond_1f

    .line 288
    iget-object v7, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v7, v7, v2

    iget-object v8, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v8, v8, v0

    sub-float/2addr v7, v8

    mul-float/2addr v3, v7

    iget-object v7, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v7, v7, v2

    iget-object v8, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v8, v8, v0

    sub-float/2addr v7, v8

    mul-float/2addr v5, v7

    sub-float/2addr v3, v5

    div-float/2addr v3, v6

    .line 289
    iget-object v5, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v5, v5, v2

    iget-object v7, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v7, v7, v0

    sub-float/2addr v5, v7

    mul-float/2addr v5, v1

    iget-object v7, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v2, v7, v2

    iget-object v7, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v7, v7, v0

    sub-float/2addr v2, v7

    mul-float/2addr v2, v4

    sub-float v2, v5, v2

    div-float/2addr v2, v6

    .line 290
    cmpg-float v5, v3, v9

    if-lez v5, :cond_1f

    cmpl-float v5, v3, v10

    if-gez v5, :cond_1f

    cmpg-float v5, v2, v9

    if-lez v5, :cond_1f

    cmpl-float v2, v2, v10

    if-gez v2, :cond_1f

    .line 293
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v2, v2, v0

    mul-float/2addr v4, v3

    add-float/2addr v2, v4

    iget-object v4, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v0, v4, v0

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    invoke-direct {p0, v2, v0}, Lcom/gen5w/launcher/render/KmWay;->node(FF)I

    move-result v0

    .line 294
    invoke-direct {p0, p1, v0}, Lcom/gen5w/launcher/render/KmWay;->split(II)V

    .line 295
    invoke-direct {p0, p2, v0}, Lcom/gen5w/launcher/render/KmWay;->split(II)V

    goto/16 :goto_1f
.end method

.method private static cut(Ljava/util/List;F)Z
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<[F>;F)Z"
        }
    .end annotation

    .prologue
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x1

    .line 906
    move v2, v3

    move v4, v5

    .line 907
    :goto_5
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_6f

    .line 908
    add-int/lit8 v0, v2, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 909
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 910
    aget v7, v1, v6

    aget v8, v0, v6

    sub-float/2addr v7, v8

    float-to-double v8, v7

    aget v7, v1, v3

    aget v10, v0, v3

    sub-float/2addr v7, v10

    float-to-double v10, v7

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    double-to-float v7, v8

    .line 911
    add-float v8, v4, v7

    cmpl-float v8, v8, p1

    if-ltz v8, :cond_68

    .line 912
    cmpl-float v8, v7, v5

    if-nez v8, :cond_63

    .line 913
    :goto_34
    const/4 v4, 0x2

    new-array v4, v4, [F

    aget v7, v0, v6

    aget v8, v1, v6

    aget v9, v0, v6

    sub-float/2addr v8, v9

    mul-float/2addr v8, v5

    add-float/2addr v7, v8

    aput v7, v4, v6

    aget v6, v0, v3

    aget v1, v1, v3

    aget v0, v0, v3

    sub-float v0, v1, v0

    mul-float/2addr v0, v5

    add-float/2addr v0, v6

    aput v0, v4, v3

    invoke-interface {p0, v2, v4}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 914
    :goto_51
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v1, v2, 0x1

    if-le v0, v1, :cond_70

    .line 915
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_51

    .line 912
    :cond_63
    sub-float v4, p1, v4

    div-float v5, v4, v7

    goto :goto_34

    .line 919
    :cond_68
    add-float v1, v4, v7

    .line 907
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    move v4, v1

    goto :goto_5

    :cond_6f
    move v3, v6

    .line 921
    :cond_70
    return v3
.end method

.method private static fits(IFFFI)D
    .registers 12

    .prologue
    const/high16 v6, 0x42480000    # 50.0f

    const-wide v2, 0x4058c00000000000L    # 99.0

    .line 387
    const/16 v0, 0x3e8

    if-lt p0, v0, :cond_c

    .line 403
    :cond_b
    :goto_b
    return-wide v2

    .line 390
    :cond_c
    const/16 v0, 0xb4

    if-le p0, v0, :cond_12

    add-int/lit16 p0, p0, -0x168

    .line 391
    :cond_12
    if-gez p0, :cond_50

    const/4 v0, -0x1

    .line 392
    :goto_15
    int-to-float v1, v0

    mul-float/2addr v1, p1

    .line 393
    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result v4

    const/16 v5, 0xf

    if-lt v4, v5, :cond_b

    .line 396
    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result v4

    const/16 v5, 0x32

    if-gt v4, v5, :cond_57

    .line 397
    const/high16 v4, -0x3f800000    # -4.0f

    cmpg-float v4, v1, v4

    if-ltz v4, :cond_b

    const/high16 v4, 0x42aa0000    # 85.0f

    cmpl-float v4, v1, v4

    if-gtz v4, :cond_b

    const/4 v4, 0x2

    if-lt p4, v4, :cond_b

    if-lez v0, :cond_52

    :goto_38
    sub-float v0, p1, p2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v4

    if-gtz v0, :cond_b

    .line 400
    cmpl-float v0, v1, v6

    if-lez v0, :cond_54

    sub-float v0, v1, v6

    const/high16 v1, 0x41400000    # 12.0f

    div-float/2addr v0, v1

    float-to-double v0, v0

    :goto_4e
    move-wide v2, v0

    goto :goto_b

    .line 391
    :cond_50
    const/4 v0, 0x1

    goto :goto_15

    :cond_52
    move p2, p3

    .line 397
    goto :goto_38

    .line 400
    :cond_54
    const-wide/16 v0, 0x0

    goto :goto_4e

    .line 402
    :cond_57
    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-float v0, v0

    sub-float v0, v1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 403
    const/high16 v4, 0x41e00000    # 28.0f

    cmpg-float v1, v1, v4

    if-ltz v1, :cond_6e

    const/high16 v1, 0x42780000    # 62.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_71

    :cond_6e
    move-wide v0, v2

    :goto_6f
    move-wide v2, v0

    goto :goto_b

    :cond_71
    mul-float/2addr v0, v0

    const/high16 v1, 0x44610000    # 900.0f

    div-float/2addr v0, v1

    float-to-double v0, v0

    goto :goto_6f
.end method

.method private static key(II)J
    .registers 8

    .prologue
    .line 118
    int-to-long v0, p0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    int-to-long v2, p1

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0
.end method

.method private leaves(II)F
    .registers 13

    .prologue
    .line 355
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v0, v0, p2

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v1, v1, p1

    sub-float v4, v0, v1

    .line 356
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v0, v0, p2

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v1, v1, p1

    sub-float v1, v0, v1

    .line 359
    const/4 v0, 0x0

    move v2, p1

    move v3, v1

    :goto_17
    const/4 v1, 0x6

    if-ge v0, v1, :cond_2e

    float-to-double v6, v4

    float-to-double v8, v3

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    const-wide/high16 v8, 0x4030000000000000L    # 16.0

    cmpg-double v1, v6, v8

    if-gez v1, :cond_2e

    .line 360
    const/high16 v1, 0x42700000    # 60.0f

    invoke-direct {p0, v2, p2, v1}, Lcom/gen5w/launcher/render/KmWay;->straight(IIF)I

    move-result v1

    .line 361
    if-gez v1, :cond_33

    .line 369
    :cond_2e
    invoke-static {v4, v3}, Lcom/gen5w/launcher/render/KmWay;->bearing(FF)F

    move-result v0

    return v0

    .line 366
    :cond_33
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v2, v2, v1

    iget-object v3, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v3, v3, p1

    sub-float v4, v2, v3

    .line 367
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v2, v2, v1

    iget-object v3, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v3, v3, p1

    sub-float v3, v2, v3

    .line 359
    add-int/lit8 v0, v0, 0x1

    move v2, p2

    move p2, v1

    goto :goto_17
.end method

.method private static missed(I)D
    .registers 3

    .prologue
    .line 589
    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v1, 0x14

    if-ge v0, v1, :cond_e

    const-wide v0, 0x3fd999999999999aL    # 0.4

    :goto_d
    return-wide v0

    :cond_e
    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v1, 0x23

    if-ge v0, v1, :cond_19

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    goto :goto_d

    :cond_19
    const-wide/high16 v0, 0x401a000000000000L    # 6.5

    goto :goto_d
.end method

.method private node(FF)I
    .registers 14

    .prologue
    const/4 v4, -0x1

    const/high16 v3, 0x40000000    # 2.0f

    const v10, 0x3f666666    # 0.9f

    const/4 v2, 0x1

    .line 135
    div-float v0, p1, v3

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v6, v0

    .line 136
    div-float v0, p2, v3

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v7, v0

    move v5, v4

    .line 137
    :goto_18
    if-gt v5, v2, :cond_65

    move v3, v4

    .line 138
    :goto_1b
    if-gt v3, v2, :cond_61

    .line 139
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->near:Ljava/util/HashMap;

    add-int v1, v6, v5

    add-int v8, v7, v3

    invoke-static {v1, v8}, Lcom/gen5w/launcher/render/KmWay;->key(II)J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    move v1, v2

    .line 140
    :goto_32
    if-eqz v0, :cond_5d

    const/4 v8, 0x0

    aget v8, v0, v8

    if-gt v1, v8, :cond_5d

    .line 141
    iget-object v8, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v9, v0, v1

    aget v8, v8, v9

    sub-float/2addr v8, p1

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v10

    if-gez v8, :cond_5a

    iget-object v8, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v9, v0, v1

    aget v8, v8, v9

    sub-float/2addr v8, p2

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v10

    if-gez v8, :cond_5a

    .line 142
    aget v0, v0, v1

    .line 154
    :goto_59
    return v0

    .line 140
    :cond_5a
    add-int/lit8 v1, v1, 0x1

    goto :goto_32

    .line 138
    :cond_5d
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1b

    .line 137
    :cond_61
    add-int/lit8 v0, v5, 0x1

    move v5, v0

    goto :goto_18

    .line 147
    :cond_65
    iget v0, p0, Lcom/gen5w/launcher/render/KmWay;->nodes:I

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    array-length v1, v1

    if-ne v0, v1, :cond_84

    .line 148
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget v1, p0, Lcom/gen5w/launcher/render/KmWay;->nodes:I

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    .line 149
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget v1, p0, Lcom/gen5w/launcher/render/KmWay;->nodes:I

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    .line 151
    :cond_84
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget v1, p0, Lcom/gen5w/launcher/render/KmWay;->nodes:I

    aput p1, v0, v1

    .line 152
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget v1, p0, Lcom/gen5w/launcher/render/KmWay;->nodes:I

    aput p2, v0, v1

    .line 153
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->near:Ljava/util/HashMap;

    invoke-static {v6, v7}, Lcom/gen5w/launcher/render/KmWay;->key(II)J

    move-result-wide v2

    iget v1, p0, Lcom/gen5w/launcher/render/KmWay;->nodes:I

    invoke-static {v0, v2, v3, v1}, Lcom/gen5w/launcher/render/KmWay;->put(Ljava/util/HashMap;JI)V

    .line 154
    iget v0, p0, Lcom/gen5w/launcher/render/KmWay;->nodes:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/gen5w/launcher/render/KmWay;->nodes:I

    goto :goto_59
.end method

.method private onward(Ljava/util/List;IIIFFF)I
    .registers 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<[F>;IIIFFF)I"
        }
    .end annotation

    .prologue
    .line 758
    const/4 v4, 0x0

    .line 759
    const/4 v3, -0x1

    .line 760
    new-instance v13, Ljava/util/HashSet;

    invoke-direct {v13}, Ljava/util/HashSet;-><init>()V

    .line 761
    const/4 v2, 0x0

    cmpg-float v2, p5, v2

    if-gez v2, :cond_8d

    const/4 v2, 0x1

    :goto_d
    move v6, v2

    move/from16 v9, p4

    .line 762
    :goto_10
    if-ltz p3, :cond_1fe

    .line 763
    if-nez v6, :cond_e7

    .line 764
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v2, v2, p3

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v5, v5, p2

    sub-float/2addr v2, v5

    float-to-double v6, v2

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v2, v2, p3

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v5, v5, p2

    sub-float/2addr v2, v5

    float-to-double v10, v2

    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    double-to-float v5, v6

    .line 765
    if-gez v3, :cond_90

    add-float v2, v4, v5

    cmpl-float v2, v2, p5

    if-ltz v2, :cond_90

    const/4 v2, 0x0

    cmpl-float v2, p5, v2

    if-lez v2, :cond_90

    .line 766
    sub-float v2, p5, v4

    div-float/2addr v2, v5

    .line 767
    const/4 v3, 0x2

    new-array v3, v3, [F

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v7, v7, p2

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v8, v8, p3

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v10, v10, p2

    sub-float/2addr v8, v10

    mul-float/2addr v8, v2

    add-float/2addr v7, v8

    aput v7, v3, v6

    const/4 v6, 0x1

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v7, v7, p2

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v8, v8, p3

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v10, v10, p2

    sub-float/2addr v8, v10

    mul-float/2addr v2, v8

    add-float/2addr v2, v7

    aput v2, v3, v6

    move-object/from16 v0, p1

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 768
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .line 769
    move-object/from16 v0, p0

    iget v3, v0, Lcom/gen5w/launcher/render/KmWay;->edge:F

    const/4 v6, 0x0

    cmpg-float v3, v3, v6

    if-gtz v3, :cond_91

    .line 811
    :cond_8c
    :goto_8c
    return v2

    .line 761
    :cond_8d
    const/4 v2, 0x0

    goto/16 :goto_d

    :cond_90
    move v2, v3

    .line 773
    :cond_91
    const/4 v3, 0x2

    new-array v3, v3, [F

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v7, v7, p3

    aput v7, v3, v6

    const/4 v6, 0x1

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v7, v7, p3

    aput v7, v3, v6

    move-object/from16 v0, p1

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 774
    add-float/2addr v4, v5

    .line 775
    if-gez v2, :cond_b3

    const/4 v3, 0x0

    cmpg-float v3, p5, v3

    if-gez v3, :cond_e6

    :cond_b3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v3, v3, p3

    sub-float v3, v3, p6

    float-to-double v6, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v3, v3, p3

    sub-float v3, v3, p7

    float-to-double v10, v3

    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    move-object/from16 v0, p0

    iget v3, v0, Lcom/gen5w/launcher/render/KmWay;->edge:F

    float-to-double v10, v3

    cmpl-double v3, v6, v10

    if-gtz v3, :cond_dd

    move-object/from16 v0, p0

    iget v3, v0, Lcom/gen5w/launcher/render/KmWay;->edge:F

    const/high16 v5, 0x40200000    # 2.5f

    mul-float/2addr v3, v5

    cmpl-float v3, v4, v3

    if-lez v3, :cond_e6

    .line 811
    :cond_dd
    :goto_dd
    if-gez v2, :cond_8c

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    goto :goto_8c

    :cond_e6
    move v3, v2

    .line 779
    :cond_e7
    const/4 v12, 0x0

    .line 780
    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v13, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f4

    move v2, v3

    .line 781
    goto :goto_dd

    .line 783
    :cond_f4
    const/4 v8, -0x1

    .line 784
    const-wide v6, 0x4058c00000000000L    # 99.0

    .line 785
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v2, v2, p3

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v5, v5, p2

    sub-float/2addr v2, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v5, v5, p3

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v10, v10, p2

    sub-float/2addr v5, v10

    invoke-static {v2, v5}, Lcom/gen5w/launcher/render/KmWay;->bearing(FF)F

    move-result v14

    .line 786
    const/4 v2, 0x0

    move v5, v2

    :goto_11a
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->out:[[I

    aget-object v2, v2, p3

    array-length v2, v2

    if-ge v5, v2, :cond_1e1

    .line 787
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->out:[[I

    aget-object v2, v2, p3

    aget v10, v2, v5

    .line 788
    move/from16 v0, p2

    if-ne v10, v0, :cond_133

    .line 786
    :cond_12f
    :goto_12f
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    goto :goto_11a

    .line 791
    :cond_133
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->by:[[I

    aget-object v2, v2, p3

    aget v15, v2, v5

    .line 792
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->names:Ljava/util/List;

    invoke-interface {v2, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1d1

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->names:Ljava/util/List;

    invoke-interface {v2, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/gen5w/launcher/render/KmWay;->names:Ljava/util/List;

    invoke-interface {v11, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d1

    const/4 v2, 0x1

    .line 793
    :goto_164
    move-object/from16 v0, p0

    move/from16 v1, p3

    invoke-direct {v0, v1, v10}, Lcom/gen5w/launcher/render/KmWay;->leaves(II)F

    move-result v10

    invoke-static {v14, v10}, Lcom/gen5w/launcher/render/KmWay;->between(FF)F

    move-result v10

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v11

    .line 794
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/gen5w/launcher/render/KmWay;->out:[[I

    aget-object v10, v10, p3

    array-length v10, v10

    const/16 v16, 0x3

    move/from16 v0, v16

    if-ge v10, v0, :cond_1d3

    const/16 v10, 0x96

    :goto_183
    int-to-float v10, v10

    cmpl-float v10, v11, v10

    if-gtz v10, :cond_12f

    .line 797
    mul-float/2addr v11, v11

    if-eqz v2, :cond_1db

    const/16 v10, 0x9c4

    :goto_18d
    int-to-float v10, v10

    div-float v10, v11, v10

    float-to-double v0, v10

    move-wide/from16 v16, v0

    if-nez v2, :cond_197

    if-ne v15, v9, :cond_1de

    :cond_197
    const-wide/16 v10, 0x0

    :goto_199
    add-double v10, v10, v16

    const-wide v16, 0x3fbeb851eb851eb8L    # 0.12

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->kinds:Ljava/util/List;

    invoke-interface {v2, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v15

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->kinds:Ljava/util/List;

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    sub-int v2, v15, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-double v0, v2

    move-wide/from16 v18, v0

    mul-double v16, v16, v18

    add-double v10, v10, v16

    .line 798
    cmpg-double v2, v10, v6

    if-gez v2, :cond_12f

    move-wide v6, v10

    move v8, v5

    .line 800
    goto/16 :goto_12f

    .line 792
    :cond_1d1
    const/4 v2, 0x0

    goto :goto_164

    .line 794
    :cond_1d3
    if-eqz v2, :cond_1d8

    const/16 v10, 0x5f

    goto :goto_183

    :cond_1d8
    const/16 v10, 0x3e

    goto :goto_183

    .line 797
    :cond_1db
    const/16 v10, 0x2bc

    goto :goto_18d

    :cond_1de
    const-wide/high16 v10, 0x3fd0000000000000L    # 0.25

    goto :goto_199

    .line 804
    :cond_1e1
    if-ltz v8, :cond_1fb

    .line 805
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->by:[[I

    aget-object v2, v2, p3

    aget v2, v2, v8

    .line 806
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/KmWay;->out:[[I

    aget-object v5, v5, p3

    aget v5, v5, v8

    :goto_1f3
    move v6, v12

    move v9, v2

    move/from16 p2, p3

    move/from16 p3, v5

    .line 810
    goto/16 :goto_10

    .line 808
    :cond_1fb
    const/4 v5, -0x1

    move v2, v9

    goto :goto_1f3

    :cond_1fe
    move v2, v3

    goto/16 :goto_dd
.end method

.method private place(I)V
    .registers 10

    .prologue
    const/high16 v7, 0x42800000    # 64.0f

    const/high16 v6, 0x40800000    # 4.0f

    .line 173
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v1, v1, p1

    aget v0, v0, v1

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v2, v2, p1

    aget v1, v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    sub-float/2addr v0, v6

    div-float/2addr v0, v7

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 174
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v2, v2, p1

    aget v1, v1, v2

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget-object v3, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v3, v3, p1

    aget v2, v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    add-float/2addr v1, v6

    div-float/2addr v1, v7

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v3, v2

    .line 175
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v2, v2, p1

    aget v1, v1, v2

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget-object v4, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v4, v4, p1

    aget v2, v2, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    sub-float/2addr v1, v6

    div-float/2addr v1, v7

    float-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v1, v4

    .line 176
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget-object v4, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v4, v4, p1

    aget v2, v2, v4

    iget-object v4, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget-object v5, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v5, v5, p1

    aget v4, v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    add-float/2addr v2, v6

    div-float/2addr v2, v7

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    move v2, v0

    .line 177
    :goto_75
    if-gt v2, v3, :cond_8a

    move v0, v1

    .line 178
    :goto_78
    if-gt v0, v4, :cond_86

    .line 179
    iget-object v5, p0, Lcom/gen5w/launcher/render/KmWay;->cells:Ljava/util/HashMap;

    invoke-static {v2, v0}, Lcom/gen5w/launcher/render/KmWay;->key(II)J

    move-result-wide v6

    invoke-static {v5, v6, v7, p1}, Lcom/gen5w/launcher/render/KmWay;->put(Ljava/util/HashMap;JI)V

    .line 178
    add-int/lit8 v0, v0, 0x1

    goto :goto_78

    .line 177
    :cond_86
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_75

    .line 182
    :cond_8a
    return-void
.end method

.method private push(Ljava/util/PriorityQueue;Lcom/gen5w/launcher/render/KmWay$Step;IIDIFLcom/gen5w/launcher/render/KmWay$Step;[F[I)V
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/PriorityQueue",
            "<",
            "Lcom/gen5w/launcher/render/KmWay$Step;",
            ">;",
            "Lcom/gen5w/launcher/render/KmWay$Step;",
            "IIDIF",
            "Lcom/gen5w/launcher/render/KmWay$Step;",
            "[F[I)V"
        }
    .end annotation

    .prologue
    .line 593
    iget v2, p2, Lcom/gen5w/launcher/render/KmWay$Step;->length:F

    iget-object v3, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v3, v3, p3

    iget-object v4, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget v5, p2, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v4, v4, v5

    sub-float/2addr v3, v4

    float-to-double v4, v3

    iget-object v3, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v3, v3, p3

    iget-object v6, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget v7, p2, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v6, v6, v7

    sub-float/2addr v3, v6

    float-to-double v6, v3

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    double-to-float v3, v4

    add-float v5, v2, v3

    move-wide/from16 v6, p5

    .line 595
    :goto_23
    move-object/from16 v0, p10

    array-length v2, v0

    move/from16 v0, p7

    if-ge v0, v2, :cond_58

    aget v2, p10, p7

    add-float v3, v2, p8

    const v4, 0x40266666    # 2.6f

    if-nez p7, :cond_50

    aget v2, p10, p7

    :goto_35
    const/4 v8, 0x0

    invoke-static {v2, v8}, Lcom/gen5w/launcher/render/KmWay;->slack(FZ)F

    move-result v2

    mul-float/2addr v2, v4

    sub-float v2, v5, v2

    const/high16 v4, 0x41600000    # 14.0f

    sub-float/2addr v2, v4

    cmpg-float v2, v3, v2

    if-gez v2, :cond_58

    .line 596
    add-int/lit8 v2, p7, 0x1

    aget v3, p11, p7

    invoke-static {v3}, Lcom/gen5w/launcher/render/KmWay;->missed(I)D

    move-result-wide v8

    add-double/2addr v6, v8

    move/from16 p7, v2

    goto :goto_23

    .line 595
    :cond_50
    aget v2, p10, p7

    add-int/lit8 v8, p7, -0x1

    aget v8, p10, v8

    sub-float/2addr v2, v8

    goto :goto_35

    .line 598
    :cond_58
    new-instance v2, Lcom/gen5w/launcher/render/KmWay$Step;

    move v3, p3

    move-object v4, p2

    move v8, p4

    invoke-direct/range {v2 .. v8}, Lcom/gen5w/launcher/render/KmWay$Step;-><init>(ILcom/gen5w/launcher/render/KmWay$Step;FDI)V

    .line 599
    move/from16 v0, p7

    iput v0, v2, Lcom/gen5w/launcher/render/KmWay$Step;->next:I

    .line 600
    move/from16 v0, p8

    iput v0, v2, Lcom/gen5w/launcher/render/KmWay$Step;->shift:F

    .line 601
    move-object/from16 v0, p9

    iput-object v0, v2, Lcom/gen5w/launcher/render/KmWay$Step;->bend:Lcom/gen5w/launcher/render/KmWay$Step;

    .line 602
    invoke-virtual {p1, v2}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    .line 603
    return-void
.end method

.method private static put(Ljava/util/HashMap;JI)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Long;",
            "[I>;JI)V"
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 122
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 123
    if-nez v0, :cond_23

    .line 124
    const/4 v0, 0x4

    new-array v0, v0, [I

    aput v1, v0, v3

    aput p3, v0, v1

    const/4 v1, 0x2

    aput v3, v0, v1

    const/4 v1, 0x3

    aput v3, v0, v1

    .line 131
    :goto_1b
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    return-void

    .line 126
    :cond_23
    aget v1, v0, v3

    add-int/lit8 v1, v1, 0x1

    array-length v2, v0

    if-ne v1, v2, :cond_31

    .line 127
    array-length v1, v0

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    .line 129
    :cond_31
    aget v1, v0, v3

    add-int/lit8 v1, v1, 0x1

    aput v1, v0, v3

    aput p3, v0, v1

    goto :goto_1b
.end method

.method private road(II)I
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 745
    move v0, v1

    :goto_2
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->out:[[I

    aget-object v2, v2, p1

    array-length v2, v2

    if-ge v0, v2, :cond_17

    .line 746
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->out:[[I

    aget-object v2, v2, p1

    aget v2, v2, v0

    if-ne v2, p2, :cond_18

    .line 747
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->by:[[I

    aget-object v1, v1, p1

    aget v1, v1, v0

    .line 750
    :cond_17
    return v1

    .line 745
    :cond_18
    add-int/lit8 v0, v0, 0x1

    goto :goto_2
.end method

.method private seg(III)V
    .registers 7

    .prologue
    .line 158
    if-eq p1, p2, :cond_14

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->pairs:Ljava/util/HashSet;

    if-ge p1, p2, :cond_15

    invoke-static {p1, p2}, Lcom/gen5w/launcher/render/KmWay;->key(II)J

    move-result-wide v0

    :goto_a
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 170
    :cond_14
    :goto_14
    return-void

    .line 158
    :cond_15
    invoke-static {p2, p1}, Lcom/gen5w/launcher/render/KmWay;->key(II)J

    move-result-wide v0

    goto :goto_a

    .line 161
    :cond_1a
    iget v0, p0, Lcom/gen5w/launcher/render/KmWay;->segs:I

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    array-length v1, v1

    if-ne v0, v1, :cond_45

    .line 162
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    iget v1, p0, Lcom/gen5w/launcher/render/KmWay;->segs:I

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    .line 163
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    iget v1, p0, Lcom/gen5w/launcher/render/KmWay;->segs:I

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    .line 164
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->road:[I

    iget v1, p0, Lcom/gen5w/launcher/render/KmWay;->segs:I

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->road:[I

    .line 166
    :cond_45
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    iget v1, p0, Lcom/gen5w/launcher/render/KmWay;->segs:I

    aput p1, v0, v1

    .line 167
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    iget v1, p0, Lcom/gen5w/launcher/render/KmWay;->segs:I

    aput p2, v0, v1

    .line 168
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->road:[I

    iget v1, p0, Lcom/gen5w/launcher/render/KmWay;->segs:I

    aput p3, v0, v1

    .line 169
    iget v0, p0, Lcom/gen5w/launcher/render/KmWay;->segs:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/gen5w/launcher/render/KmWay;->segs:I

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/KmWay;->place(I)V

    goto :goto_14
.end method

.method private static slack(FZ)F
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 446
    if-eqz p1, :cond_f

    const/high16 v0, 0x41c00000    # 24.0f

    const v1, 0x3cf5c28f    # 0.03f

    invoke-static {v2, p0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    :goto_e
    return v0

    :cond_f
    const/high16 v0, 0x41300000    # 11.0f

    const v1, 0x3d4ccccd    # 0.05f

    invoke-static {v2, p0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    goto :goto_e
.end method

.method private split(II)V
    .registers 8

    .prologue
    .line 186
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v2, v0, p1

    .line 187
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v3, v0, p1

    .line 188
    if-eq p2, v3, :cond_c

    if-ne p2, v2, :cond_d

    .line 198
    :cond_c
    :goto_c
    return-void

    .line 191
    :cond_d
    iget-object v4, p0, Lcom/gen5w/launcher/render/KmWay;->pairs:Ljava/util/HashSet;

    if-ge v3, v2, :cond_3a

    invoke-static {v3, v2}, Lcom/gen5w/launcher/render/KmWay;->key(II)J

    move-result-wide v0

    :goto_15
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 192
    iget-object v4, p0, Lcom/gen5w/launcher/render/KmWay;->pairs:Ljava/util/HashSet;

    if-ge v3, p2, :cond_3f

    invoke-static {v3, p2}, Lcom/gen5w/launcher/render/KmWay;->key(II)J

    move-result-wide v0

    :goto_24
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 193
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aput p2, v0, p1

    .line 197
    :goto_32
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->road:[I

    aget v0, v0, p1

    invoke-direct {p0, p2, v2, v0}, Lcom/gen5w/launcher/render/KmWay;->seg(III)V

    goto :goto_c

    .line 191
    :cond_3a
    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/KmWay;->key(II)J

    move-result-wide v0

    goto :goto_15

    .line 192
    :cond_3f
    invoke-static {p2, v3}, Lcom/gen5w/launcher/render/KmWay;->key(II)J

    move-result-wide v0

    goto :goto_24

    .line 195
    :cond_44
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aput v3, v0, p1

    goto :goto_32
.end method

.method private starts(FFFLjava/util/HashMap;Ljava/util/Collection;)V
    .registers 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFF",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "[F>;",
            "Ljava/util/Collection",
            "<",
            "Lcom/gen5w/launcher/render/KmWay$Step;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 408
    new-instance v15, Ljava/util/HashSet;

    invoke-direct {v15}, Ljava/util/HashSet;-><init>()V

    .line 409
    const/4 v2, -0x1

    move v14, v2

    :goto_7
    const/4 v2, 0x1

    if-gt v14, v2, :cond_198

    .line 410
    const/4 v2, -0x1

    move v13, v2

    :goto_c
    const/4 v2, 0x1

    if-gt v13, v2, :cond_193

    .line 411
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->cells:Ljava/util/HashMap;

    const/high16 v3, 0x42800000    # 64.0f

    div-float v3, p1, v3

    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v3, v4

    add-int/2addr v3, v14

    const/high16 v4, 0x42800000    # 64.0f

    div-float v4, p2, v4

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    add-int/2addr v4, v13

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/KmWay;->key(II)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, [I

    .line 412
    const/4 v2, 0x1

    move v12, v2

    :goto_3a
    if-eqz v9, :cond_18e

    const/4 v2, 0x0

    aget v2, v9, v2

    if-gt v12, v2, :cond_18e

    .line 413
    aget v16, v9, v12

    .line 414
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v2, v2, v16

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v3, v3, v16

    if-eq v2, v3, :cond_5b

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5f

    .line 412
    :cond_5b
    add-int/lit8 v2, v12, 0x1

    move v12, v2

    goto :goto_3a

    .line 417
    :cond_5f
    const/4 v2, 0x0

    move v11, v2

    :goto_61
    const/4 v2, 0x2

    if-ge v11, v2, :cond_5b

    .line 418
    if-nez v11, :cond_100

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v2, v2, v16

    move v10, v2

    .line 419
    :goto_6d
    if-nez v11, :cond_109

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v3, v2, v16

    .line 420
    :goto_75
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v2, v2, v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v4, v4, v10

    sub-float/2addr v2, v4

    .line 421
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v4, v4, v3

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v5, v5, v10

    sub-float/2addr v4, v5

    .line 422
    mul-float v5, v2, v2

    mul-float v6, v4, v4

    add-float v8, v5, v6

    .line 423
    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v7, v7, v10

    sub-float v7, p1, v7

    mul-float/2addr v7, v2

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    move-object/from16 v17, v0

    aget v17, v17, v10

    sub-float v17, p2, v17

    mul-float v17, v17, v4

    add-float v7, v7, v17

    div-float/2addr v7, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v17

    .line 424
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v5, v5, v10

    mul-float v6, v17, v2

    add-float v18, v5, v6

    .line 425
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v5, v5, v10

    mul-float v6, v17, v4

    add-float v19, v5, v6

    .line 426
    sub-float v5, v18, p1

    float-to-double v6, v5

    sub-float v5, v19, p2

    float-to-double v0, v5

    move-wide/from16 v20, v0

    move-wide/from16 v0, v20

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    double-to-float v5, v6

    .line 427
    invoke-static {v2, v4}, Lcom/gen5w/launcher/render/KmWay;->bearing(FF)F

    move-result v2

    move/from16 v0, p3

    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/KmWay;->between(FF)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 428
    const/high16 v4, 0x41e00000    # 28.0f

    cmpl-float v4, v5, v4

    if-gtz v4, :cond_fb

    const/high16 v4, 0x42480000    # 50.0f

    cmpl-float v4, v2, v4

    if-gtz v4, :cond_fb

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v4, v17, v4

    if-ltz v4, :cond_111

    .line 417
    :cond_fb
    :goto_fb
    add-int/lit8 v2, v11, 0x1

    move v11, v2

    goto/16 :goto_61

    .line 418
    :cond_100
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v2, v2, v16

    move v10, v2

    goto/16 :goto_6d

    .line 419
    :cond_109
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v3, v2, v16

    goto/16 :goto_75

    .line 431
    :cond_111
    mul-float v4, v5, v5

    const/high16 v5, 0x42b40000    # 90.0f

    div-float/2addr v4, v5

    mul-float/2addr v2, v2

    const/high16 v5, 0x43fa0000    # 500.0f

    div-float/2addr v2, v5

    add-float/2addr v2, v4

    float-to-double v6, v2

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->kinds:Ljava/util/List;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->road:[I

    aget v4, v4, v16

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v4, 0x6

    if-lt v2, v4, :cond_18b

    const-wide v4, 0x3ff3333333333333L    # 1.2

    :goto_138
    add-double/2addr v6, v4

    .line 432
    new-instance v2, Lcom/gen5w/launcher/render/KmWay$Step;

    const/4 v4, 0x0

    float-to-double v0, v8

    move-wide/from16 v20, v0

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v20

    move-wide/from16 v0, v20

    double-to-float v5, v0

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float v8, v8, v17

    mul-float/2addr v5, v8

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/gen5w/launcher/render/KmWay;->road:[I

    aget v8, v8, v16

    invoke-direct/range {v2 .. v8}, Lcom/gen5w/launcher/render/KmWay$Step;-><init>(ILcom/gen5w/launcher/render/KmWay$Step;FDI)V

    .line 433
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object/from16 v0, p4

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    .line 434
    if-eqz v4, :cond_16a

    const/4 v5, 0x2

    aget v4, v4, v5

    float-to-double v4, v4

    cmpl-double v4, v4, v6

    if-lez v4, :cond_fb

    .line 435
    :cond_16a
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x4

    new-array v4, v4, [F

    const/4 v5, 0x0

    aput v18, v4, v5

    const/4 v5, 0x1

    aput v19, v4, v5

    const/4 v5, 0x2

    double-to-float v6, v6

    aput v6, v4, v5

    const/4 v5, 0x3

    int-to-float v6, v10

    aput v6, v4, v5

    move-object/from16 v0, p4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 436
    move-object/from16 v0, p5

    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_fb

    .line 431
    :cond_18b
    const-wide/16 v4, 0x0

    goto :goto_138

    .line 410
    :cond_18e
    add-int/lit8 v2, v13, 0x1

    move v13, v2

    goto/16 :goto_c

    .line 409
    :cond_193
    add-int/lit8 v2, v14, 0x1

    move v14, v2

    goto/16 :goto_7

    .line 442
    :cond_198
    return-void
.end method

.method private straight(IIF)I
    .registers 14

    .prologue
    .line 373
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v0, v0, p2

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v1, v1, p1

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v1, v1, p2

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v2, v2, p1

    sub-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmWay;->bearing(FF)F

    move-result v5

    .line 374
    const/4 v1, -0x1

    .line 375
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->out:[[I

    aget-object v6, v0, p2

    array-length v7, v6

    const/4 v0, 0x0

    move v4, v0

    move v3, p3

    :goto_1f
    if-ge v4, v7, :cond_4f

    aget v0, v6, v4

    .line 376
    if-ne v0, p1, :cond_30

    const/high16 v2, 0x43340000    # 180.0f

    .line 377
    :goto_27
    cmpg-float v8, v2, v3

    if-gez v8, :cond_50

    .line 375
    :goto_2b
    add-int/lit8 v4, v4, 0x1

    move v1, v0

    move v3, v2

    goto :goto_1f

    .line 376
    :cond_30
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v2, v2, v0

    iget-object v8, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v8, v8, p2

    sub-float/2addr v2, v8

    iget-object v8, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v8, v8, v0

    iget-object v9, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v9, v9, p2

    sub-float/2addr v8, v9

    invoke-static {v2, v8}, Lcom/gen5w/launcher/render/KmWay;->bearing(FF)F

    move-result v2

    invoke-static {v5, v2}, Lcom/gen5w/launcher/render/KmWay;->between(FF)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    goto :goto_27

    .line 382
    :cond_4f
    return v1

    :cond_50
    move v0, v1

    move v2, v3

    goto :goto_2b
.end method

.method private unsure(Lcom/gen5w/launcher/render/KmWay$Step;F)F
    .registers 11

    .prologue
    .line 879
    move v2, p2

    .line 880
    :goto_1
    if-eqz p1, :cond_c0

    iget-object v0, p1, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    if-eqz v0, :cond_c0

    .line 881
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->out:[[I

    iget-object v1, p1, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget v1, v1, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget-object v3, v0, v1

    .line 882
    array-length v0, v3

    const/4 v1, 0x3

    if-lt v0, v1, :cond_19

    iget-object v0, p1, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget-object v0, v0, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    if-nez v0, :cond_1c

    .line 880
    :cond_19
    iget-object p1, p1, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    goto :goto_1

    .line 885
    :cond_1c
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget-object v1, p1, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget v1, v1, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v0, v0, v1

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget-object v4, p1, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget-object v4, v4, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget v4, v4, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v1, v1, v4

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget-object v4, p1, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget v4, v4, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v1, v1, v4

    iget-object v4, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget-object v5, p1, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget-object v5, v5, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget v5, v5, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v4, v4, v5

    sub-float/2addr v1, v4

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmWay;->bearing(FF)F

    move-result v4

    .line 886
    iget-object v0, p1, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget v0, v0, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    iget v1, p1, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    invoke-direct {p0, v0, v1}, Lcom/gen5w/launcher/render/KmWay;->leaves(II)F

    move-result v0

    invoke-static {v4, v0}, Lcom/gen5w/launcher/render/KmWay;->between(FF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v5

    .line 887
    const/4 v0, 0x0

    move v1, v0

    :goto_5a
    array-length v0, v3

    if-ge v1, v0, :cond_19

    .line 888
    aget v0, v3, v1

    iget v6, p1, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    if-eq v0, v6, :cond_bc

    aget v0, v3, v1

    iget-object v6, p1, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget-object v6, v6, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget v6, v6, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    if-eq v0, v6, :cond_bc

    iget-object v0, p1, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget v0, v0, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v6, v3, v1

    invoke-direct {p0, v0, v6}, Lcom/gen5w/launcher/render/KmWay;->leaves(II)F

    move-result v0

    invoke-static {v4, v0}, Lcom/gen5w/launcher/render/KmWay;->between(FF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v6, 0x41e00000    # 28.0f

    const/high16 v7, 0x41400000    # 12.0f

    add-float/2addr v7, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    cmpg-float v0, v0, v6

    if-gez v0, :cond_bc

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->kinds:Ljava/util/List;

    iget-object v6, p0, Lcom/gen5w/launcher/render/KmWay;->by:[[I

    iget-object v7, p1, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget v7, v7, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget-object v6, v6, v7

    aget v6, v6, v1

    .line 889
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->kinds:Ljava/util/List;

    iget v7, p1, Lcom/gen5w/launcher/render/KmWay$Step;->road:I

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    if-gt v6, v0, :cond_bc

    .line 890
    iget-object v0, p1, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget v0, v0, Lcom/gen5w/launcher/render/KmWay$Step;->length:F

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 887
    :cond_bc
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_5a

    .line 894
    :cond_c0
    return v2
.end method


# virtual methods
.method add([IILjava/lang/String;)V
    .registers 16

    .prologue
    const/4 v6, -0x1

    const/4 v2, 0x0

    .line 76
    if-ltz p2, :cond_d

    const/4 v0, 0x6

    if-gt p2, v0, :cond_d

    if-eqz p1, :cond_d

    array-length v0, p1

    const/4 v1, 0x4

    if-ge v0, v1, :cond_e

    .line 107
    :cond_d
    return-void

    .line 79
    :cond_e
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->names:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    .line 80
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->names:Ljava/util/List;

    if-nez p3, :cond_1a

    const-string p3, ""

    :cond_1a
    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->kinds:Ljava/util/List;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    const/4 v0, 0x0

    move v1, v2

    move v3, v2

    move v5, v6

    :goto_2a
    add-int/lit8 v2, v0, 0x1

    array-length v4, p1

    if-ge v2, v4, :cond_d

    .line 86
    aget v2, p1, v0

    int-to-double v8, v2

    iget-wide v10, p0, Lcom/gen5w/launcher/render/KmWay;->midX:D

    sub-double/2addr v8, v10

    iget-wide v10, p0, Lcom/gen5w/launcher/render/KmWay;->metre:D

    mul-double/2addr v8, v10

    double-to-float v4, v8

    .line 87
    add-int/lit8 v2, v0, 0x1

    aget v2, p1, v2

    int-to-double v8, v2

    iget-wide v10, p0, Lcom/gen5w/launcher/render/KmWay;->midY:D

    sub-double/2addr v8, v10

    iget-wide v10, p0, Lcom/gen5w/launcher/render/KmWay;->metre:D

    mul-double/2addr v8, v10

    double-to-float v2, v8

    .line 88
    if-lez v0, :cond_75

    .line 89
    invoke-static {v3, v1, v4, v2}, Lcom/gen5w/launcher/render/KmWay;->away(FFFF)F

    move-result v8

    iget v9, p0, Lcom/gen5w/launcher/render/KmWay;->radius:F

    cmpg-float v8, v8, v9

    if-gtz v8, :cond_7f

    .line 90
    if-ltz v5, :cond_7a

    .line 91
    :goto_53
    invoke-direct {p0, v4, v2}, Lcom/gen5w/launcher/render/KmWay;->node(FF)I

    move-result v1

    .line 92
    invoke-direct {p0, v5, v1, v7}, Lcom/gen5w/launcher/render/KmWay;->seg(III)V

    .line 93
    const/4 v3, 0x2

    if-ne v0, v3, :cond_66

    .line 94
    iget-object v3, p0, Lcom/gen5w/launcher/render/KmWay;->ends:Ljava/util/List;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    :cond_66
    add-int/lit8 v3, v0, 0x3

    array-length v5, p1

    if-lt v3, v5, :cond_74

    .line 97
    iget-object v3, p0, Lcom/gen5w/launcher/render/KmWay;->ends:Ljava/util/List;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_74
    move v5, v1

    .line 85
    :cond_75
    :goto_75
    add-int/lit8 v0, v0, 0x2

    move v1, v2

    move v3, v4

    goto :goto_2a

    .line 90
    :cond_7a
    invoke-direct {p0, v3, v1}, Lcom/gen5w/launcher/render/KmWay;->node(FF)I

    move-result v5

    goto :goto_53

    :cond_7f
    move v5, v6

    .line 101
    goto :goto_75
.end method

.method find(FFFIIFFF)Lcom/gen5w/launcher/render/KmWay$Line;
    .registers 47

    .prologue
    .line 610
    new-instance v9, Ljava/util/PriorityQueue;

    const/16 v4, 0x40

    new-instance v5, Lcom/gen5w/launcher/render/KmWay$2;

    move-object/from16 v0, p0

    invoke-direct {v5, v0}, Lcom/gen5w/launcher/render/KmWay$2;-><init>(Lcom/gen5w/launcher/render/KmWay;)V

    invoke-direct {v9, v4, v5}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    .line 616
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    move-object/from16 v4, p0

    move/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    .line 617
    invoke-direct/range {v4 .. v9}, Lcom/gen5w/launcher/render/KmWay;->starts(FFFLjava/util/HashMap;Ljava/util/Collection;)V

    .line 618
    if-ltz p4, :cond_cd

    const/16 v4, 0xf

    move/from16 v0, p5

    if-lt v0, v4, :cond_2c

    const/16 v4, 0x159

    move/from16 v0, p5

    if-le v0, v4, :cond_38

    :cond_2c
    const/16 v4, 0x3e8

    move/from16 v0, p5

    if-eq v0, v4, :cond_38

    const/16 v4, 0x3e9

    move/from16 v0, p5

    if-ne v0, v4, :cond_cd

    :cond_38
    const/4 v4, 0x1

    move v5, v4

    .line 619
    :goto_3a
    const/16 v4, 0x3e8

    move/from16 v0, p5

    if-eq v0, v4, :cond_46

    const/16 v4, 0x3e9

    move/from16 v0, p5

    if-ne v0, v4, :cond_d1

    :cond_46
    const/4 v4, 0x1

    move/from16 v28, v4

    .line 620
    :goto_49
    const/16 v4, 0x3e8

    move/from16 v0, p4

    if-ge v0, v4, :cond_d6

    const/high16 v4, 0x41e00000    # 28.0f

    move/from16 v0, p4

    int-to-float v6, v0

    const v7, 0x3d8f5c29    # 0.07f

    mul-float/2addr v6, v7

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    move/from16 v27, v4

    .line 621
    :goto_5e
    if-eqz v5, :cond_e7

    move/from16 v0, p4

    int-to-float v4, v0

    sub-float v4, v4, v27

    cmpg-float v4, v4, p6

    if-gez v4, :cond_e7

    move/from16 v0, p4

    int-to-float v4, v0

    add-float v4, v4, v27

    move-object/from16 v0, p0

    iget v5, v0, Lcom/gen5w/launcher/render/KmWay;->radius:F

    const v6, 0x3fcccccd    # 1.6f

    mul-float/2addr v5, v6

    cmpg-float v4, v4, v5

    if-gez v4, :cond_e7

    const/4 v4, 0x1

    move/from16 v26, v4

    .line 622
    :goto_7d
    if-eqz v26, :cond_eb

    move/from16 v0, p4

    int-to-float v4, v0

    add-float v4, v4, v27

    move v5, v4

    .line 623
    :goto_85
    const/16 v16, 0x0

    .line 624
    const/4 v13, -0x1

    .line 625
    const-wide/high16 v10, 0x401c000000000000L    # 7.0

    .line 626
    const-wide v14, 0x4058c00000000000L    # 99.0

    .line 627
    new-instance v29, Ljava/util/HashMap;

    invoke-direct/range {v29 .. v29}, Ljava/util/HashMap;-><init>()V

    .line 628
    const/4 v4, 0x0

    .line 629
    :goto_95
    invoke-virtual {v9}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5f6

    add-int/lit8 v18, v4, 0x1

    const/16 v6, 0x2328

    if-ge v4, v6, :cond_5f6

    .line 630
    invoke-virtual {v9}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/gen5w/launcher/render/KmWay$Step;

    .line 631
    iget-wide v6, v12, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    const-wide/high16 v20, 0x401c000000000000L    # 7.0

    const-wide v22, 0x3ff4cccccccccccdL    # 1.3

    add-double v22, v22, v10

    invoke-static/range {v20 .. v23}, Ljava/lang/Math;->min(DD)D

    move-result-wide v20

    cmpl-double v4, v6, v20

    if-ltz v4, :cond_ee

    move v7, v13

    move-object/from16 v18, v16

    .line 700
    :goto_bd
    if-eqz v18, :cond_cb

    if-ltz v7, :cond_451

    const-wide v4, 0x3ff4cccccccccccdL    # 1.3

    add-double/2addr v4, v10

    cmpg-double v4, v14, v4

    if-gez v4, :cond_451

    .line 701
    :cond_cb
    const/4 v4, 0x0

    .line 741
    :goto_cc
    return-object v4

    .line 618
    :cond_cd
    const/4 v4, 0x0

    move v5, v4

    goto/16 :goto_3a

    .line 619
    :cond_d1
    const/4 v4, 0x0

    move/from16 v28, v4

    goto/16 :goto_49

    .line 620
    :cond_d6
    const/high16 v4, 0x42f00000    # 120.0f

    move/from16 v0, p4

    int-to-float v6, v0

    const v7, 0x3d8f5c29    # 0.07f

    mul-float/2addr v6, v7

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    move/from16 v27, v4

    goto/16 :goto_5e

    .line 621
    :cond_e7
    const/4 v4, 0x0

    move/from16 v26, v4

    goto :goto_7d

    :cond_eb
    move/from16 v5, p6

    .line 622
    goto :goto_85

    .line 634
    :cond_ee
    iget-object v4, v12, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    if-nez v4, :cond_118

    const/4 v4, -0x1

    move/from16 v24, v4

    .line 635
    :goto_f5
    iget v4, v12, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    move/from16 v0, v24

    invoke-static {v4, v0}, Lcom/gen5w/launcher/render/KmWay;->key(II)J

    move-result-wide v20

    .line 636
    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    move-object/from16 v0, v29

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 637
    if-eqz v4, :cond_121

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-eqz v26, :cond_11f

    const/4 v6, 0x3

    :goto_112
    if-lt v7, v6, :cond_121

    move/from16 v4, v18

    .line 638
    goto/16 :goto_95

    .line 634
    :cond_118
    iget-object v4, v12, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget v4, v4, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    move/from16 v24, v4

    goto :goto_f5

    .line 637
    :cond_11f
    const/4 v6, 0x1

    goto :goto_112

    .line 640
    :cond_121
    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    if-nez v4, :cond_1a3

    const/4 v4, 0x1

    :goto_128
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object/from16 v0, v29

    invoke-virtual {v0, v6, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 641
    invoke-static {v12, v8}, Lcom/gen5w/launcher/render/KmWay;->begin(Lcom/gen5w/launcher/render/KmWay$Step;Ljava/util/HashMap;)[F

    move-result-object v4

    .line 642
    const/4 v6, 0x0

    aget v6, v4, v6

    const/4 v7, 0x1

    aget v4, v4, v7

    move-object/from16 v0, p0

    move/from16 v1, p3

    invoke-direct {v0, v12, v6, v4, v1}, Lcom/gen5w/launcher/render/KmWay;->arrives(Lcom/gen5w/launcher/render/KmWay$Step;FFF)F

    move-result v22

    .line 643
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->out:[[I

    iget v6, v12, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget-object v30, v4, v6

    .line 644
    move-object/from16 v0, v30

    array-length v4, v0

    new-array v0, v4, [F

    move-object/from16 v31, v0

    .line 645
    const/16 v17, 0x0

    .line 646
    const v7, -0x3b864000    # -999.0f

    .line 647
    const v6, 0x4479c000    # 999.0f

    .line 648
    const/4 v4, 0x0

    move/from16 v19, v6

    move/from16 v20, v7

    move/from16 v21, v17

    :goto_161
    move-object/from16 v0, v30

    array-length v6, v0

    if-ge v4, v6, :cond_1bc

    .line 649
    aget v6, v30, v4

    move/from16 v0, v24

    if-ne v6, v0, :cond_1ab

    const/high16 v6, 0x43340000    # 180.0f

    :goto_16e
    aput v6, v31, v4

    .line 650
    aget v6, v31, v4

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const/high16 v7, 0x42960000    # 75.0f

    cmpg-float v6, v6, v7

    if-gez v6, :cond_5ee

    aget v6, v30, v4

    move/from16 v0, v24

    if-eq v6, v0, :cond_5ee

    .line 651
    add-int/lit8 v21, v21, 0x1

    .line 652
    aget v6, v31, v4

    move/from16 v0, v20

    invoke-static {v0, v6}, Ljava/lang/Math;->max(FF)F

    move-result v20

    .line 653
    aget v6, v31, v4

    move/from16 v0, v19

    invoke-static {v0, v6}, Ljava/lang/Math;->min(FF)F

    move-result v19

    move/from16 v6, v19

    move/from16 v7, v20

    move/from16 v17, v21

    .line 648
    :goto_19a
    add-int/lit8 v4, v4, 0x1

    move/from16 v19, v6

    move/from16 v20, v7

    move/from16 v21, v17

    goto :goto_161

    .line 640
    :cond_1a3
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_128

    .line 649
    :cond_1ab
    iget v6, v12, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v7, v30, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v6, v7}, Lcom/gen5w/launcher/render/KmWay;->leaves(II)F

    move-result v6

    move/from16 v0, v22

    invoke-static {v0, v6}, Lcom/gen5w/launcher/render/KmWay;->between(FF)F

    move-result v6

    goto :goto_16e

    .line 656
    :cond_1bc
    move-object/from16 v0, v30

    array-length v4, v0

    const/4 v6, 0x2

    if-le v4, v6, :cond_23d

    const/4 v4, 0x1

    move/from16 v25, v4

    .line 657
    :goto_1c5
    if-eqz v26, :cond_2f0

    if-nez v28, :cond_2f0

    if-eqz v25, :cond_2f0

    iget v4, v12, Lcom/gen5w/launcher/render/KmWay$Step;->length:F

    move/from16 v0, p4

    int-to-float v6, v0

    sub-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpg-float v4, v4, v27

    if-gtz v4, :cond_2f0

    .line 658
    iget v4, v12, Lcom/gen5w/launcher/render/KmWay$Step;->length:F

    move/from16 v0, p4

    int-to-float v6, v0

    sub-float/2addr v4, v6

    float-to-double v0, v4

    move-wide/from16 v22, v0

    const/16 v4, 0x3e8

    move/from16 v0, p4

    if-ge v0, v4, :cond_241

    const-wide/high16 v6, 0x4022000000000000L    # 9.0

    const-wide v32, 0x3f947ae147ae147bL    # 0.02

    move/from16 v0, p4

    int-to-double v0, v0

    move-wide/from16 v34, v0

    mul-double v32, v32, v34

    add-double v6, v6, v32

    :goto_1f8
    div-double v32, v22, v6

    .line 659
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget v6, v12, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v4, v4, v6

    sub-float v4, v4, p7

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v6, 0x41400000    # 12.0f

    cmpg-float v4, v4, v6

    if-gez v4, :cond_244

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget v6, v12, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v4, v4, v6

    sub-float v4, v4, p8

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v6, 0x41400000    # 12.0f

    cmpg-float v4, v4, v6

    if-gez v4, :cond_244

    const/4 v4, 0x1

    move/from16 v22, v4

    .line 660
    :goto_225
    const/4 v4, 0x0

    move/from16 v17, v4

    move-wide v6, v14

    :goto_229
    move-object/from16 v0, v30

    array-length v4, v0

    move/from16 v0, v17

    if-ge v0, v4, :cond_5fe

    .line 661
    aget v4, v30, v17

    move/from16 v0, v24

    if-ne v4, v0, :cond_248

    move v4, v13

    .line 660
    :goto_237
    add-int/lit8 v14, v17, 0x1

    move/from16 v17, v14

    move v13, v4

    goto :goto_229

    .line 656
    :cond_23d
    const/4 v4, 0x0

    move/from16 v25, v4

    goto :goto_1c5

    .line 658
    :cond_241
    const-wide/high16 v6, 0x404e000000000000L    # 60.0

    goto :goto_1f8

    .line 659
    :cond_244
    const/4 v4, 0x0

    move/from16 v22, v4

    goto :goto_225

    .line 664
    :cond_248
    iget-wide v14, v12, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    mul-double v34, v32, v32

    add-double v14, v14, v34

    aget v4, v31, v17

    move/from16 v0, p5

    move/from16 v1, v20

    move/from16 v2, v19

    move/from16 v3, v21

    invoke-static {v0, v4, v1, v2, v3}, Lcom/gen5w/launcher/render/KmWay;->fits(IFFFI)D

    move-result-wide v34

    add-double v34, v34, v14

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->kinds:Ljava/util/List;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/gen5w/launcher/render/KmWay;->by:[[I

    iget v15, v12, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget-object v14, v14, v15

    aget v14, v14, v17

    invoke-interface {v4, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v14, 0x6

    if-lt v4, v14, :cond_2e4

    const-wide v14, 0x3fe999999999999aL    # 0.8

    :goto_27e
    add-double v34, v34, v14

    if-eqz v22, :cond_2e7

    const-wide/high16 v14, 0x3ff8000000000000L    # 1.5

    :goto_284
    sub-double v14, v34, v14

    .line 665
    if-eqz v16, :cond_2ea

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    move-object/from16 v0, v16

    iget v0, v0, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    move/from16 v23, v0

    aget v4, v4, v23

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    move-object/from16 v23, v0

    iget v0, v12, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    move/from16 v34, v0

    aget v23, v23, v34

    sub-float v4, v4, v23

    float-to-double v0, v4

    move-wide/from16 v34, v0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    move-object/from16 v0, v16

    iget v0, v0, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    move/from16 v23, v0

    aget v4, v4, v23

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    move-object/from16 v23, v0

    iget v0, v12, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    move/from16 v36, v0

    aget v23, v23, v36

    sub-float v4, v4, v23

    float-to-double v0, v4

    move-wide/from16 v36, v0

    invoke-static/range {v34 .. v37}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v34

    const-wide/high16 v36, 0x4039000000000000L    # 25.0

    cmpg-double v4, v34, v36

    if-gez v4, :cond_2ea

    const/4 v4, 0x1

    .line 666
    :goto_2cd
    cmpl-double v23, v14, v10

    if-ltz v23, :cond_2d7

    if-nez v4, :cond_2d7

    .line 667
    invoke-static {v6, v7, v14, v15}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    .line 669
    :cond_2d7
    cmpg-double v23, v14, v10

    if-gez v23, :cond_5fb

    .line 670
    if-eqz v4, :cond_2ec

    .line 673
    :cond_2dd
    :goto_2dd
    aget v4, v30, v17

    move-wide v10, v14

    move-object/from16 v16, v12

    goto/16 :goto_237

    .line 664
    :cond_2e4
    const-wide/16 v14, 0x0

    goto :goto_27e

    :cond_2e7
    const-wide/16 v14, 0x0

    goto :goto_284

    .line 665
    :cond_2ea
    const/4 v4, 0x0

    goto :goto_2cd

    .line 670
    :cond_2ec
    if-eqz v16, :cond_2dd

    move-wide v6, v10

    goto :goto_2dd

    :cond_2f0
    move-wide/from16 v20, v14

    move-wide/from16 v22, v10

    move/from16 v17, v13

    move-object/from16 v19, v16

    .line 677
    :goto_2f8
    if-eqz v26, :cond_2fc

    if-eqz v28, :cond_315

    :cond_2fc
    iget v6, v12, Lcom/gen5w/launcher/render/KmWay$Step;->length:F

    if-eqz v28, :cond_313

    if-eqz v26, :cond_313

    move/from16 v0, p4

    int-to-float v4, v0

    :goto_305
    cmpl-float v4, v6, v4

    if-ltz v4, :cond_315

    .line 679
    const/4 v13, -0x1

    .line 680
    iget-wide v10, v12, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    move-wide/from16 v14, v20

    move v7, v13

    move-object/from16 v18, v12

    .line 681
    goto/16 :goto_bd

    :cond_313
    move v4, v5

    .line 677
    goto :goto_305

    .line 683
    :cond_315
    iget v4, v12, Lcom/gen5w/launcher/render/KmWay$Step;->length:F

    cmpl-float v4, v4, v5

    if-lez v4, :cond_327

    move/from16 v4, v18

    move-wide/from16 v14, v20

    move-wide/from16 v10, v22

    move/from16 v13, v17

    move-object/from16 v16, v19

    .line 684
    goto/16 :goto_95

    .line 686
    :cond_327
    const/4 v4, 0x0

    move v6, v4

    :goto_329
    move-object/from16 v0, v30

    array-length v4, v0

    if-ge v6, v4, :cond_445

    .line 687
    aget v4, v31, v6

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v13

    .line 688
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->names:Ljava/util/List;

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/gen5w/launcher/render/KmWay;->by:[[I

    iget v10, v12, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget-object v7, v7, v10

    aget v7, v7, v6

    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_390

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->names:Ljava/util/List;

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/gen5w/launcher/render/KmWay;->by:[[I

    iget v10, v12, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget-object v7, v7, v10

    aget v7, v7, v6

    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/gen5w/launcher/render/KmWay;->names:Ljava/util/List;

    iget v10, v12, Lcom/gen5w/launcher/render/KmWay$Step;->road:I

    invoke-interface {v7, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_390

    const/4 v4, 0x1

    .line 689
    :goto_373
    aget v7, v30, v6

    move/from16 v0, v24

    if-eq v7, v0, :cond_38c

    if-eqz v25, :cond_384

    if-eqz v4, :cond_392

    const/16 v7, 0x5f

    :goto_37f
    int-to-float v7, v7

    cmpl-float v7, v13, v7

    if-gtz v7, :cond_38c

    :cond_384
    if-nez v25, :cond_395

    const/high16 v7, 0x43160000    # 150.0f

    cmpl-float v7, v13, v7

    if-lez v7, :cond_395

    .line 686
    :cond_38c
    :goto_38c
    add-int/lit8 v4, v6, 0x1

    move v6, v4

    goto :goto_329

    .line 688
    :cond_390
    const/4 v4, 0x0

    goto :goto_373

    .line 689
    :cond_392
    const/16 v7, 0x3e

    goto :goto_37f

    .line 692
    :cond_395
    const-wide/16 v10, 0x0

    .line 693
    if-eqz v25, :cond_5eb

    .line 694
    mul-float v10, v13, v13

    if-eqz v4, :cond_43d

    const/16 v7, 0x9c4

    :goto_39f
    int-to-float v7, v7

    div-float v7, v10, v7

    float-to-double v14, v7

    if-nez v4, :cond_3b3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->by:[[I

    iget v7, v12, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget-object v4, v4, v7

    aget v4, v4, v6

    iget v7, v12, Lcom/gen5w/launcher/render/KmWay$Step;->road:I

    if-ne v4, v7, :cond_441

    :cond_3b3
    const-wide/16 v10, 0x0

    :goto_3b5
    add-double/2addr v10, v14

    const-wide v14, 0x3fbeb851eb851eb8L    # 0.12

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->kinds:Ljava/util/List;

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/gen5w/launcher/render/KmWay;->by:[[I

    iget v13, v12, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget-object v7, v7, v13

    aget v7, v7, v6

    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v7

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->kinds:Ljava/util/List;

    iget v13, v12, Lcom/gen5w/launcher/render/KmWay$Step;->road:I

    invoke-interface {v4, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    sub-int v4, v7, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    int-to-double v0, v4

    move-wide/from16 v32, v0

    mul-double v14, v14, v32

    add-double/2addr v10, v14

    move-wide v14, v10

    .line 696
    :goto_3f0
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v7, v30, v6

    aget v4, v4, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget v10, v12, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v7, v7, v10

    sub-float/2addr v4, v7

    float-to-double v10, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v7, v30, v6

    aget v4, v4, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget v13, v12, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v7, v7, v13

    sub-float/2addr v4, v7

    float-to-double v0, v4

    move-wide/from16 v32, v0

    move-wide/from16 v0, v32

    invoke-static {v10, v11, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v10

    double-to-float v4, v10

    .line 697
    new-instance v10, Lcom/gen5w/launcher/render/KmWay$Step;

    aget v11, v30, v6

    iget v7, v12, Lcom/gen5w/launcher/render/KmWay$Step;->length:F

    add-float v13, v7, v4

    iget-wide v0, v12, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    move-wide/from16 v32, v0

    add-double v14, v14, v32

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay;->by:[[I

    iget v7, v12, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget-object v4, v4, v7

    aget v16, v4, v6

    invoke-direct/range {v10 .. v16}, Lcom/gen5w/launcher/render/KmWay$Step;-><init>(ILcom/gen5w/launcher/render/KmWay$Step;FDI)V

    invoke-virtual {v9, v10}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto/16 :goto_38c

    .line 694
    :cond_43d
    const/16 v7, 0x2bc

    goto/16 :goto_39f

    :cond_441
    const-wide/high16 v10, 0x3fd0000000000000L    # 0.25

    goto/16 :goto_3b5

    :cond_445
    move/from16 v4, v18

    move-wide/from16 v14, v20

    move-wide/from16 v10, v22

    move/from16 v13, v17

    move-object/from16 v16, v19

    .line 699
    goto/16 :goto_95

    .line 703
    :cond_451
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v4, v18

    .line 704
    :goto_458
    if-eqz v4, :cond_47a

    .line 705
    const/4 v6, 0x0

    const/4 v9, 0x2

    new-array v9, v9, [F

    const/4 v12, 0x0

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget v14, v4, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v13, v13, v14

    aput v13, v9, v12

    const/4 v12, 0x1

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget v14, v4, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v13, v13, v14

    aput v13, v9, v12

    invoke-interface {v5, v6, v9}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 704
    iget-object v4, v4, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    goto :goto_458

    .line 707
    :cond_47a
    const/4 v4, 0x0

    move-object/from16 v0, v18

    invoke-static {v0, v8}, Lcom/gen5w/launcher/render/KmWay;->begin(Lcom/gen5w/launcher/render/KmWay$Step;Ljava/util/HashMap;)[F

    move-result-object v6

    invoke-interface {v5, v4, v6}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 708
    new-instance v17, Lcom/gen5w/launcher/render/KmWay$Line;

    invoke-direct/range {v17 .. v17}, Lcom/gen5w/launcher/render/KmWay$Line;-><init>()V

    .line 709
    move-object/from16 v0, v17

    iput-wide v10, v0, Lcom/gen5w/launcher/render/KmWay$Line;->cost:D

    .line 710
    if-ltz v7, :cond_4f4

    .line 711
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    move-object/from16 v0, v17

    iput v4, v0, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    .line 712
    move-object/from16 v0, v18

    iget v6, v0, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    move-object/from16 v0, v18

    iget v4, v0, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    move-object/from16 v0, p0

    invoke-direct {v0, v4, v7}, Lcom/gen5w/launcher/render/KmWay;->road(II)I

    move-result v8

    move-object/from16 v0, p0

    iget v9, v0, Lcom/gen5w/launcher/render/KmWay;->leg:F

    move-object/from16 v4, p0

    move/from16 v10, p1

    move/from16 v11, p2

    invoke-direct/range {v4 .. v11}, Lcom/gen5w/launcher/render/KmWay;->onward(Ljava/util/List;IIIFFF)I

    move-result v4

    move-object/from16 v0, v17

    iput v4, v0, Lcom/gen5w/launcher/render/KmWay$Line;->sure:I

    .line 733
    :cond_4b9
    :goto_4b9
    move-object/from16 v0, p0

    iget v4, v0, Lcom/gen5w/launcher/render/KmWay;->rest:F

    invoke-static {v5, v4}, Lcom/gen5w/launcher/render/KmWay;->cut(Ljava/util/List;F)Z

    move-result v4

    if-eqz v4, :cond_4eb

    .line 734
    const/4 v4, 0x1

    move-object/from16 v0, v17

    iput-boolean v4, v0, Lcom/gen5w/launcher/render/KmWay$Line;->stop:Z

    .line 735
    move-object/from16 v0, v17

    iget v4, v0, Lcom/gen5w/launcher/render/KmWay$Line;->sure:I

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    move-object/from16 v0, v17

    iput v4, v0, Lcom/gen5w/launcher/render/KmWay$Line;->sure:I

    .line 736
    move-object/from16 v0, v17

    iget v4, v0, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    if-lt v4, v6, :cond_4eb

    .line 737
    const/4 v4, -0x1

    move-object/from16 v0, v17

    iput v4, v0, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    .line 740
    :cond_4eb
    move-object/from16 v0, v17

    invoke-virtual {v0, v5}, Lcom/gen5w/launcher/render/KmWay$Line;->pack(Ljava/util/List;)V

    move-object/from16 v4, v17

    .line 741
    goto/16 :goto_cc

    .line 714
    :cond_4f4
    if-eqz v28, :cond_560

    if-eqz v26, :cond_560

    move/from16 v0, p4

    int-to-float v4, v0

    move v6, v4

    .line 715
    :goto_4fc
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move/from16 v2, p6

    invoke-direct {v0, v1, v2}, Lcom/gen5w/launcher/render/KmWay;->unsure(Lcom/gen5w/launcher/render/KmWay$Step;F)F

    move-result v7

    .line 716
    move-object/from16 v0, p0

    iget v4, v0, Lcom/gen5w/launcher/render/KmWay;->edge:F

    const/4 v9, 0x0

    cmpg-float v4, v4, v9

    if-gtz v4, :cond_571

    .line 717
    if-eqz v28, :cond_566

    if-eqz v26, :cond_566

    move/from16 v0, p4

    int-to-float v4, v0

    :goto_516
    invoke-static {v5, v4}, Lcom/gen5w/launcher/render/KmWay;->cut(Ljava/util/List;F)Z

    move-result v4

    .line 718
    if-eqz v4, :cond_56f

    if-eqz v28, :cond_520

    if-nez v26, :cond_56f

    :cond_520
    move-object/from16 v0, p0

    iget v4, v0, Lcom/gen5w/launcher/render/KmWay;->stopAt:F

    cmpg-float v4, v4, v7

    if-gtz v4, :cond_56f

    const/4 v4, 0x1

    :goto_529
    move-object/from16 v0, v17

    iput-boolean v4, v0, Lcom/gen5w/launcher/render/KmWay$Line;->stop:Z

    .line 719
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    move-object/from16 v0, v17

    iput v4, v0, Lcom/gen5w/launcher/render/KmWay$Line;->sure:I

    .line 728
    :goto_537
    if-eqz v28, :cond_4b9

    if-eqz v26, :cond_4b9

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_4b9

    .line 729
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    move-object/from16 v0, v17

    iput v4, v0, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    move-object/from16 v9, p0

    move-object/from16 v10, v17

    move-object v11, v5

    move/from16 v12, p5

    move/from16 v13, p1

    move/from16 v14, p2

    move-object/from16 v15, v18

    move-object/from16 v16, v8

    .line 730
    invoke-direct/range {v9 .. v16}, Lcom/gen5w/launcher/render/KmWay;->back(Lcom/gen5w/launcher/render/KmWay$Line;Ljava/util/List;IFFLcom/gen5w/launcher/render/KmWay$Step;Ljava/util/HashMap;)V

    goto/16 :goto_4b9

    .line 714
    :cond_560
    move-object/from16 v0, p0

    iget v4, v0, Lcom/gen5w/launcher/render/KmWay;->stopAt:F

    move v6, v4

    goto :goto_4fc

    .line 717
    :cond_566
    move-object/from16 v0, p0

    iget v4, v0, Lcom/gen5w/launcher/render/KmWay;->stopAt:F

    invoke-static {v7, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    goto :goto_516

    .line 718
    :cond_56f
    const/4 v4, 0x0

    goto :goto_529

    .line 721
    :cond_571
    move-object/from16 v0, v18

    iget v4, v0, Lcom/gen5w/launcher/render/KmWay$Step;->length:F

    invoke-static {v7, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v5, v4}, Lcom/gen5w/launcher/render/KmWay;->at(Ljava/util/List;F)I

    move-result v4

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    invoke-static {v4, v7}, Ljava/lang/Math;->min(II)I

    move-result v4

    move-object/from16 v0, v17

    iput v4, v0, Lcom/gen5w/launcher/render/KmWay$Line;->sure:I

    .line 722
    move-object/from16 v0, v18

    iget v4, v0, Lcom/gen5w/launcher/render/KmWay$Step;->length:F

    cmpg-float v4, v4, v6

    if-gez v4, :cond_5bf

    .line 723
    move-object/from16 v0, v18

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    if-nez v4, :cond_5e2

    move-object/from16 v0, v18

    iget v4, v0, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    const/4 v7, 0x3

    aget v4, v4, v7

    float-to-int v11, v4

    :goto_5ab
    move-object/from16 v0, v18

    iget v12, v0, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    move-object/from16 v0, v18

    iget v13, v0, Lcom/gen5w/launcher/render/KmWay$Step;->road:I

    const/high16 v14, -0x40800000    # -1.0f

    move-object/from16 v9, p0

    move-object v10, v5

    move/from16 v15, p1

    move/from16 v16, p2

    invoke-direct/range {v9 .. v16}, Lcom/gen5w/launcher/render/KmWay;->onward(Ljava/util/List;IIIFFF)I

    .line 725
    :cond_5bf
    invoke-static {v5, v6}, Lcom/gen5w/launcher/render/KmWay;->cut(Ljava/util/List;F)Z

    move-result v4

    if-eqz v4, :cond_5e9

    if-eqz v28, :cond_5c9

    if-nez v26, :cond_5e9

    :cond_5c9
    const/4 v4, 0x1

    :goto_5ca
    move-object/from16 v0, v17

    iput-boolean v4, v0, Lcom/gen5w/launcher/render/KmWay$Line;->stop:Z

    .line 726
    move-object/from16 v0, v17

    iget v4, v0, Lcom/gen5w/launcher/render/KmWay$Line;->sure:I

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    move-object/from16 v0, v17

    iput v4, v0, Lcom/gen5w/launcher/render/KmWay$Line;->sure:I

    goto/16 :goto_537

    .line 723
    :cond_5e2
    move-object/from16 v0, v18

    iget-object v4, v0, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget v11, v4, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    goto :goto_5ab

    .line 725
    :cond_5e9
    const/4 v4, 0x0

    goto :goto_5ca

    :cond_5eb
    move-wide v14, v10

    goto/16 :goto_3f0

    :cond_5ee
    move/from16 v6, v19

    move/from16 v7, v20

    move/from16 v17, v21

    goto/16 :goto_19a

    :cond_5f6
    move v7, v13

    move-object/from16 v18, v16

    goto/16 :goto_bd

    :cond_5fb
    move v4, v13

    goto/16 :goto_237

    :cond_5fe
    move-wide/from16 v20, v6

    move-wide/from16 v22, v10

    move/from16 v17, v13

    move-object/from16 v19, v16

    goto/16 :goto_2f8
.end method

.method follow(FFF[F[IFFI)Lcom/gen5w/launcher/render/KmWay$Line;
    .registers 45

    .prologue
    .line 454
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 455
    new-instance v7, Ljava/util/PriorityQueue;

    const/16 v2, 0x40

    new-instance v3, Lcom/gen5w/launcher/render/KmWay$1;

    move-object/from16 v0, p0

    invoke-direct {v3, v0}, Lcom/gen5w/launcher/render/KmWay$1;-><init>(Lcom/gen5w/launcher/render/KmWay;)V

    invoke-direct {v7, v2, v3}, Ljava/util/PriorityQueue;-><init>(ILjava/util/Comparator;)V

    move-object/from16 v2, p0

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    .line 461
    invoke-direct/range {v2 .. v7}, Lcom/gen5w/launcher/render/KmWay;->starts(FFFLjava/util/HashMap;Ljava/util/Collection;)V

    .line 462
    const/4 v2, 0x0

    move v3, v2

    .line 463
    :goto_20
    move-object/from16 v0, p4

    array-length v2, v0

    if-ge v3, v2, :cond_33

    aget v2, p4, v3

    add-float v2, v2, p7

    const/high16 v4, 0x40400000    # 3.0f

    cmpg-float v2, v2, v4

    if-gez v2, :cond_33

    .line 464
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_20

    .line 466
    :cond_33
    invoke-virtual {v7}, Ljava/util/PriorityQueue;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_37
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/render/KmWay$Step;

    .line 467
    iput v3, v2, Lcom/gen5w/launcher/render/KmWay$Step;->next:I

    .line 468
    move/from16 v0, p7

    iput v0, v2, Lcom/gen5w/launcher/render/KmWay$Step;->shift:F

    goto :goto_37

    .line 470
    :cond_4a
    new-instance v28, Ljava/util/HashMap;

    invoke-direct/range {v28 .. v28}, Ljava/util/HashMap;-><init>()V

    .line 471
    const/16 v2, 0x68

    new-array v0, v2, [D

    move-object/from16 v29, v0

    .line 472
    const-wide v4, 0x41cdcd6500000000L    # 1.0E9

    move-object/from16 v0, v29

    invoke-static {v0, v4, v5}, Ljava/util/Arrays;->fill([DD)V

    .line 473
    new-instance v30, Ljava/util/ArrayList;

    invoke-direct/range {v30 .. v30}, Ljava/util/ArrayList;-><init>()V

    .line 474
    const/4 v2, 0x0

    .line 475
    :goto_65
    invoke-virtual {v7}, Ljava/util/PriorityQueue;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_386

    add-int/lit8 v4, v2, 0x1

    const/16 v5, 0x2ee0

    if-ge v2, v5, :cond_386

    .line 476
    invoke-virtual {v7}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/gen5w/launcher/render/KmWay$Step;

    .line 477
    move-object/from16 v0, v29

    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    iget v5, v11, Lcom/gen5w/launcher/render/KmWay$Step;->length:F

    const/high16 v8, 0x42480000    # 50.0f

    div-float/2addr v5, v8

    float-to-int v5, v5

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 478
    aget-wide v12, v29, v2

    if-lez v2, :cond_ae

    add-int/lit8 v5, v2, -0x1

    aget-wide v14, v29, v5

    const/4 v5, 0x1

    if-le v2, v5, :cond_a8

    add-int/lit8 v5, v2, -0x2

    aget-wide v8, v29, v5

    :goto_95
    invoke-static {v14, v15, v8, v9}, Ljava/lang/Math;->min(DD)D

    move-result-wide v8

    :goto_99
    invoke-static {v12, v13, v8, v9}, Ljava/lang/Math;->min(DD)D

    move-result-wide v8

    .line 479
    iget-wide v12, v11, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    const-wide/high16 v14, 0x401c000000000000L    # 7.0

    add-double/2addr v8, v14

    cmpl-double v5, v12, v8

    if-lez v5, :cond_b4

    move v2, v4

    .line 480
    goto :goto_65

    .line 478
    :cond_a8
    const-wide v8, 0x41cdcd6500000000L    # 1.0E9

    goto :goto_95

    :cond_ae
    const-wide v8, 0x41cdcd6500000000L    # 1.0E9

    goto :goto_99

    .line 482
    :cond_b4
    aget-wide v8, v29, v2

    iget-wide v12, v11, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    invoke-static {v8, v9, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v8

    aput-wide v8, v29, v2

    .line 483
    iget-object v2, v11, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    if-nez v2, :cond_f4

    const/4 v2, -0x1

    move v5, v2

    .line 484
    :goto_c4
    iget v2, v11, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    invoke-static {v2, v5}, Lcom/gen5w/launcher/render/KmWay;->key(II)J

    move-result-wide v8

    const-wide/16 v12, 0x1f

    mul-long/2addr v8, v12

    iget v2, v11, Lcom/gen5w/launcher/render/KmWay$Step;->next:I

    int-to-long v12, v2

    add-long/2addr v8, v12

    .line 485
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    move-object/from16 v0, v28

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [D

    .line 486
    if-eqz v2, :cond_fa

    const/4 v10, 0x0

    aget-wide v12, v2, v10

    iget-wide v14, v11, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    cmpg-double v10, v12, v14

    if-lez v10, :cond_532

    const/4 v10, 0x1

    aget-wide v12, v2, v10

    const-wide/high16 v14, 0x4008000000000000L    # 3.0

    cmpl-double v10, v12, v14

    if-lez v10, :cond_fa

    move v2, v4

    .line 487
    goto/16 :goto_65

    .line 483
    :cond_f4
    iget-object v2, v11, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    iget v2, v2, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    move v5, v2

    goto :goto_c4

    .line 489
    :cond_fa
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    const/4 v8, 0x2

    new-array v12, v8, [D

    const/4 v8, 0x0

    iget-wide v14, v11, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    aput-wide v14, v12, v8

    const/4 v13, 0x1

    if-nez v2, :cond_147

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    :goto_10b
    aput-wide v8, v12, v13

    move-object/from16 v0, v28

    invoke-virtual {v0, v10, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 490
    iget v2, v11, Lcom/gen5w/launcher/render/KmWay$Step;->length:F

    iget v8, v11, Lcom/gen5w/launcher/render/KmWay$Step;->shift:F

    add-float v8, v8, p6

    cmpl-float v2, v2, v8

    if-gez v2, :cond_13f

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget v8, v11, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v2, v2, v8

    sub-float v2, v2, p1

    float-to-double v8, v2

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget v10, v11, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v2, v2, v10

    sub-float v2, v2, p2

    float-to-double v12, v2

    invoke-static {v8, v9, v12, v13}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    move-object/from16 v0, p0

    iget v2, v0, Lcom/gen5w/launcher/render/KmWay;->edge:F

    float-to-double v12, v2

    cmpl-double v2, v8, v12

    if-lez v2, :cond_14e

    .line 491
    :cond_13f
    move-object/from16 v0, v30

    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v2, v4

    .line 492
    goto/16 :goto_65

    .line 489
    :cond_147
    const/4 v8, 0x1

    aget-wide v8, v2, v8

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    add-double/2addr v8, v14

    goto :goto_10b

    .line 494
    :cond_14e
    invoke-static {v11, v6}, Lcom/gen5w/launcher/render/KmWay;->begin(Lcom/gen5w/launcher/render/KmWay$Step;Ljava/util/HashMap;)[F

    move-result-object v2

    .line 495
    const/4 v8, 0x0

    aget v8, v2, v8

    const/4 v9, 0x1

    aget v2, v2, v9

    move-object/from16 v0, p0

    move/from16 v1, p3

    invoke-direct {v0, v11, v8, v2, v1}, Lcom/gen5w/launcher/render/KmWay;->arrives(Lcom/gen5w/launcher/render/KmWay$Step;FFF)F

    move-result v31

    .line 496
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->out:[[I

    iget v8, v11, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget-object v32, v2, v8

    .line 497
    move-object/from16 v0, v32

    array-length v2, v0

    const/4 v8, 0x2

    if-le v2, v8, :cond_244

    const/4 v2, 0x1

    move v8, v2

    .line 498
    :goto_170
    const/4 v2, 0x0

    move/from16 v21, v2

    :goto_173
    move-object/from16 v0, v32

    array-length v2, v0

    move/from16 v0, v21

    if-ge v0, v2, :cond_383

    .line 499
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->by:[[I

    iget v9, v11, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget-object v2, v2, v9

    aget v13, v2, v21

    .line 500
    aget v2, v32, v21

    if-ne v2, v5, :cond_248

    const/4 v2, 0x1

    move/from16 v23, v2

    .line 501
    :goto_18b
    if-eqz v23, :cond_24d

    const/high16 v2, 0x43340000    # 180.0f

    move/from16 v22, v2

    .line 502
    :goto_191
    invoke-static/range {v22 .. v22}, Ljava/lang/Math;->abs(F)F

    move-result v33

    .line 503
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->names:Ljava/util/List;

    invoke-interface {v2, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_261

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->names:Ljava/util/List;

    invoke-interface {v2, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/gen5w/launcher/render/KmWay;->names:Ljava/util/List;

    iget v10, v11, Lcom/gen5w/launcher/render/KmWay$Step;->road:I

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_261

    const/4 v2, 0x1

    move v9, v2

    .line 504
    :goto_1c1
    if-nez v9, :cond_1c7

    iget v2, v11, Lcom/gen5w/launcher/render/KmWay$Step;->road:I

    if-ne v13, v2, :cond_265

    :cond_1c7
    const-wide/16 v14, 0x0

    move-wide/from16 v26, v14

    .line 505
    :goto_1cb
    if-nez v23, :cond_20b

    if-eqz v8, :cond_2b6

    if-eqz v9, :cond_2b2

    const/16 v2, 0x50

    :goto_1d3
    int-to-float v2, v2

    cmpg-float v2, v33, v2

    if-gtz v2, :cond_20b

    .line 507
    aget v12, v32, v21

    iget-wide v14, v11, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    add-double v16, v14, v26

    if-eqz v8, :cond_2be

    const-wide v14, 0x3fd3333333333333L    # 0.3

    mul-float v10, v33, v33

    if-eqz v9, :cond_2ba

    const/16 v2, 0x9c4

    :goto_1eb
    int-to-float v2, v2

    div-float v2, v10, v2

    float-to-double v0, v2

    move-wide/from16 v18, v0

    add-double v14, v14, v18

    :goto_1f3
    add-double v14, v14, v16

    iget v0, v11, Lcom/gen5w/launcher/render/KmWay$Step;->next:I

    move/from16 v16, v0

    iget v0, v11, Lcom/gen5w/launcher/render/KmWay$Step;->shift:F

    move/from16 v17, v0

    iget-object v0, v11, Lcom/gen5w/launcher/render/KmWay$Step;->bend:Lcom/gen5w/launcher/render/KmWay$Step;

    move-object/from16 v18, v0

    move-object/from16 v9, p0

    move-object v10, v7

    move-object/from16 v19, p4

    move-object/from16 v20, p5

    invoke-direct/range {v9 .. v20}, Lcom/gen5w/launcher/render/KmWay;->push(Ljava/util/PriorityQueue;Lcom/gen5w/launcher/render/KmWay$Step;IIDIFLcom/gen5w/launcher/render/KmWay$Step;[F[I)V

    .line 509
    :cond_20b
    const-wide/16 v14, 0x0

    .line 510
    iget v2, v11, Lcom/gen5w/launcher/render/KmWay$Step;->next:I

    move-wide/from16 v24, v14

    :goto_211
    move-object/from16 v0, p4

    array-length v9, v0

    if-ge v2, v9, :cond_23e

    iget v9, v11, Lcom/gen5w/launcher/render/KmWay$Step;->next:I

    add-int/lit8 v9, v9, 0x5

    if-ge v2, v9, :cond_23e

    .line 511
    iget v9, v11, Lcom/gen5w/launcher/render/KmWay$Step;->length:F

    aget v10, p4, v2

    sub-float/2addr v9, v10

    iget v10, v11, Lcom/gen5w/launcher/render/KmWay$Step;->shift:F

    sub-float v17, v9, v10

    .line 512
    if-ne v2, v3, :cond_2c2

    aget v9, p4, v2

    move v10, v9

    :goto_22a
    if-ne v2, v3, :cond_2cc

    const/4 v9, 0x0

    cmpl-float v9, p7, v9

    if-nez v9, :cond_2cc

    const/4 v9, 0x1

    :goto_232
    invoke-static {v10, v9}, Lcom/gen5w/launcher/render/KmWay;->slack(FZ)F

    move-result v9

    .line 513
    const v10, -0x3fd9999a    # -2.6f

    mul-float/2addr v10, v9

    cmpg-float v10, v17, v10

    if-gez v10, :cond_2cf

    .line 498
    :cond_23e
    add-int/lit8 v2, v21, 0x1

    move/from16 v21, v2

    goto/16 :goto_173

    .line 497
    :cond_244
    const/4 v2, 0x0

    move v8, v2

    goto/16 :goto_170

    .line 500
    :cond_248
    const/4 v2, 0x0

    move/from16 v23, v2

    goto/16 :goto_18b

    .line 501
    :cond_24d
    iget v2, v11, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v9, v32, v21

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v9}, Lcom/gen5w/launcher/render/KmWay;->leaves(II)F

    move-result v2

    move/from16 v0, v31

    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/KmWay;->between(FF)F

    move-result v2

    move/from16 v22, v2

    goto/16 :goto_191

    .line 503
    :cond_261
    const/4 v2, 0x0

    move v9, v2

    goto/16 :goto_1c1

    .line 504
    :cond_265
    const-wide v14, 0x3fbeb851eb851eb8L    # 0.12

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->kinds:Ljava/util/List;

    invoke-interface {v2, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v10

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->kinds:Ljava/util/List;

    iget v12, v11, Lcom/gen5w/launcher/render/KmWay$Step;->road:I

    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    sub-int v2, v10, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-double v0, v2

    move-wide/from16 v16, v0

    mul-double v16, v16, v14

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/KmWay;->kinds:Ljava/util/List;

    invoke-interface {v2, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v10, 0x6

    if-lt v2, v10, :cond_2af

    const-wide v14, 0x3fd999999999999aL    # 0.4

    :goto_2a9
    add-double v14, v14, v16

    move-wide/from16 v26, v14

    goto/16 :goto_1cb

    :cond_2af
    const-wide/16 v14, 0x0

    goto :goto_2a9

    .line 505
    :cond_2b2
    const/16 v2, 0x37

    goto/16 :goto_1d3

    :cond_2b6
    const/16 v2, 0x96

    goto/16 :goto_1d3

    .line 507
    :cond_2ba
    const/16 v2, 0x2bc

    goto/16 :goto_1eb

    :cond_2be
    const-wide/16 v14, 0x0

    goto/16 :goto_1f3

    .line 512
    :cond_2c2
    aget v9, p4, v2

    add-int/lit8 v10, v2, -0x1

    aget v10, p4, v10

    sub-float/2addr v9, v10

    move v10, v9

    goto/16 :goto_22a

    :cond_2cc
    const/4 v9, 0x0

    goto/16 :goto_232

    .line 516
    :cond_2cf
    aget v10, p5, v2

    int-to-float v10, v10

    move/from16 v0, v22

    invoke-static {v10, v0}, Lcom/gen5w/launcher/render/KmWay;->between(FF)F

    move-result v10

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    .line 517
    const v12, 0x40266666    # 2.6f

    mul-float/2addr v12, v9

    cmpg-float v12, v17, v12

    if-gtz v12, :cond_370

    const/high16 v12, 0x42400000    # 48.0f

    cmpg-float v12, v10, v12

    if-gtz v12, :cond_370

    if-nez v8, :cond_2f2

    const/high16 v12, 0x41a00000    # 20.0f

    cmpl-float v12, v33, v12

    if-ltz v12, :cond_370

    :cond_2f2
    if-eqz v23, :cond_2fe

    aget v12, p5, v2

    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v12

    const/16 v14, 0x96

    if-le v12, v14, :cond_370

    .line 518
    :cond_2fe
    const-wide/high16 v14, 0x3fe0000000000000L    # 0.5

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v18, v0

    mul-double v14, v14, v18

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v18, v0

    mul-double v14, v14, v18

    mul-float/2addr v9, v9

    float-to-double v0, v9

    move-wide/from16 v18, v0

    div-double v14, v14, v18

    const-wide/high16 v18, 0x3fe0000000000000L    # 0.5

    float-to-double v0, v10

    move-wide/from16 v34, v0

    mul-double v18, v18, v34

    float-to-double v0, v10

    move-wide/from16 v34, v0

    mul-double v18, v18, v34

    const-wide/high16 v34, 0x4079000000000000L    # 400.0

    div-double v18, v18, v34

    add-double v14, v14, v18

    add-double v14, v14, v24

    .line 519
    aget v12, v32, v21

    iget-wide v0, v11, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    move-wide/from16 v18, v0

    const-wide/high16 v34, 0x3fe0000000000000L    # 0.5

    mul-double v34, v34, v26

    add-double v18, v18, v34

    add-double v14, v14, v18

    add-int/lit8 v16, v2, 0x1

    iget v9, v11, Lcom/gen5w/launcher/render/KmWay$Step;->shift:F

    const v10, 0x3f333333    # 0.7f

    mul-float v10, v10, v17

    add-float v17, v9, v10

    iget-object v9, v11, Lcom/gen5w/launcher/render/KmWay$Step;->bend:Lcom/gen5w/launcher/render/KmWay$Step;

    if-nez v9, :cond_37e

    if-ltz p8, :cond_37e

    aget v9, p4, v2

    aget v10, p4, p8

    sub-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const/high16 v10, 0x41f00000    # 30.0f

    cmpg-float v9, v9, v10

    if-gez v9, :cond_37e

    move/from16 v0, p8

    if-eq v2, v0, :cond_364

    aget v9, p5, v2

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    const/16 v10, 0x19

    if-lt v9, v10, :cond_37e

    :cond_364
    move-object/from16 v18, v11

    :goto_366
    move-object/from16 v9, p0

    move-object v10, v7

    move-object/from16 v19, p4

    move-object/from16 v20, p5

    invoke-direct/range {v9 .. v20}, Lcom/gen5w/launcher/render/KmWay;->push(Ljava/util/PriorityQueue;Lcom/gen5w/launcher/render/KmWay$Step;IIDIFLcom/gen5w/launcher/render/KmWay$Step;[F[I)V

    .line 521
    :cond_370
    aget v9, p5, v2

    invoke-static {v9}, Lcom/gen5w/launcher/render/KmWay;->missed(I)D

    move-result-wide v14

    add-double v14, v14, v24

    .line 510
    add-int/lit8 v2, v2, 0x1

    move-wide/from16 v24, v14

    goto/16 :goto_211

    .line 519
    :cond_37e
    iget-object v0, v11, Lcom/gen5w/launcher/render/KmWay$Step;->bend:Lcom/gen5w/launcher/render/KmWay$Step;

    move-object/from16 v18, v0

    goto :goto_366

    :cond_383
    move v2, v4

    .line 524
    goto/16 :goto_65

    .line 525
    :cond_386
    const/4 v4, 0x0

    .line 526
    invoke-interface/range {v30 .. v30}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_38b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3a3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/render/KmWay$Step;

    .line 527
    if-eqz v4, :cond_3a1

    iget-wide v8, v2, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    iget-wide v10, v4, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    cmpg-double v7, v8, v10

    if-gez v7, :cond_52f

    :cond_3a1
    :goto_3a1
    move-object v4, v2

    .line 530
    goto :goto_38b

    .line 531
    :cond_3a3
    if-eqz v4, :cond_3bb

    iget-wide v8, v4, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    const-wide/high16 v10, 0x4014000000000000L    # 5.0

    const-wide/high16 v12, 0x3fe8000000000000L    # 0.75

    const/4 v2, 0x0

    iget v5, v4, Lcom/gen5w/launcher/render/KmWay$Step;->next:I

    sub-int v3, v5, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-double v2, v2

    mul-double/2addr v2, v12

    add-double/2addr v2, v10

    cmpl-double v2, v8, v2

    if-lez v2, :cond_3bd

    .line 532
    :cond_3bb
    const/4 v2, 0x0

    .line 585
    :goto_3bc
    return-object v2

    .line 535
    :cond_3bd
    const/4 v3, 0x0

    .line 536
    invoke-interface/range {v30 .. v30}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3c2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_43a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/render/KmWay$Step;

    .line 537
    if-eq v2, v4, :cond_52c

    iget-wide v8, v2, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    iget-wide v10, v4, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    const-wide v12, 0x3fe999999999999aL    # 0.8

    add-double/2addr v10, v12

    cmpg-double v5, v8, v10

    if-gez v5, :cond_52c

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget v8, v2, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v5, v5, v8

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget v9, v4, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v8, v8, v9

    sub-float/2addr v5, v8

    float-to-double v8, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget v10, v2, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v5, v5, v10

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget v11, v4, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v10, v10, v11

    sub-float/2addr v5, v10

    float-to-double v10, v5

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    const-wide v10, 0x4046800000000000L    # 45.0

    cmpl-double v5, v8, v10

    if-lez v5, :cond_52c

    .line 538
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    move-object v5, v4

    .line 539
    :goto_415
    if-eqz v5, :cond_41d

    .line 540
    invoke-virtual {v8, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 539
    iget-object v5, v5, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    goto :goto_415

    .line 543
    :cond_41d
    :goto_41d
    if-eqz v2, :cond_428

    invoke-virtual {v8, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_428

    .line 544
    iget-object v2, v2, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    goto :goto_41d

    .line 546
    :cond_428
    if-nez v2, :cond_42c

    .line 547
    const/4 v2, 0x0

    goto :goto_3bc

    .line 549
    :cond_42c
    if-eqz v3, :cond_436

    iget v5, v2, Lcom/gen5w/launcher/render/KmWay$Step;->length:F

    iget v8, v3, Lcom/gen5w/launcher/render/KmWay$Step;->length:F

    cmpg-float v5, v5, v8

    if-gez v5, :cond_438

    :cond_436
    :goto_436
    move-object v3, v2

    .line 551
    goto :goto_3c2

    :cond_438
    move-object v2, v3

    .line 549
    goto :goto_436

    .line 552
    :cond_43a
    if-nez v3, :cond_47f

    move-object v2, v4

    .line 553
    :goto_43d
    new-instance v7, Lcom/gen5w/launcher/render/KmWay$Line;

    invoke-direct {v7}, Lcom/gen5w/launcher/render/KmWay$Line;-><init>()V

    .line 554
    iget-wide v8, v4, Lcom/gen5w/launcher/render/KmWay$Step;->cost:D

    iput-wide v8, v7, Lcom/gen5w/launcher/render/KmWay$Line;->cost:D

    .line 555
    if-eqz v3, :cond_481

    const/4 v5, 0x1

    :goto_449
    iput-boolean v5, v7, Lcom/gen5w/launcher/render/KmWay$Line;->stop:Z

    .line 556
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    move-object v5, v2

    .line 557
    :goto_451
    if-eqz v5, :cond_483

    .line 558
    iget-object v9, v4, Lcom/gen5w/launcher/render/KmWay$Step;->bend:Lcom/gen5w/launcher/render/KmWay$Step;

    if-ne v5, v9, :cond_45f

    .line 559
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    rsub-int/lit8 v9, v9, -0x2

    iput v9, v7, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    .line 561
    :cond_45f
    const/4 v9, 0x0

    const/4 v10, 0x2

    new-array v10, v10, [F

    const/4 v11, 0x0

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget v13, v5, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v12, v12, v13

    aput v12, v10, v11

    const/4 v11, 0x1

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget v13, v5, Lcom/gen5w/launcher/render/KmWay$Step;->node:I

    aget v12, v12, v13

    aput v12, v10, v11

    invoke-interface {v8, v9, v10}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 557
    iget-object v5, v5, Lcom/gen5w/launcher/render/KmWay$Step;->before:Lcom/gen5w/launcher/render/KmWay$Step;

    goto :goto_451

    :cond_47f
    move-object v2, v3

    .line 552
    goto :goto_43d

    .line 555
    :cond_481
    const/4 v5, 0x0

    goto :goto_449

    .line 563
    :cond_483
    const/4 v5, 0x0

    invoke-static {v2, v6}, Lcom/gen5w/launcher/render/KmWay;->begin(Lcom/gen5w/launcher/render/KmWay$Step;Ljava/util/HashMap;)[F

    move-result-object v2

    invoke-interface {v8, v5, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 564
    iget v2, v7, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    const/4 v5, -0x1

    if-ge v2, v5, :cond_511

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    iget v5, v7, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    add-int/2addr v2, v5

    add-int/lit8 v2, v2, 0x2

    :goto_49b
    iput v2, v7, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    .line 565
    iget v2, v7, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ne v2, v5, :cond_4aa

    .line 566
    const/4 v2, -0x1

    iput v2, v7, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    .line 568
    :cond_4aa
    if-nez v3, :cond_4b3

    .line 569
    iget v2, v4, Lcom/gen5w/launcher/render/KmWay$Step;->shift:F

    add-float v2, v2, p6

    invoke-static {v8, v2}, Lcom/gen5w/launcher/render/KmWay;->cut(Ljava/util/List;F)Z

    .line 571
    :cond_4b3
    move-object/from16 v0, p0

    iget v2, v0, Lcom/gen5w/launcher/render/KmWay;->rest:F

    invoke-static {v8, v2}, Lcom/gen5w/launcher/render/KmWay;->cut(Ljava/util/List;F)Z

    move-result v2

    if-eqz v2, :cond_4c0

    .line 572
    const/4 v2, 0x1

    iput-boolean v2, v7, Lcom/gen5w/launcher/render/KmWay$Line;->stop:Z

    .line 574
    :cond_4c0
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    iput v2, v7, Lcom/gen5w/launcher/render/KmWay$Line;->sure:I

    .line 575
    iget v2, v7, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    if-lez v2, :cond_526

    .line 577
    const/4 v4, 0x0

    .line 578
    const/4 v2, 0x1

    move v3, v2

    :goto_4cf
    iget v2, v7, Lcom/gen5w/launcher/render/KmWay$Line;->turn:I

    if-gt v3, v2, :cond_513

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :cond_513

    .line 579
    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    const/4 v5, 0x0

    aget v5, v2, v5

    add-int/lit8 v2, v3, -0x1

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    const/4 v6, 0x0

    aget v2, v2, v6

    sub-float v2, v5, v2

    float-to-double v10, v2

    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    const/4 v5, 0x1

    aget v5, v2, v5

    add-int/lit8 v2, v3, -0x1

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    const/4 v6, 0x1

    aget v2, v2, v6

    sub-float v2, v5, v2

    float-to-double v12, v2

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v10

    double-to-float v2, v10

    add-float/2addr v4, v2

    .line 578
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_4cf

    .line 564
    :cond_511
    const/4 v2, -0x1

    goto :goto_49b

    .line 581
    :cond_513
    move-object/from16 v0, p0

    iget v2, v0, Lcom/gen5w/launcher/render/KmWay;->leg:F

    add-float/2addr v2, v4

    invoke-static {v8, v2}, Lcom/gen5w/launcher/render/KmWay;->at(Ljava/util/List;F)I

    move-result v2

    iput v2, v7, Lcom/gen5w/launcher/render/KmWay$Line;->tip:I

    .line 582
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    iput v2, v7, Lcom/gen5w/launcher/render/KmWay$Line;->sure:I

    .line 584
    :cond_526
    invoke-virtual {v7, v8}, Lcom/gen5w/launcher/render/KmWay$Line;->pack(Ljava/util/List;)V

    move-object v2, v7

    .line 585
    goto/16 :goto_3bc

    :cond_52c
    move-object v2, v3

    goto/16 :goto_436

    :cond_52f
    move-object v2, v4

    goto/16 :goto_3a1

    :cond_532
    move v2, v4

    goto/16 :goto_65
.end method

.method join()V
    .registers 14

    .prologue
    .line 202
    iget v0, p0, Lcom/gen5w/launcher/render/KmWay;->nodes:I

    new-array v6, v0, [I

    .line 203
    const/4 v0, 0x0

    :goto_5
    iget v1, p0, Lcom/gen5w/launcher/render/KmWay;->segs:I

    if-ge v0, v1, :cond_20

    .line 204
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v1, v1, v0

    aget v2, v6, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v6, v1

    .line 205
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v1, v1, v0

    aget v2, v6, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v6, v1

    .line 203
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 207
    :cond_20
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->ends:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_26
    :goto_26
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_12a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 208
    aget v0, v6, v8

    const/4 v1, 0x1

    if-ne v0, v1, :cond_26

    .line 211
    const/4 v3, -0x1

    .line 212
    const/high16 v1, 0x40800000    # 4.0f

    .line 213
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->cells:Ljava/util/HashMap;

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v2, v2, v8

    const/high16 v4, 0x42800000    # 64.0f

    div-float/2addr v2, v4

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v2, v4

    iget-object v4, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v4, v4, v8

    const/high16 v5, 0x42800000    # 64.0f

    div-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    invoke-static {v2, v4}, Lcom/gen5w/launcher/render/KmWay;->key(II)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 214
    const/4 v2, 0x1

    move v5, v2

    :goto_6a
    if-eqz v0, :cond_cc

    const/4 v2, 0x0

    aget v2, v0, v2

    if-gt v5, v2, :cond_cc

    .line 215
    aget v4, v0, v5

    .line 216
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v2, v2, v4

    if-eq v2, v8, :cond_89

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v2, v2, v4

    if-eq v2, v8, :cond_89

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v2, v2, v4

    iget-object v9, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v9, v9, v4

    if-ne v2, v9, :cond_8d

    .line 214
    :cond_89
    :goto_89
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    goto :goto_6a

    .line 219
    :cond_8d
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget-object v9, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v9, v9, v4

    aget v2, v2, v9

    iget-object v9, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v9, v9, v8

    sub-float/2addr v2, v9

    iget-object v9, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget-object v10, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v10, v10, v4

    aget v9, v9, v10

    iget-object v10, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v10, v10, v8

    sub-float/2addr v9, v10

    iget-object v10, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    iget-object v11, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v11, v11, v4

    aget v10, v10, v11

    iget-object v11, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v11, v11, v8

    sub-float/2addr v10, v11

    iget-object v11, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    iget-object v12, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v12, v12, v4

    aget v11, v11, v12

    iget-object v12, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v12, v12, v8

    sub-float/2addr v11, v12

    invoke-static {v2, v9, v10, v11}, Lcom/gen5w/launcher/render/KmWay;->away(FFFF)F

    move-result v2

    .line 220
    cmpg-float v9, v2, v1

    if-gez v9, :cond_89

    move v1, v2

    move v3, v4

    .line 222
    goto :goto_89

    .line 225
    :cond_cc
    if-ltz v3, :cond_26

    .line 226
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v0, v0, v3

    .line 227
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v1, v1, v3

    .line 228
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v2, v2, v0

    iget-object v4, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v4, v4, v8

    sub-float/2addr v2, v4

    float-to-double v4, v2

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v2, v2, v0

    iget-object v9, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v9, v9, v8

    sub-float/2addr v2, v9

    float-to-double v10, v2

    invoke-static {v4, v5, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    const-wide/high16 v10, 0x4010000000000000L    # 4.0

    cmpg-double v2, v4, v10

    if-gez v2, :cond_100

    .line 229
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->road:[I

    aget v1, v1, v3

    invoke-direct {p0, v8, v0, v1}, Lcom/gen5w/launcher/render/KmWay;->seg(III)V

    .line 235
    :goto_fb
    const/4 v0, 0x3

    aput v0, v6, v8

    goto/16 :goto_26

    .line 230
    :cond_100
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v0, v0, v1

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->x:[F

    aget v2, v2, v8

    sub-float/2addr v0, v2

    float-to-double v4, v0

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v0, v0, v1

    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->y:[F

    aget v2, v2, v8

    sub-float/2addr v0, v2

    float-to-double v10, v0

    invoke-static {v4, v5, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    const-wide/high16 v10, 0x4010000000000000L    # 4.0

    cmpg-double v0, v4, v10

    if-gez v0, :cond_126

    .line 231
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->road:[I

    aget v0, v0, v3

    invoke-direct {p0, v8, v1, v0}, Lcom/gen5w/launcher/render/KmWay;->seg(III)V

    goto :goto_fb

    .line 233
    :cond_126
    invoke-direct {p0, v3, v8}, Lcom/gen5w/launcher/render/KmWay;->split(II)V

    goto :goto_fb

    .line 238
    :cond_12a
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->cells:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_139
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_183

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 239
    const/4 v1, 0x1

    move v2, v1

    :goto_147
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->cells:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    const/4 v3, 0x0

    aget v1, v1, v3

    if-gt v2, v1, :cond_139

    .line 240
    add-int/lit8 v1, v2, 0x1

    move v3, v1

    :goto_157
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->cells:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    const/4 v5, 0x0

    aget v1, v1, v5

    if-gt v3, v1, :cond_17f

    .line 241
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->cells:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    aget v5, v1, v2

    iget-object v1, p0, Lcom/gen5w/launcher/render/KmWay;->cells:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    aget v1, v1, v3

    invoke-direct {p0, v5, v1}, Lcom/gen5w/launcher/render/KmWay;->cross(II)V

    .line 240
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_157

    .line 239
    :cond_17f
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_147

    .line 245
    :cond_183
    iget v0, p0, Lcom/gen5w/launcher/render/KmWay;->nodes:I

    new-array v1, v0, [I

    .line 246
    const/4 v0, 0x0

    :goto_188
    iget v2, p0, Lcom/gen5w/launcher/render/KmWay;->segs:I

    if-ge v0, v2, :cond_1ad

    .line 247
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v2, v2, v0

    iget-object v3, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v3, v3, v0

    if-eq v2, v3, :cond_1aa

    .line 248
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v2, v2, v0

    aget v3, v1, v2

    add-int/lit8 v3, v3, 0x1

    aput v3, v1, v2

    .line 249
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v2, v2, v0

    aget v3, v1, v2

    add-int/lit8 v3, v3, 0x1

    aput v3, v1, v2

    .line 246
    :cond_1aa
    add-int/lit8 v0, v0, 0x1

    goto :goto_188

    .line 252
    :cond_1ad
    iget v0, p0, Lcom/gen5w/launcher/render/KmWay;->nodes:I

    new-array v0, v0, [[I

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->out:[[I

    .line 253
    iget v0, p0, Lcom/gen5w/launcher/render/KmWay;->nodes:I

    new-array v0, v0, [[I

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->by:[[I

    .line 254
    const/4 v0, 0x0

    :goto_1ba
    iget v2, p0, Lcom/gen5w/launcher/render/KmWay;->nodes:I

    if-ge v0, v2, :cond_1d1

    .line 255
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->out:[[I

    aget v3, v1, v0

    new-array v3, v3, [I

    aput-object v3, v2, v0

    .line 256
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->by:[[I

    aget v3, v1, v0

    new-array v3, v3, [I

    aput-object v3, v2, v0

    .line 254
    add-int/lit8 v0, v0, 0x1

    goto :goto_1ba

    .line 258
    :cond_1d1
    const/4 v0, 0x0

    :goto_1d2
    iget v2, p0, Lcom/gen5w/launcher/render/KmWay;->segs:I

    if-ge v0, v2, :cond_213

    .line 259
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->from:[I

    aget v2, v2, v0

    .line 260
    iget-object v3, p0, Lcom/gen5w/launcher/render/KmWay;->to:[I

    aget v3, v3, v0

    .line 261
    if-eq v2, v3, :cond_210

    .line 262
    iget-object v4, p0, Lcom/gen5w/launcher/render/KmWay;->out:[[I

    aget-object v4, v4, v2

    aget v5, v1, v2

    add-int/lit8 v5, v5, -0x1

    aput v5, v1, v2

    aput v3, v4, v5

    .line 263
    iget-object v4, p0, Lcom/gen5w/launcher/render/KmWay;->by:[[I

    aget-object v4, v4, v2

    aget v5, v1, v2

    iget-object v6, p0, Lcom/gen5w/launcher/render/KmWay;->road:[I

    aget v6, v6, v0

    aput v6, v4, v5

    .line 264
    iget-object v4, p0, Lcom/gen5w/launcher/render/KmWay;->out:[[I

    aget-object v4, v4, v3

    aget v5, v1, v3

    add-int/lit8 v5, v5, -0x1

    aput v5, v1, v3

    aput v2, v4, v5

    .line 265
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmWay;->by:[[I

    aget-object v2, v2, v3

    aget v3, v1, v3

    iget-object v4, p0, Lcom/gen5w/launcher/render/KmWay;->road:[I

    aget v4, v4, v0

    aput v4, v2, v3

    .line 258
    :cond_210
    add-int/lit8 v0, v0, 0x1

    goto :goto_1d2

    .line 268
    :cond_213
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->near:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 269
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmWay;->pairs:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 270
    return-void
.end method

.method size()I
    .registers 2

    .prologue
    .line 299
    iget v0, p0, Lcom/gen5w/launcher/render/KmWay;->segs:I

    return v0
.end method

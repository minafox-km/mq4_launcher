.class final Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;
.super Landroid/view/ViewGroup;
.source "LayoutEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/LayoutEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GridPanelView"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;
    }
.end annotation


# instance fields
.field private final cols:I

.field private final gap:I

.field private final rows:I


# direct methods
.method constructor <init>(Landroid/content/Context;III)V
    .registers 5

    .line 2164
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 2165
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->cols:I

    .line 2166
    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->rows:I

    const/4 p1, 0x0

    .line 2167
    invoke-static {p1, p4}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->gap:I

    return-void
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .registers 25

    move-object/from16 v0, p0

    sub-int v1, p4, p2

    .line 2195
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    sub-int v3, p5, p3

    .line 2196
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->getPaddingTop()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->getPaddingBottom()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 2197
    iget v4, v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->gap:I

    iget v5, v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->cols:I

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    mul-int v4, v4, v5

    sub-int/2addr v1, v4

    int-to-float v1, v1

    iget v4, v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->cols:I

    int-to-float v4, v4

    div-float/2addr v1, v4

    .line 2198
    iget v4, v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->gap:I

    iget v5, v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->rows:I

    sub-int/2addr v5, v6

    mul-int v4, v4, v5

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget v4, v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->rows:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    .line 2200
    iget v4, v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->rows:I

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->getChildCount()I

    move-result v5

    mul-int/lit8 v5, v5, 0x2

    add-int/lit8 v5, v5, 0x4

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 2201
    iget v5, v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->cols:I

    filled-new-array {v4, v5}, [I

    move-result-object v5

    const-class v7, Z

    invoke-static {v7, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[Z

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 2204
    :goto_5d
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->getChildCount()I

    move-result v10

    if-ge v7, v10, :cond_172

    .line 2205
    invoke-virtual {v0, v7}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    .line 2206
    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;

    .line 2207
    iget v12, v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->cols:I

    iget v13, v11, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->colSpan:I

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 2208
    iget v13, v11, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->rowSpan:I

    invoke-static {v6, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    :goto_7b
    if-ge v8, v4, :cond_9e

    add-int v14, v9, v12

    .line 2211
    iget v15, v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->cols:I

    if-le v14, v15, :cond_87

    add-int/lit8 v8, v8, 0x1

    const/4 v9, 0x0

    goto :goto_7b

    :cond_87
    const/4 v14, 0x0

    :goto_88
    if-ge v14, v12, :cond_97

    .line 2218
    aget-object v15, v5, v8

    add-int v16, v9, v14

    aget-boolean v15, v15, v16

    if-eqz v15, :cond_94

    const/4 v14, 0x0

    goto :goto_98

    :cond_94
    add-int/lit8 v14, v14, 0x1

    goto :goto_88

    :cond_97
    const/4 v14, 0x1

    :goto_98
    if-eqz v14, :cond_9b

    goto :goto_9e

    :cond_9b
    add-int/lit8 v9, v9, 0x1

    goto :goto_7b

    :cond_9e
    :goto_9e
    const/4 v14, 0x0

    :goto_9f
    if-ge v14, v13, :cond_c4

    add-int v15, v8, v14

    if-ge v15, v4, :cond_c4

    :goto_a5
    if-ge v2, v12, :cond_bb

    add-int v6, v9, v2

    move/from16 v17, v4

    .line 2230
    iget v4, v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->cols:I

    if-ge v6, v4, :cond_bd

    .line 2231
    aget-object v4, v5, v15

    const/16 v16, 0x1

    aput-boolean v16, v4, v6

    add-int/lit8 v2, v2, 0x1

    move/from16 v4, v17

    const/4 v6, 0x1

    goto :goto_a5

    :cond_bb
    move/from16 v17, v4

    :cond_bd
    add-int/lit8 v14, v14, 0x1

    move/from16 v4, v17

    const/4 v2, 0x0

    const/4 v6, 0x1

    goto :goto_9f

    :cond_c4
    move/from16 v17, v4

    int-to-float v2, v12

    mul-float v2, v2, v1

    .line 2235
    iget v4, v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->gap:I

    add-int/lit8 v6, v12, -0x1

    mul-int v4, v4, v6

    int-to-float v4, v4

    add-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v4, v11, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->mLeft:I

    sub-int/2addr v2, v4

    iget v4, v11, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->mRight:I

    sub-int/2addr v2, v4

    const/4 v4, 0x1

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v4, v13

    mul-float v4, v4, v3

    .line 2236
    iget v6, v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->gap:I

    add-int/lit8 v13, v13, -0x1

    mul-int v6, v6, v13

    int-to-float v6, v6

    add-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iget v6, v11, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->mTop:I

    sub-int/2addr v4, v6

    iget v6, v11, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->mBottom:I

    sub-int/2addr v4, v6

    const/4 v6, 0x1

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 2237
    invoke-virtual {v10}, Landroid/view/View;->getMeasuredWidth()I

    move-result v13

    .line 2238
    invoke-virtual {v10}, Landroid/view/View;->getMeasuredHeight()I

    move-result v14

    .line 2239
    iget v15, v11, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->hGrav:I

    const/high16 v16, 0x3f000000    # 0.5f

    if-ne v15, v6, :cond_111

    sub-int/2addr v2, v13

    int-to-float v2, v2

    mul-float v2, v2, v16

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    goto :goto_119

    .line 2240
    :cond_111
    iget v15, v11, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->hGrav:I

    const/4 v6, 0x5

    if-ne v15, v6, :cond_118

    sub-int/2addr v2, v13

    goto :goto_119

    :cond_118
    const/4 v2, 0x0

    .line 2241
    :goto_119
    iget v6, v11, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->vGrav:I

    const/16 v15, 0x10

    if-ne v6, v15, :cond_128

    sub-int/2addr v4, v14

    int-to-float v4, v4

    mul-float v4, v4, v16

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    goto :goto_131

    .line 2242
    :cond_128
    iget v6, v11, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->vGrav:I

    const/16 v15, 0x50

    if-ne v6, v15, :cond_130

    sub-int/2addr v4, v14

    goto :goto_131

    :cond_130
    const/4 v4, 0x0

    .line 2243
    :goto_131
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->getPaddingLeft()I

    move-result v6

    int-to-float v15, v9

    move-object/from16 v18, v5

    iget v5, v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->gap:I

    int-to-float v5, v5

    add-float/2addr v5, v1

    mul-float v15, v15, v5

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/2addr v6, v5

    iget v5, v11, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->mLeft:I

    add-int/2addr v6, v5

    add-int/2addr v6, v2

    .line 2244
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->getPaddingTop()I

    move-result v2

    int-to-float v5, v8

    iget v15, v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->gap:I

    int-to-float v15, v15

    add-float/2addr v15, v3

    mul-float v5, v5, v15

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/2addr v2, v5

    iget v5, v11, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->mTop:I

    add-int/2addr v2, v5

    add-int/2addr v2, v4

    add-int/2addr v13, v6

    add-int/2addr v14, v2

    .line 2245
    invoke-virtual {v10, v6, v2, v13, v14}, Landroid/view/View;->layout(IIII)V

    add-int/2addr v9, v12

    .line 2247
    iget v2, v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->cols:I

    if-lt v9, v2, :cond_168

    add-int/lit8 v8, v8, 0x1

    const/4 v9, 0x0

    :cond_168
    add-int/lit8 v7, v7, 0x1

    move/from16 v4, v17

    move-object/from16 v5, v18

    const/4 v2, 0x0

    const/4 v6, 0x1

    goto/16 :goto_5d

    :cond_172
    return-void
.end method

.method protected onMeasure(II)V
    .registers 13

    .line 2172
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 2173
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 2174
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->getPaddingLeft()I

    move-result v0

    sub-int v0, p1, v0

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 2175
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->getPaddingTop()I

    move-result v2

    sub-int v2, p2, v2

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 2176
    iget v3, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->gap:I

    iget v4, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->cols:I

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    mul-int v3, v3, v4

    sub-int/2addr v0, v3

    int-to-float v0, v0

    iget v3, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->cols:I

    int-to-float v3, v3

    div-float/2addr v0, v3

    .line 2177
    iget v3, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->gap:I

    iget v4, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->rows:I

    sub-int/2addr v4, v5

    mul-int v3, v3, v4

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->rows:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 2179
    :goto_42
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_aa

    .line 2180
    invoke-virtual {p0, v1}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 2181
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;

    .line 2182
    iget v6, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->cols:I

    iget v7, v4, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->colSpan:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-float v7, v6

    mul-float v7, v7, v0

    .line 2183
    iget v8, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->gap:I

    sub-int/2addr v6, v5

    mul-int v8, v8, v6

    int-to-float v6, v8

    add-float/2addr v7, v6

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v6

    iget v7, v4, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->mLeft:I

    sub-int/2addr v6, v7

    iget v7, v4, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->mRight:I

    sub-int/2addr v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 2184
    iget v7, v4, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->rowSpan:I

    int-to-float v7, v7

    mul-float v7, v7, v2

    iget v8, p0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->gap:I

    iget v9, v4, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->rowSpan:I

    sub-int/2addr v9, v5

    mul-int v8, v8, v9

    int-to-float v8, v8

    add-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iget v8, v4, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->mTop:I

    sub-int/2addr v7, v8

    iget v8, v4, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->mBottom:I

    sub-int/2addr v7, v8

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 2185
    iget v8, v4, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->fixedW:I

    if-lez v8, :cond_94

    iget v6, v4, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->fixedW:I

    .line 2186
    :cond_94
    iget v8, v4, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->fixedH:I

    if-lez v8, :cond_9a

    iget v7, v4, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;->fixedH:I

    :cond_9a
    const/high16 v4, 0x40000000    # 2.0f

    .line 2187
    invoke-static {v6, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 2188
    invoke-static {v7, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 2187
    invoke-virtual {v3, v6, v4}, Landroid/view/View;->measure(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_42

    .line 2190
    :cond_aa
    invoke-virtual {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;->setMeasuredDimension(II)V

    return-void
.end method

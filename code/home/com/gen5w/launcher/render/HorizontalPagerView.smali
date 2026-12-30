.class public final Lcom/gen5w/launcher/render/HorizontalPagerView;
.super Landroid/view/ViewGroup;
.source "HorizontalPagerView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;,
        Lcom/gen5w/launcher/render/HorizontalPagerView$OnPageChangeListener;
    }
.end annotation


# static fields
.field private static final INVALID_POINTER:I = -0x1


# instance fields
.field private activePointerId:I

.field private currentPage:I

.field private dragging:Z

.field private lastLayoutWidth:I

.field private lastX:F

.field private final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/HorizontalPagerView$OnPageChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private final minFlingVel:I

.field private final pageTitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final scroller:Landroid/widget/Scroller;

.field private startX:F

.field private startY:F

.field private final touchSlop:I

.field private velocityTracker:Landroid/view/VelocityTracker;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 48
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    const/4 v0, -0x1

    .line 37
    iput v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    const/4 v1, 0x0

    .line 41
    iput-boolean v1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->dragging:Z

    .line 42
    iput v1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->currentPage:I

    .line 43
    iput v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->lastLayoutWidth:I

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->pageTitles:Ljava/util/List;

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->listeners:Ljava/util/List;

    .line 49
    new-instance v0, Landroid/widget/Scroller;

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-direct {v0, p1, v1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    .line 50
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    .line 51
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->touchSlop:I

    .line 52
    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p1

    iput p1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->minFlingVel:I

    return-void
.end method

.method private initVelocityTracker(Landroid/view/MotionEvent;)V
    .registers 3

    .line 314
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->velocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_a

    .line 315
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->velocityTracker:Landroid/view/VelocityTracker;

    .line 317
    :cond_a
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    return-void
.end method

.method private notifyListeners(I)V
    .registers 4

    .line 328
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->listeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/render/HorizontalPagerView$OnPageChangeListener;

    .line 329
    invoke-interface {v1, p1}, Lcom/gen5w/launcher/render/HorizontalPagerView$OnPageChangeListener;->onPageSelected(I)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method private onSecondaryPointerUp(Landroid/view/MotionEvent;)V
    .registers 5

    .line 288
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 289
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 290
    iget v2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    if-ne v1, v2, :cond_23

    if-nez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    .line 292
    :goto_11
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    if-ge v0, v1, :cond_23

    .line 293
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    iput v1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->lastX:F

    .line 294
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    :cond_23
    return-void
.end method

.method private recycleVelocityTracker()V
    .registers 2

    .line 321
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->velocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_c

    .line 322
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 323
    iput-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->velocityTracker:Landroid/view/VelocityTracker;

    :cond_c
    return-void
.end method

.method private requestDisallowIntercept(Z)V
    .registers 3

    .line 308
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 309
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_d
    return-void
.end method


# virtual methods
.method public addOnPageChangeListener(Lcom/gen5w/launcher/render/HorizontalPagerView$OnPageChangeListener;)V
    .registers 3

    if-eqz p1, :cond_f

    .line 73
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 74
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->listeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_f
    return-void
.end method

.method public addPage(Landroid/view/View;Ljava/lang/String;)V
    .registers 4

    .line 56
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->pageTitles:Ljava/util/List;

    if-nez p2, :cond_6

    const-string p2, ""

    :cond_6
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 57
    new-instance p2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lcom/gen5w/launcher/render/HorizontalPagerView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public computeScroll()V
    .registers 3

    .line 301
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 302
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->getCurrY()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->scrollTo(II)V

    .line 303
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->postInvalidateOnAnimation()V

    :cond_1a
    return-void
.end method

.method public getCurrentPage()I
    .registers 2

    .line 65
    iget v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->currentPage:I

    return v0
.end method

.method public getPageCount()I
    .registers 2

    .line 61
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getChildCount()I

    move-result v0

    return v0
.end method

.method public getPageTitle(I)Ljava/lang/String;
    .registers 3

    if-ltz p1, :cond_13

    .line 69
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->pageTitles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_13

    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->pageTitles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_15

    :cond_13
    const-string p1, ""

    :goto_15
    return-object p1
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/UpDown;->intercept(Lcom/gen5w/launcher/render/HorizontalPagerView;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    .line 156
    :cond_8
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gt v0, v1, :cond_11

    return v2

    .line 159
    :cond_11
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1d

    .line 160
    iget-boolean v3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->dragging:Z

    if-eqz v3, :cond_1d

    return v1

    :cond_1d
    const/4 v3, 0x6

    if-eq v0, v3, :cond_c1

    const/4 v3, -0x1

    packed-switch v0, :pswitch_data_c8

    goto/16 :goto_c4

    .line 186
    :pswitch_26
    iget v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    if-ne v0, v3, :cond_2b

    goto :goto_31

    :cond_2b
    iget v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v3

    :goto_31
    if-gez v3, :cond_35

    goto/16 :goto_c4

    .line 190
    :cond_35
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    .line 191
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    .line 192
    iget v2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->startX:F

    sub-float v2, v0, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 193
    iget v3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->startY:F

    sub-float/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 194
    iget v3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->touchSlop:I

    int-to-float v3, v3

    cmpl-float v3, v2, v3

    if-lez v3, :cond_c4

    const v3, 0x3f99999a    # 1.2f

    mul-float p1, p1, v3

    cmpl-float p1, v2, p1

    if-lez p1, :cond_c4

    .line 195
    iput-boolean v1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->dragging:Z

    .line 196
    iput v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->lastX:F

    .line 197
    invoke-direct {p0, v1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->requestDisallowIntercept(Z)V

    return v1

    .line 207
    :pswitch_64
    iput-boolean v2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->dragging:Z

    .line 208
    iput v3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    .line 209
    invoke-direct {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->recycleVelocityTracker()V

    goto :goto_c4

    .line 165
    :pswitch_6c
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    .line 166
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->startX:F

    .line 167
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->startY:F

    .line 168
    iget v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->startX:F

    iput v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->lastX:F

    .line 169
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_bb

    .line 170
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    .line 171
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getFinalX()I

    move-result v0

    iget-object v3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v3}, Landroid/widget/Scroller;->getCurrX()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 172
    iget-object v3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v3}, Landroid/widget/Scroller;->abortAnimation()V

    .line 173
    iget v3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->touchSlop:I

    if-le v0, v3, :cond_af

    .line 174
    iput-boolean v1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->dragging:Z

    .line 175
    invoke-direct {p0, v1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->requestDisallowIntercept(Z)V

    goto :goto_bd

    .line 177
    :cond_af
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getFinalX()I

    move-result v0

    invoke-virtual {p0, v0, v2}, Lcom/gen5w/launcher/render/HorizontalPagerView;->scrollTo(II)V

    .line 178
    iput-boolean v2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->dragging:Z

    goto :goto_bd

    .line 181
    :cond_bb
    iput-boolean v2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->dragging:Z

    .line 183
    :goto_bd
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->initVelocityTracker(Landroid/view/MotionEvent;)V

    goto :goto_c4

    .line 203
    :cond_c1
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V

    .line 214
    :cond_c4
    :goto_c4
    iget-boolean p1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->dragging:Z

    return p1

    nop

    :pswitch_data_c8
    .packed-switch 0x0
        :pswitch_6c
        :pswitch_64
        :pswitch_26
        :pswitch_64
    .end packed-switch
.end method

.method protected onLayout(ZIIII)V
    .registers 8

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    const/4 p1, 0x0

    const/4 p2, 0x0

    .line 139
    :goto_4
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getChildCount()I

    move-result p3

    if-ge p2, p3, :cond_18

    mul-int p3, p2, p4

    .line 141
    invoke-virtual {p0, p2}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    add-int v1, p3, p4

    invoke-virtual {v0, p3, p1, v1, p5}, Landroid/view/View;->layout(IIII)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_4

    :cond_18
    if-lez p4, :cond_34

    .line 145
    iget p2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->lastLayoutWidth:I

    if-eq p4, p2, :cond_34

    .line 146
    iput p4, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->lastLayoutWidth:I

    .line 147
    iget-object p2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {p2}, Landroid/widget/Scroller;->isFinished()Z

    move-result p2

    if-nez p2, :cond_2d

    .line 148
    iget-object p2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {p2}, Landroid/widget/Scroller;->abortAnimation()V

    .line 150
    :cond_2d
    iget p2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->currentPage:I

    mul-int p2, p2, p4

    invoke-virtual {p0, p2, p1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->scrollTo(II)V

    :cond_34
    return-void
.end method

.method protected onMeasure(II)V
    .registers 7

    .line 125
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 126
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/high16 v0, 0x40000000    # 2.0f

    .line 127
    invoke-static {p1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 128
    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    const/4 v2, 0x0

    .line 129
    :goto_13
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_23

    .line 130
    invoke-virtual {p0, v2}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v1, v0}, Landroid/view/View;->measure(II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 132
    :cond_23
    invoke-virtual {p0, p1, p2}, Lcom/gen5w/launcher/render/HorizontalPagerView;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onScrollChanged(IIII)V
    .registers 5

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup;->onScrollChanged(IIII)V

    invoke-static {p0}, Lcom/gen5w/launcher/render/PageLoop;->place(Lcom/gen5w/launcher/render/HorizontalPagerView;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9

    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/UpDown;->touch(Lcom/gen5w/launcher/render/HorizontalPagerView;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    .line 219
    :cond_8
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gt v0, v1, :cond_11

    return v2

    .line 222
    :cond_11
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->initVelocityTracker(Landroid/view/MotionEvent;)V

    .line 223
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v3, 0x6

    if-eq v0, v3, :cond_127

    const/4 v3, -0x1

    packed-switch v0, :pswitch_data_12c

    goto/16 :goto_12a

    .line 251
    :pswitch_21
    invoke-direct {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->recycleVelocityTracker()V

    .line 252
    iput-boolean v2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->dragging:Z

    .line 253
    iput v3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    .line 254
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getWidth()I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 255
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    int-to-float p1, p1

    div-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/PageLoop;->settle(Lcom/gen5w/launcher/render/HorizontalPagerView;I)V

    goto/16 :goto_12a

    .line 233
    :pswitch_40
    iget v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    if-ne v0, v3, :cond_46

    const/4 v0, 0x0

    goto :goto_4c

    :cond_46
    iget v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    :goto_4c
    if-gez v0, :cond_5b

    .line 236
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    .line 237
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->lastX:F

    const/4 v0, 0x0

    .line 239
    :cond_5b
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    .line 240
    iget v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->lastX:F

    sub-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 241
    iput p1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->lastX:F

    .line 242
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getChildCount()I

    move-result p1

    sub-int/2addr p1, v1

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getWidth()I

    move-result v3

    mul-int p1, p1, v3

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 243
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getScrollX()I

    move-result v3

    add-int/2addr v3, v0

    invoke-static {p0, v3, p1}, Lcom/gen5w/launcher/render/PageLoop;->limit(Lcom/gen5w/launcher/render/HorizontalPagerView;II)I

    move-result p1

    .line 244
    invoke-virtual {p0, p1, v2}, Lcom/gen5w/launcher/render/HorizontalPagerView;->scrollTo(II)V

    goto/16 :goto_12a

    .line 259
    :pswitch_85
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->velocityTracker:Landroid/view/VelocityTracker;

    const/16 v4, 0x3e8

    invoke-virtual {v0, v4}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 260
    iget v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    if-eq v0, v3, :cond_99

    .line 261
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->velocityTracker:Landroid/view/VelocityTracker;

    iget v4, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    invoke-virtual {v0, v4}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    move-result v0

    goto :goto_9f

    .line 262
    :cond_99
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v0

    .line 263
    :goto_9f
    iget v4, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    if-ne v4, v3, :cond_a5

    const/4 v4, -0x1

    goto :goto_ab

    :cond_a5
    iget v4, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v4

    :goto_ab
    if-ltz v4, :cond_b2

    .line 264
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    goto :goto_b4

    :cond_b2
    iget p1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->lastX:F

    .line 265
    :goto_b4
    iget v4, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->startX:F

    sub-float/2addr p1, v4

    .line 266
    invoke-direct {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->recycleVelocityTracker()V

    .line 267
    iput-boolean v2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->dragging:Z

    .line 268
    iput v3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/PageLoop;->flick(Lcom/gen5w/launcher/render/HorizontalPagerView;F)Z

    move-result v5

    if-eqz v5, :cond_c6

    goto/16 :goto_12a

    .line 269
    :cond_c6
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getWidth()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 270
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getScrollX()I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 271
    div-int v4, v2, v3

    .line 273
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v5, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->touchSlop:I

    mul-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    cmpl-float p1, p1, v5

    if-lez p1, :cond_fe

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/16 v5, 0x190

    iget v6, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->minFlingVel:I

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    cmpl-float p1, p1, v5

    if-lez p1, :cond_fe

    const/4 p1, 0x0

    cmpg-float p1, v0, p1

    if-gez p1, :cond_105

    add-int/lit8 v4, v4, 0x1

    goto :goto_105

    :cond_fe
    int-to-float p1, v2

    int-to-float v0, v3

    div-float/2addr p1, v0

    .line 276
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 278
    :cond_105
    :goto_105
    invoke-virtual {p0, v4, v1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->setCurrentPage(IZ)V

    goto :goto_12a

    .line 225
    :pswitch_109
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_116

    .line 226
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 228
    :cond_116
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->activePointerId:I

    .line 229
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    iput p1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->lastX:F

    .line 230
    iget p1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->lastX:F

    iput p1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->startX:F

    goto :goto_12a

    .line 248
    :cond_127
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V

    :goto_12a
    return v1

    nop

    :pswitch_data_12c
    .packed-switch 0x0
        :pswitch_109
        :pswitch_85
        :pswitch_40
        :pswitch_21
    .end packed-switch
.end method

.method public setCurrentPage(IZ)V
    .registers 12

    .line 79
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getChildCount()I

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 83
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 84
    iget v2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->currentPage:I

    if-eq p1, v2, :cond_17

    goto :goto_18

    :cond_17
    const/4 v1, 0x0

    .line 85
    :goto_18
    iput p1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->currentPage:I

    .line 86
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getWidth()I

    move-result v2

    mul-int v2, v2, p1

    .line 87
    iget-object v3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v3}, Landroid/widget/Scroller;->isFinished()Z

    move-result v3

    if-nez v3, :cond_2d

    .line 88
    iget-object v3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v3}, Landroid/widget/Scroller;->abortAnimation()V

    :cond_2d
    if-eqz p2, :cond_4c

    .line 90
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getWidth()I

    move-result p2

    if-lez p2, :cond_4c

    .line 91
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getScrollX()I

    move-result p2

    sub-int v6, v2, p2

    .line 92
    iget-object v3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getScrollX()I

    move-result v4

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x118

    invoke-virtual/range {v3 .. v8}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 93
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->invalidate()V

    goto :goto_4f

    .line 95
    :cond_4c
    invoke-virtual {p0, v2, v0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->scrollTo(II)V

    :goto_4f
    if-eqz v1, :cond_54

    .line 98
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->notifyListeners(I)V

    :cond_54
    return-void
.end method

.method public setCurrentPageByIdOrIndex(Ljava/lang/String;Z)Z
    .registers 7

    const/4 v0, 0x0

    if-eqz p1, :cond_3e

    .line 103
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_3e

    .line 106
    :cond_e
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    .line 107
    :goto_13
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_35

    .line 108
    invoke-virtual {p0, v1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_32

    .line 109
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 110
    invoke-virtual {p0, v1, p2}, Lcom/gen5w/launcher/render/HorizontalPagerView;->setCurrentPage(IZ)V

    return v3

    :cond_32
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 115
    :cond_35
    :try_start_35
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 116
    invoke-virtual {p0, p1, p2}, Lcom/gen5w/launcher/render/HorizontalPagerView;->setCurrentPage(IZ)V
    :try_end_3c
    .catch Ljava/lang/NumberFormatException; {:try_start_35 .. :try_end_3c} :catch_3d

    return v3

    :catch_3d
    return v0

    :cond_3e
    :goto_3e
    return v0
.end method

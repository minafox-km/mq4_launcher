.class final Lkm/mq4/side/MusicPage$Body;
.super Landroid/view/ViewGroup;
.source "MusicPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/MusicPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Body"
.end annotation


# instance fields
.field final synthetic this$0:Lkm/mq4/side/MusicPage;


# direct methods
.method constructor <init>(Lkm/mq4/side/MusicPage;Landroid/content/Context;)V
    .registers 3

    .prologue
    .line 37
    iput-object p1, p0, Lkm/mq4/side/MusicPage$Body;->this$0:Lkm/mq4/side/MusicPage;

    invoke-direct {p0, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private put(Landroid/view/View;FF)V
    .registers 9

    .prologue
    .line 57
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    add-int/2addr v2, v3

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    add-int/2addr v3, v4

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/View;->layout(IIII)V

    .line 58
    return-void
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .registers 14

    .prologue
    const/4 v7, 0x0

    const/high16 v3, 0x44340000    # 720.0f

    const/high16 v2, 0x44200000    # 640.0f

    const/high16 v6, 0x41f00000    # 30.0f

    const/high16 v4, 0x40000000    # 2.0f

    .line 50
    sub-int v0, p4, p2

    int-to-float v0, v0

    div-float/2addr v0, v2

    sub-int v1, p5, p3

    int-to-float v1, v1

    div-float/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    sub-int v1, p4, p2

    int-to-float v1, v1

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    div-float/2addr v1, v4

    sub-int v2, p5, p3

    int-to-float v2, v2

    mul-float/2addr v3, v0

    sub-float/2addr v2, v3

    div-float/2addr v2, v4

    .line 51
    iget-object v3, p0, Lkm/mq4/side/MusicPage$Body;->this$0:Lkm/mq4/side/MusicPage;

    # getter for: Lkm/mq4/side/MusicPage;->face:Lkm/mq4/side/MusicFace;
    invoke-static {v3}, Lkm/mq4/side/MusicPage;->access$200(Lkm/mq4/side/MusicPage;)Lkm/mq4/side/MusicFace;

    move-result-object v3

    sub-int v4, p4, p2

    sub-int v5, p5, p3

    invoke-virtual {v3, v7, v7, v4, v5}, Lkm/mq4/side/MusicFace;->layout(IIII)V

    .line 52
    iget-object v3, p0, Lkm/mq4/side/MusicPage$Body;->this$0:Lkm/mq4/side/MusicPage;

    # getter for: Lkm/mq4/side/MusicPage;->radio:Lkm/mq4/side/RadioCard;
    invoke-static {v3}, Lkm/mq4/side/MusicPage;->access$300(Lkm/mq4/side/MusicPage;)Lkm/mq4/side/RadioCard;

    move-result-object v3

    mul-float v4, v6, v0

    add-float/2addr v4, v1

    const/high16 v5, 0x42c60000    # 99.0f

    mul-float/2addr v5, v0

    add-float/2addr v5, v2

    invoke-direct {p0, v3, v4, v5}, Lkm/mq4/side/MusicPage$Body;->put(Landroid/view/View;FF)V

    .line 53
    iget-object v3, p0, Lkm/mq4/side/MusicPage$Body;->this$0:Lkm/mq4/side/MusicPage;

    # getter for: Lkm/mq4/side/MusicPage;->title:Landroid/widget/TextView;
    invoke-static {v3}, Lkm/mq4/side/MusicPage;->access$400(Lkm/mq4/side/MusicPage;)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v4, 0x42200000    # 40.0f

    mul-float/2addr v4, v0

    add-float/2addr v1, v4

    mul-float/2addr v0, v6

    add-float/2addr v0, v2

    invoke-direct {p0, v3, v1, v0}, Lkm/mq4/side/MusicPage$Body;->put(Landroid/view/View;FF)V

    .line 54
    return-void
.end method

.method protected onMeasure(II)V
    .registers 9

    .prologue
    .line 40
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 41
    int-to-float v2, v0

    const/high16 v3, 0x44200000    # 640.0f

    div-float/2addr v2, v3

    int-to-float v3, v1

    const/high16 v4, 0x44340000    # 720.0f

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 42
    iget-object v3, p0, Lkm/mq4/side/MusicPage$Body;->this$0:Lkm/mq4/side/MusicPage;

    # getter for: Lkm/mq4/side/MusicPage;->face:Lkm/mq4/side/MusicFace;
    invoke-static {v3}, Lkm/mq4/side/MusicPage;->access$200(Lkm/mq4/side/MusicPage;)Lkm/mq4/side/MusicFace;

    move-result-object v3

    # invokes: Lkm/mq4/side/MusicPage;->exactly(I)I
    invoke-static {v0}, Lkm/mq4/side/MusicPage;->access$100(I)I

    move-result v4

    # invokes: Lkm/mq4/side/MusicPage;->exactly(I)I
    invoke-static {v1}, Lkm/mq4/side/MusicPage;->access$100(I)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lkm/mq4/side/MusicFace;->measure(II)V

    .line 43
    iget-object v3, p0, Lkm/mq4/side/MusicPage$Body;->this$0:Lkm/mq4/side/MusicPage;

    # getter for: Lkm/mq4/side/MusicPage;->radio:Lkm/mq4/side/RadioCard;
    invoke-static {v3}, Lkm/mq4/side/MusicPage;->access$300(Lkm/mq4/side/MusicPage;)Lkm/mq4/side/RadioCard;

    move-result-object v3

    const/high16 v4, 0x44110000    # 580.0f

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    # invokes: Lkm/mq4/side/MusicPage;->exactly(I)I
    invoke-static {v4}, Lkm/mq4/side/MusicPage;->access$100(I)I

    move-result v4

    const v5, 0x43eccccd    # 473.6f

    mul-float/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    # invokes: Lkm/mq4/side/MusicPage;->exactly(I)I
    invoke-static {v5}, Lkm/mq4/side/MusicPage;->access$100(I)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lkm/mq4/side/RadioCard;->measure(II)V

    .line 44
    iget-object v3, p0, Lkm/mq4/side/MusicPage$Body;->this$0:Lkm/mq4/side/MusicPage;

    # getter for: Lkm/mq4/side/MusicPage;->title:Landroid/widget/TextView;
    invoke-static {v3}, Lkm/mq4/side/MusicPage;->access$400(Lkm/mq4/side/MusicPage;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x0

    const/high16 v5, 0x41e00000    # 28.0f

    mul-float/2addr v5, v2

    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 45
    iget-object v3, p0, Lkm/mq4/side/MusicPage$Body;->this$0:Lkm/mq4/side/MusicPage;

    # getter for: Lkm/mq4/side/MusicPage;->title:Landroid/widget/TextView;
    invoke-static {v3}, Lkm/mq4/side/MusicPage;->access$400(Lkm/mq4/side/MusicPage;)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v4, 0x440c0000    # 560.0f

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    # invokes: Lkm/mq4/side/MusicPage;->exactly(I)I
    invoke-static {v4}, Lkm/mq4/side/MusicPage;->access$100(I)I

    move-result v4

    const/high16 v5, 0x42300000    # 44.0f

    mul-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    # invokes: Lkm/mq4/side/MusicPage;->exactly(I)I
    invoke-static {v2}, Lkm/mq4/side/MusicPage;->access$100(I)I

    move-result v2

    invoke-virtual {v3, v4, v2}, Landroid/widget/TextView;->measure(II)V

    .line 46
    invoke-virtual {p0, v0, v1}, Lkm/mq4/side/MusicPage$Body;->setMeasuredDimension(II)V

    .line 47
    return-void
.end method

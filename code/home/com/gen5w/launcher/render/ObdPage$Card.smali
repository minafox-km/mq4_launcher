.class final Lcom/gen5w/launcher/render/ObdPage$Card;
.super Landroid/view/View;
.source "ObdPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/ObdPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Card"
.end annotation


# instance fields
.field private final bold:Landroid/graphics/Typeface;

.field private count:I

.field private day:Z

.field private final kind:I

.field private lit:I

.field private litAt:J

.field private final p:Landroid/graphics/Paint;

.field private final plain:Landroid/graphics/Typeface;

.field private final r:Landroid/graphics/RectF;

.field private seen:J

.field private share:D

.field final synthetic this$0:Lcom/gen5w/launcher/render/ObdPage;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/ObdPage;Landroid/content/Context;I)V
    .registers 8

    .prologue
    const v3, -0x5ef4efea

    const/high16 v2, 0x41e00000    # 28.0f

    .line 1302
    iput-object p1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    .line 1303
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1297
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    .line 1298
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->r:Landroid/graphics/RectF;

    .line 1299
    const-string v0, "sans-serif"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->bold:Landroid/graphics/Typeface;

    const-string v0, "sans-serif"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->plain:Landroid/graphics/Typeface;

    .line 1699
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    iput-wide v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->share:D

    .line 1718
    const/4 v0, -0x2

    iput v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->lit:I

    .line 1304
    iput p3, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->kind:I

    .line 1305
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1306
    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1307
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1308
    invoke-static {v0, v3, v2}, Lcom/gen5w/launcher/render/Glass;->wrap(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1309
    return-void
.end method

.method private checked(Landroid/graphics/Canvas;)V
    .registers 23

    .prologue
    .line 1515
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->phase:I
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$200()I

    move-result v13

    .line 1516
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->sure:Z
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$3800()Z

    move-result v2

    if-eqz v2, :cond_11

    const/4 v2, 0x2

    if-ne v13, v2, :cond_11

    .line 1517
    invoke-direct/range {p0 .. p1}, Lcom/gen5w/launcher/render/ObdPage$Card;->question(Landroid/graphics/Canvas;)V

    .line 1594
    :cond_10
    :goto_10
    return-void

    .line 1520
    :cond_11
    # invokes: Lcom/gen5w/launcher/render/ObdPage;->seen()Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$3900()Ljava/util/List;

    move-result-object v17

    .line 1521
    const/4 v2, 0x2

    if-eq v13, v2, :cond_194

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->clearing:Z
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$4000()Z

    move-result v2

    if-eqz v2, :cond_194

    const/4 v2, 0x1

    if-ne v13, v2, :cond_190

    const-string v4, "\uace0\uc7a5\ucf54\ub4dc \uc9c0\uc6b0\ub294 \uc911"

    :goto_23
    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v6, 0x42380000    # 46.0f

    const/high16 v7, 0x41d00000    # 26.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v8

    const/4 v9, 0x1

    sget-object v10, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    move-result v2

    const/high16 v3, 0x41a00000    # 20.0f

    add-float v12, v2, v3

    .line 1522
    const/4 v2, 0x1

    if-eq v13, v2, :cond_71

    .line 1523
    const/high16 v4, 0x44b90000    # 1480.0f

    const/high16 v5, 0x41500000    # 13.0f

    const v6, 0x44cf8000    # 1660.0f

    const/high16 v7, 0x426c0000    # 59.0f

    const/high16 v8, 0x41b80000    # 23.0f

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_19f

    const v9, 0x140f172a

    :goto_53
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v9}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1524
    const-string v4, "\ub2e4\uc2dc \uc810\uac80"

    const v5, 0x44c44000    # 1570.0f

    const/high16 v6, 0x422c0000    # 43.0f

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v8

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1526
    :cond_71
    const v4, 0x44d18000    # 1676.0f

    const/high16 v5, 0x41500000    # 13.0f

    const v6, 0x44e2c000    # 1814.0f

    const/high16 v7, 0x426c0000    # 59.0f

    const/high16 v8, 0x41b80000    # 23.0f

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_1a4

    const v9, 0x140f172a

    :goto_86
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v9}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1527
    const-string v4, "\ub2eb\uae30"

    const v5, 0x44da2000    # 1745.0f

    const/high16 v6, 0x422c0000    # 43.0f

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v8

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1528
    const/4 v2, 0x2

    if-eq v13, v2, :cond_1bf

    .line 1529
    const/high16 v5, 0x44660000    # 920.0f

    .line 1530
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->plain:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1531
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1532
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->words:Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$100()Ljava/lang/String;

    move-result-object v14

    .line 1533
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/4 v3, 0x1

    const v4, 0x44bb8000    # 1500.0f

    const/4 v6, 0x0

    invoke-virtual {v2, v14, v3, v4, v6}, Landroid/graphics/Paint;->breakText(Ljava/lang/String;ZF[F)I

    move-result v3

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v3, v2, :cond_1a9

    const/16 v2, 0x20

    invoke-virtual {v14, v2, v3}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v2

    .line 1534
    :goto_da
    if-lez v2, :cond_58b

    move v11, v2

    .line 1535
    :goto_dd
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v11, v2, :cond_1ac

    const/4 v2, 0x1

    move v12, v2

    .line 1536
    :goto_e5
    const/4 v2, 0x0

    invoke-virtual {v14, v2, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    if-eqz v12, :cond_1b0

    const/high16 v6, 0x435e0000    # 222.0f

    :goto_ee
    const/high16 v7, 0x41e00000    # 28.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v8

    const/4 v2, 0x1

    if-ne v13, v2, :cond_1b4

    const/4 v9, 0x1

    :goto_f8
    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1537
    if-eqz v12, :cond_11d

    invoke-virtual {v14, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const/high16 v6, 0x43830000    # 262.0f

    const/high16 v7, 0x41e00000    # 28.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v8

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1538
    :cond_11d
    const/4 v2, 0x1

    if-ne v13, v2, :cond_10

    .line 1539
    const/high16 v2, 0x43b40000    # 360.0f

    sub-float v8, v5, v2

    const/high16 v9, 0x438c0000    # 280.0f

    const/high16 v2, 0x43b40000    # 360.0f

    add-float v10, v5, v2

    const/high16 v11, 0x43920000    # 292.0f

    const/high16 v12, 0x40c00000    # 6.0f

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_1b7

    const v13, 0x241e252d

    :goto_137
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-direct/range {v6 .. v13}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1540
    const/high16 v2, 0x43b40000    # 360.0f

    sub-float v8, v5, v2

    const/high16 v9, 0x438c0000    # 280.0f

    const/high16 v2, 0x43b40000    # 360.0f

    sub-float v2, v5, v2

    const/high16 v3, 0x44340000    # 720.0f

    const/4 v4, 0x3

    const/16 v6, 0x64

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->part:I
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$4100()I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v3, v4

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    add-float v10, v2, v3

    const/high16 v11, 0x43920000    # 292.0f

    const/high16 v12, 0x40c00000    # 6.0f

    const v2, -0xc74208

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v13

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-direct/range {v6 .. v13}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1541
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->clearing:Z
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$4000()Z

    move-result v2

    if-eqz v2, :cond_1bc

    const-string v4, "\ub05d\ub0a0 \ub54c\uae4c\uc9c0 \uc2dc\ub3d9\uc744 \uac78\uc9c0 \ub9d0\uc544 \uc8fc\uc138\uc694."

    :goto_17c
    const/high16 v6, 0x43aa0000    # 340.0f

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->sub()I

    move-result v8

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    goto/16 :goto_10

    .line 1521
    :cond_190
    const-string v4, "\uace0\uc7a5\ucf54\ub4dc \uc9c0\uc6b0\uae30"

    goto/16 :goto_23

    :cond_194
    const/4 v2, 0x1

    if-ne v13, v2, :cond_19b

    const-string v4, "\ucc28\ub7c9 \uc810\uac80 \uc911"

    goto/16 :goto_23

    :cond_19b
    const-string v4, "\ucc28\ub7c9 \uc810\uac80 \uacb0\uacfc"

    goto/16 :goto_23

    .line 1523
    :cond_19f
    const v9, 0x1cffffff

    goto/16 :goto_53

    .line 1526
    :cond_1a4
    const v9, 0x1cffffff

    goto/16 :goto_86

    .line 1533
    :cond_1a9
    const/4 v2, -0x1

    goto/16 :goto_da

    .line 1535
    :cond_1ac
    const/4 v2, 0x0

    move v12, v2

    goto/16 :goto_e5

    .line 1536
    :cond_1b0
    const/high16 v6, 0x43700000    # 240.0f

    goto/16 :goto_ee

    :cond_1b4
    const/4 v9, 0x0

    goto/16 :goto_f8

    .line 1539
    :cond_1b7
    const v13, 0x24ffffff

    goto/16 :goto_137

    .line 1541
    :cond_1bc
    const-string v4, "\ubcf4\ud1b5 1~2\ubd84 \uac78\ub824\uc694. \ub2eb\uc544\ub3c4 \uacc4\uc18d\ub418\uace0, \ub05d\ub098\uba74 \uacb0\uacfc\uac00 \ub5a0\uc694."

    goto :goto_17c

    .line 1545
    :cond_1bf
    const/4 v2, 0x3

    new-array v11, v2, [I

    const/4 v2, 0x1

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->groups:[Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$4200()[Ljava/lang/String;

    move-result-object v3

    array-length v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    new-array v4, v2, [I

    .line 1546
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->found:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$4300()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1d6
    :goto_1d6
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_223

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 1547
    const-string v3, "0"

    const/4 v6, 0x0

    aget-object v6, v2, v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_214

    const/4 v3, 0x0

    :goto_1ee
    aget v6, v11, v3

    add-int/lit8 v6, v6, 0x1

    aput v6, v11, v3

    .line 1548
    const-string v3, "1"

    const/4 v6, 0x0

    aget-object v6, v2, v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1d6

    array-length v3, v4

    add-int/lit8 v3, v3, -0x1

    const/4 v6, 0x4

    aget-object v2, v2, v6

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    aget v3, v4, v2

    add-int/lit8 v3, v3, 0x1

    aput v3, v4, v2

    goto :goto_1d6

    .line 1547
    :cond_214
    const-string v3, "1"

    const/4 v6, 0x0

    aget-object v6, v2, v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_221

    const/4 v3, 0x1

    goto :goto_1ee

    :cond_221
    const/4 v3, 0x2

    goto :goto_1ee

    .line 1550
    :cond_223
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->asked:I
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$400()I

    move-result v18

    .line 1551
    if-ltz v18, :cond_447

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v2

    move/from16 v0, v18

    if-ge v0, v2, :cond_447

    .line 1552
    invoke-interface/range {v17 .. v18}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, [Ljava/lang/String;

    .line 1553
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x1

    aget-object v3, v11, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x2

    aget-object v3, v11, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v6, 0x42340000    # 45.0f

    const/high16 v7, 0x41a00000    # 20.0f

    const v2, -0xc74208

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v8

    const/4 v9, 0x1

    sget-object v10, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move v5, v12

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    add-float v5, v2, v3

    .line 1554
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->plain:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1555
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1556
    const/4 v2, 0x3

    aget-object v2, v11, v2

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/4 v6, 0x3

    aget-object v6, v11, v6

    const/4 v7, 0x1

    const v8, 0x44b68000    # 1460.0f

    sub-float/2addr v8, v5

    const/4 v9, 0x0

    invoke-virtual {v4, v6, v7, v8, v9}, Landroid/graphics/Paint;->breakText(Ljava/lang/String;ZF[F)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const/high16 v6, 0x42340000    # 45.0f

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v8

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1567
    :goto_2b1
    # invokes: Lcom/gen5w/launcher/render/ObdPage;->mayClear()Z
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$4500()Z

    move-result v2

    if-eqz v2, :cond_306

    .line 1568
    # invokes: Lcom/gen5w/launcher/render/ObdPage;->faults()Z
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$4600()Z

    move-result v11

    .line 1569
    const/high16 v4, 0x41d00000    # 26.0f

    const/high16 v5, 0x43e20000    # 452.0f

    const/high16 v6, 0x43a30000    # 326.0f

    const v7, 0x44018000    # 518.0f

    const/high16 v8, 0x42040000    # 33.0f

    if-eqz v11, :cond_526

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_521

    const v9, -0x23d9da

    :goto_2d1
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v9}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1570
    const-string v4, "\uace0\uc7a5\ucf54\ub4dc \uc9c0\uc6b0\uae30"

    const/high16 v5, 0x43300000    # 176.0f

    const/high16 v6, 0x43f70000    # 494.0f

    const/high16 v7, 0x41c00000    # 24.0f

    if-eqz v11, :cond_536

    const/4 v8, -0x1

    :goto_2e3
    const/4 v9, 0x1

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1571
    if-eqz v11, :cond_546

    const-string v4, "\ub204\ub974\uba74 \ud55c \ubc88 \ub354 \ubb3c\uc5b4\ubcf4\uace0 \uc9c0\uc6cc\uc694. \uc2dc\ub3d9\uc744 \ub044\uace0 \uc804\uc6d0\ub9cc \ucf20 \uc0c1\ud0dc\uc5d0\uc11c \ud560 \uc218 \uc788\uc5b4\uc694."

    :goto_2f1
    const/high16 v5, 0x43b00000    # 352.0f

    const v6, 0x43f68000    # 493.0f

    const/high16 v7, 0x41a80000    # 21.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->sub()I

    move-result v8

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1573
    :cond_306
    const/4 v2, 0x0

    move v15, v2

    :goto_308
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v2

    if-ge v15, v2, :cond_10

    .line 1574
    move-object/from16 v0, v17

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, [Ljava/lang/String;

    .line 1575
    const-string v2, "1"

    const/4 v3, 0x0

    aget-object v3, v14, v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    const-string v2, "0"

    const/4 v3, 0x0

    aget-object v3, v14, v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v20

    .line 1576
    if-eqz v19, :cond_54a

    const v2, -0x46dc4

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v2

    move/from16 v16, v2

    .line 1577
    :goto_336
    const/high16 v2, 0x41d00000    # 26.0f

    rem-int/lit8 v3, v15, 0x7

    int-to-float v3, v3

    const v4, 0x4380c000    # 257.5f

    mul-float/2addr v3, v4

    add-float v4, v2, v3

    const/high16 v2, 0x42900000    # 72.0f

    div-int/lit8 v3, v15, 0x7

    int-to-float v3, v3

    const/high16 v5, 0x42be0000    # 95.0f

    mul-float/2addr v3, v5

    add-float v5, v2, v3

    .line 1578
    const v2, 0x4381c000    # 259.5f

    add-float/2addr v2, v4

    const/high16 v3, 0x41600000    # 14.0f

    sub-float v6, v2, v3

    const/high16 v2, 0x42be0000    # 95.0f

    add-float/2addr v2, v5

    const/high16 v3, 0x41200000    # 10.0f

    sub-float v7, v2, v3

    const/high16 v8, 0x41900000    # 18.0f

    if-eqz v19, :cond_561

    const v2, 0xffffff

    and-int v2, v2, v16

    const/high16 v3, 0x33000000

    or-int v9, v2, v3

    :goto_367
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v9}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1579
    if-nez v19, :cond_374

    move/from16 v0, v18

    if-ne v15, v0, :cond_3a2

    .line 1580
    :cond_374
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1581
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1582
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    if-eqz v19, :cond_571

    move/from16 v2, v16

    :goto_38e
    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1583
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->r:Landroid/graphics/RectF;

    const/high16 v3, 0x41900000    # 18.0f

    const/high16 v6, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1585
    :cond_3a2
    const/4 v2, 0x1

    aget-object v8, v14, v2

    const/high16 v2, 0x41900000    # 18.0f

    add-float v9, v4, v2

    const/high16 v2, 0x41c80000    # 25.0f

    add-float v10, v5, v2

    const/high16 v11, 0x41900000    # 18.0f

    const v12, 0x43558000    # 213.5f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->sub()I

    move-result v13

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-direct/range {v6 .. v13}, Lcom/gen5w/launcher/render/ObdPage$Card;->name(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 1586
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->bold:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1587
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x41b80000    # 23.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1588
    const/4 v2, 0x2

    aget-object v2, v14, v2

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/4 v7, 0x2

    aget-object v7, v14, v7

    const/4 v8, 0x1

    const v9, 0x43578000    # 215.5f

    const/4 v10, 0x0

    invoke-virtual {v6, v7, v8, v9, v10}, Landroid/graphics/Paint;->breakText(Ljava/lang/String;ZF[F)I

    move-result v6

    invoke-virtual {v2, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    const/high16 v2, 0x41900000    # 18.0f

    add-float v9, v4, v2

    const/high16 v2, 0x42500000    # 52.0f

    add-float v10, v5, v2

    const/high16 v11, 0x41b80000    # 23.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v12

    const/4 v13, 0x1

    sget-object v14, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-direct/range {v6 .. v14}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1589
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1590
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    move/from16 v0, v16

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1591
    const/high16 v2, 0x41b80000    # 23.0f

    add-float/2addr v2, v4

    const/high16 v3, 0x428a0000    # 69.0f

    add-float/2addr v3, v5

    const/high16 v6, 0x40a00000    # 5.0f

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1592
    if-eqz v19, :cond_57c

    const-string v2, "\ud655\uc778 \ud544\uc694"

    move-object v8, v2

    :goto_429
    const/high16 v2, 0x420c0000    # 35.0f

    add-float v9, v4, v2

    const/high16 v2, 0x42960000    # 75.0f

    add-float v6, v5, v2

    const/high16 v7, 0x41880000    # 17.0f

    sget-object v10, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object v4, v8

    move v5, v9

    move/from16 v8, v16

    move/from16 v9, v19

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1573
    add-int/lit8 v2, v15, 0x1

    move v15, v2

    goto/16 :goto_308

    .line 1558
    :cond_447
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->groups:[Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$4200()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_588

    .line 1559
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->groups:[Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$4200()[Ljava/lang/String;

    move-result-object v2

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->group:I
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$4400()I

    move-result v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/gen5w/launcher/render/ObdPage$Card;->tabs(Landroid/graphics/Canvas;[Ljava/lang/String;I[I)V

    .line 1560
    const/high16 v2, 0x43810000    # 258.0f

    const/high16 v3, 0x43300000    # 176.0f

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->groups:[Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$4200()[Ljava/lang/String;

    move-result-object v4

    array-length v4, v4

    int-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/high16 v3, 0x41600000    # 14.0f

    add-float v5, v2, v3

    .line 1562
    :goto_46e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\uc815\uc0c1 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x0

    aget v3, v11, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v6, 0x42340000    # 45.0f

    const/high16 v7, 0x41a00000    # 20.0f

    const v2, -0xb52180

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v8

    const/4 v9, 0x1

    sget-object v10, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    move-result v2

    const/high16 v3, 0x41900000    # 18.0f

    add-float v5, v2, v3

    .line 1563
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ud655\uc778 \ud544\uc694 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x1

    aget v3, v11, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v6, 0x42340000    # 45.0f

    const/high16 v7, 0x41a00000    # 20.0f

    const/4 v2, 0x1

    aget v2, v11, v2

    if-lez v2, :cond_519

    const v2, -0x46dc4

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v8

    :goto_4c8
    const/4 v9, 0x1

    sget-object v10, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    move-result v2

    const/high16 v3, 0x41900000    # 18.0f

    add-float v5, v2, v3

    .line 1564
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ucc38\uace0 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x2

    aget v3, v11, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v6, 0x42340000    # 45.0f

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->sub()I

    move-result v8

    const/4 v9, 0x1

    sget-object v10, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    move-result v2

    const/high16 v3, 0x41c00000    # 24.0f

    add-float/2addr v3, v2

    .line 1565
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->groups:[Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$4200()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    const/4 v4, 0x1

    if-le v2, v4, :cond_51e

    const-string v2, "\ub204\ub974\uba74 \uae30\uc900\uc774 \ub098\uc640\uc694"

    :goto_50d
    const v4, 0x44b74000    # 1466.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/gen5w/launcher/render/ObdPage$Card;->clip(Landroid/graphics/Canvas;Ljava/lang/String;FF)V

    goto/16 :goto_2b1

    .line 1563
    :cond_519
    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->sub()I

    move-result v8

    goto :goto_4c8

    .line 1565
    :cond_51e
    const-string v2, "\ud56d\ubaa9\uc744 \ub204\ub974\uba74 \uae30\uc900\uc774 \ub098\uc640\uc694. \uc77c\ubc18\uc801\uc778 \uae30\uc900\uc774\ub77c \ucc38\uace0\uc6a9\uc774\uc5d0\uc694."

    goto :goto_50d

    .line 1569
    :cond_521
    const v9, -0x1ab7b3

    goto/16 :goto_2d1

    :cond_526
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_531

    const v9, 0xe0f172a

    goto/16 :goto_2d1

    :cond_531
    const v9, 0x13ffffff

    goto/16 :goto_2d1

    .line 1570
    :cond_536
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_541

    const v8, -0x72685e

    goto/16 :goto_2e3

    :cond_541
    const v8, -0x83786c

    goto/16 :goto_2e3

    .line 1571
    :cond_546
    const-string v4, "\uc9c0\uae08\uc740 \uc9c0\uc6b8 \uace0\uc7a5\ucf54\ub4dc\uac00 \uc5c6\uc5b4\uc694."

    goto/16 :goto_2f1

    .line 1576
    :cond_54a
    if-eqz v20, :cond_559

    const v2, -0xb52180

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v2

    move/from16 v16, v2

    goto/16 :goto_336

    :cond_559
    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->sub()I

    move-result v2

    move/from16 v16, v2

    goto/16 :goto_336

    .line 1578
    :cond_561
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_56c

    const v9, 0xe0f172a

    goto/16 :goto_367

    :cond_56c
    const v9, 0x13ffffff

    goto/16 :goto_367

    .line 1582
    :cond_571
    const v2, -0xc74208

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v2

    goto/16 :goto_38e

    .line 1592
    :cond_57c
    if-eqz v20, :cond_583

    const-string v2, "\uc815\uc0c1"

    move-object v8, v2

    goto/16 :goto_429

    :cond_583
    const-string v2, "\ucc38\uace0"

    move-object v8, v2

    goto/16 :goto_429

    :cond_588
    move v5, v12

    goto/16 :goto_46e

    :cond_58b
    move v11, v3

    goto/16 :goto_dd
.end method

.method private choices(Landroid/graphics/Canvas;Ljava/util/Map;)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 1473
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->choosing:I
    invoke-static {v2}, Lcom/gen5w/launcher/render/ObdPage;->access$700(Lcom/gen5w/launcher/render/ObdPage;)I

    move-result v2

    if-gez v2, :cond_1a5

    const-string v2, "none"

    invoke-static {v2}, Lcom/gen5w/launcher/render/ObdPage;->item(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    move-object v15, v2

    .line 1474
    :goto_11
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->choosing:I
    invoke-static {v2}, Lcom/gen5w/launcher/render/ObdPage;->access$700(Lcom/gen5w/launcher/render/ObdPage;)I

    move-result v2

    if-gez v2, :cond_1be

    const-string v4, "\ucc28\uac00 \uc8fc\ub294 \ubaa8\ub4e0 \uac12"

    :goto_1d
    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v6, 0x42380000    # 46.0f

    const/high16 v7, 0x41d00000    # 26.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v8

    const/4 v9, 0x1

    sget-object v10, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1475
    sget-object v2, Lcom/gen5w/launcher/render/ObdPage;->PARTS:[Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->leaf:I
    invoke-static {v3}, Lcom/gen5w/launcher/render/ObdPage;->access$3700(Lcom/gen5w/launcher/render/ObdPage;)I

    move-result v3

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/gen5w/launcher/render/ObdPage$Card;->tabs(Landroid/graphics/Canvas;[Ljava/lang/String;I[I)V

    .line 1476
    const/high16 v2, 0x43810000    # 258.0f

    const/high16 v3, 0x43300000    # 176.0f

    sget-object v4, Lcom/gen5w/launcher/render/ObdPage;->PARTS:[Ljava/lang/String;

    array-length v4, v4

    int-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/high16 v3, 0x41600000    # 14.0f

    add-float v4, v2, v3

    .line 1477
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->choosing:I
    invoke-static {v2}, Lcom/gen5w/launcher/render/ObdPage;->access$700(Lcom/gen5w/launcher/render/ObdPage;)I

    move-result v2

    if-gez v2, :cond_1c2

    const-string v2, "\uace0\ub978 \ubb36\uc74c\uc744 \uba87 \ucd08\ub9c8\ub2e4 \ub2e4\uc2dc \uc77d\uc5b4\uc694"

    :goto_5d
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->choosing:I
    invoke-static {v3}, Lcom/gen5w/launcher/render/ObdPage;->access$700(Lcom/gen5w/launcher/render/ObdPage;)I

    move-result v3

    if-gez v3, :cond_1da

    const v3, 0x44cf8000    # 1660.0f

    :goto_6a
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v2, v4, v3}, Lcom/gen5w/launcher/render/ObdPage$Card;->clip(Landroid/graphics/Canvas;Ljava/lang/String;FF)V

    .line 1478
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->choosing:I
    invoke-static {v2}, Lcom/gen5w/launcher/render/ObdPage;->access$700(Lcom/gen5w/launcher/render/ObdPage;)I

    move-result v2

    if-ltz v2, :cond_e1

    .line 1479
    const v4, 0x44a3c000    # 1310.0f

    const/high16 v5, 0x41500000    # 13.0f

    const v6, 0x44b38000    # 1436.0f

    const/high16 v7, 0x426c0000    # 59.0f

    const/high16 v8, 0x41b80000    # 23.0f

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_1df

    const v9, 0x140f172a

    :goto_90
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v9}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1480
    const-string v4, "\ube44\uc6b0\uae30"

    const v5, 0x44aba000    # 1373.0f

    const/high16 v6, 0x422c0000    # 43.0f

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v8

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1481
    const v4, 0x44b54000    # 1450.0f

    const/high16 v5, 0x41500000    # 13.0f

    const v6, 0x44cf8000    # 1660.0f

    const/high16 v7, 0x426c0000    # 59.0f

    const/high16 v8, 0x41b80000    # 23.0f

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_1e4

    const v9, 0x140f172a

    :goto_c3
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v9}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1482
    const-string v4, "\ucc98\uc74c \ubc30\uce58\ub85c"

    const v5, 0x44c26000    # 1555.0f

    const/high16 v6, 0x422c0000    # 43.0f

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v8

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1484
    :cond_e1
    const v4, 0x44d18000    # 1676.0f

    const/high16 v5, 0x41500000    # 13.0f

    const v6, 0x44e2c000    # 1814.0f

    const/high16 v7, 0x426c0000    # 59.0f

    const/high16 v8, 0x41b80000    # 23.0f

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_1e9

    const v9, 0x140f172a

    :goto_f6
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v9}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1485
    const-string v4, "\ub2eb\uae30"

    const v5, 0x44da2000    # 1745.0f

    const/high16 v6, 0x422c0000    # 43.0f

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v8

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1486
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->leaf:I
    invoke-static {v2}, Lcom/gen5w/launcher/render/ObdPage;->access$3700(Lcom/gen5w/launcher/render/ObdPage;)I

    move-result v2

    invoke-static {v2}, Lcom/gen5w/launcher/render/ObdPage;->part(I)Ljava/util/List;

    move-result-object v17

    .line 1487
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v2, "k.no"

    move-object/from16 v0, p2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    .line 1488
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_146
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v2

    move/from16 v0, v16

    if-ge v0, v2, :cond_36c

    .line 1489
    move-object/from16 v0, v17

    move/from16 v1, v16

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, [Ljava/lang/String;

    .line 1490
    const/high16 v2, 0x41d00000    # 26.0f

    rem-int/lit8 v3, v16, 0x7

    int-to-float v3, v3

    const v4, 0x4380c000    # 257.5f

    mul-float/2addr v3, v4

    add-float v4, v2, v3

    const/high16 v2, 0x42900000    # 72.0f

    div-int/lit8 v3, v16, 0x7

    int-to-float v3, v3

    const/high16 v5, 0x429e0000    # 79.0f

    mul-float/2addr v3, v5

    add-float v5, v2, v3

    .line 1491
    const/4 v2, 0x0

    aget-object v2, v14, v2

    const/4 v3, 0x0

    aget-object v3, v15, v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const/4 v6, 0x0

    .line 1492
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->slots:[Ljava/lang/String;
    invoke-static {v2}, Lcom/gen5w/launcher/render/ObdPage;->access$3600(Lcom/gen5w/launcher/render/ObdPage;)[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    const/4 v2, 0x0

    move v3, v2

    move v12, v6

    :goto_185
    if-ge v3, v8, :cond_1f0

    aget-object v2, v7, v3

    const/4 v6, 0x0

    aget-object v6, v14, v6

    const-string v9, "none"

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1ee

    const/4 v6, 0x0

    aget-object v6, v14, v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1ee

    const/4 v2, 0x1

    :goto_19e
    or-int v6, v12, v2

    add-int/lit8 v2, v3, 0x1

    move v3, v2

    move v12, v6

    goto :goto_185

    .line 1473
    :cond_1a5
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->slots:[Ljava/lang/String;
    invoke-static {v2}, Lcom/gen5w/launcher/render/ObdPage;->access$3600(Lcom/gen5w/launcher/render/ObdPage;)[Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->choosing:I
    invoke-static {v3}, Lcom/gen5w/launcher/render/ObdPage;->access$700(Lcom/gen5w/launcher/render/ObdPage;)I

    move-result v3

    aget-object v2, v2, v3

    invoke-static {v2}, Lcom/gen5w/launcher/render/ObdPage;->item(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    move-object v15, v2

    goto/16 :goto_11

    .line 1474
    :cond_1be
    const-string v4, "\ud45c\uc2dc\ud560 \ud56d\ubaa9 \uc120\ud0dd"

    goto/16 :goto_1d

    .line 1477
    :cond_1c2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\uc9c0\uae08: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x1

    aget-object v3, v15, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_5d

    :cond_1da
    const v3, 0x44a14000    # 1290.0f

    goto/16 :goto_6a

    .line 1479
    :cond_1df
    const v9, 0x1cffffff

    goto/16 :goto_90

    .line 1481
    :cond_1e4
    const v9, 0x1cffffff

    goto/16 :goto_c3

    .line 1484
    :cond_1e9
    const v9, 0x1cffffff

    goto/16 :goto_f6

    .line 1492
    :cond_1ee
    const/4 v2, 0x0

    goto :goto_19e

    .line 1493
    :cond_1f0
    const v2, 0x4381c000    # 259.5f

    add-float/2addr v2, v4

    const/high16 v3, 0x41600000    # 14.0f

    sub-float v6, v2, v3

    const/high16 v2, 0x429e0000    # 79.0f

    add-float/2addr v2, v5

    const/high16 v3, 0x41200000    # 10.0f

    sub-float v7, v2, v3

    const/high16 v8, 0x41900000    # 18.0f

    if-eqz v10, :cond_2ff

    const v2, -0xc74208

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v2

    const v3, 0xffffff

    and-int/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    or-int v9, v2, v3

    :goto_214
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v9}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1494
    if-eqz v10, :cond_250

    .line 1495
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1496
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1497
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const v3, -0xc74208

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1498
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->r:Landroid/graphics/RectF;

    const/high16 v3, 0x41900000    # 18.0f

    const/high16 v6, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1500
    :cond_250
    if-eqz v12, :cond_280

    .line 1501
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1502
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const v3, -0xc74208

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1503
    const v2, 0x4381c000    # 259.5f

    add-float/2addr v2, v4

    const/high16 v3, 0x42080000    # 34.0f

    sub-float/2addr v2, v3

    const/high16 v3, 0x41a80000    # 21.0f

    add-float/2addr v3, v5

    const/high16 v6, 0x40a00000    # 5.0f

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1505
    :cond_280
    const/4 v2, 0x1

    aget-object v8, v14, v2

    const/high16 v2, 0x41900000    # 18.0f

    add-float v9, v4, v2

    const/high16 v2, 0x41d80000    # 27.0f

    add-float v10, v5, v2

    const/high16 v11, 0x41980000    # 19.0f

    if-eqz v12, :cond_30f

    const v12, 0x43458000    # 197.5f

    :goto_292
    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v13

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-direct/range {v6 .. v13}, Lcom/gen5w/launcher/render/ObdPage$Card;->name(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 1506
    const/4 v2, 0x0

    aget-object v2, v14, v2

    move-object/from16 v0, p2

    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/ObdPage;->value(Ljava/util/Map;Ljava/lang/String;)D

    move-result-wide v2

    move-object/from16 v0, p2

    invoke-static {v0, v14, v2, v3}, Lcom/gen5w/launcher/render/ObdPage;->written(Ljava/util/Map;[Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v2

    .line 1507
    const-string v3, "--"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 1508
    if-eqz v3, :cond_317

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/4 v7, 0x0

    aget-object v7, v14, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v0, v18

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_317

    const-string v11, "\uc774 \ucc28\ub294 \uc8fc\uc9c0 \uc54a\uc74c"

    const/high16 v2, 0x41900000    # 18.0f

    add-float v12, v4, v2

    const/high16 v2, 0x425c0000    # 55.0f

    add-float v6, v5, v2

    const/high16 v7, 0x41900000    # 18.0f

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_313

    const v8, -0x94897d

    :goto_2ed
    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object v4, v11

    move v5, v12

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1488
    :goto_2f9
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto/16 :goto_146

    .line 1493
    :cond_2ff
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_30a

    const v9, 0xe0f172a

    goto/16 :goto_214

    :cond_30a
    const v9, 0x13ffffff

    goto/16 :goto_214

    .line 1505
    :cond_30f
    const v12, 0x43558000    # 213.5f

    goto :goto_292

    .line 1508
    :cond_313
    const v8, -0x63584d

    goto :goto_2ed

    .line 1509
    :cond_317
    if-nez v3, :cond_31f

    invoke-static {v2}, Lcom/gen5w/launcher/render/ObdPage;->isDigit(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_342

    :cond_31f
    move-object v11, v2

    :goto_320
    const/high16 v2, 0x41900000    # 18.0f

    add-float v12, v4, v2

    const/high16 v2, 0x42600000    # 56.0f

    add-float v6, v5, v2

    const/high16 v7, 0x41b00000    # 22.0f

    if-eqz v3, :cond_362

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_35e

    const v8, -0x94897d

    :goto_335
    const/4 v9, 0x1

    sget-object v10, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object v4, v11

    move v5, v12

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    goto :goto_2f9

    :cond_342
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v6, 0x2

    aget-object v6, v14, v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v11, v2

    goto :goto_320

    :cond_35e
    const v8, -0x63584d

    goto :goto_335

    :cond_362
    const v2, -0xc74208

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v8

    goto :goto_335

    .line 1511
    :cond_36c
    return-void
.end method

.method private clip(Landroid/graphics/Canvas;Ljava/lang/String;FF)V
    .registers 14

    .prologue
    const/4 v7, 0x0

    const/high16 v5, 0x41a00000    # 20.0f

    .line 1466
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->plain:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1467
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1468
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/4 v1, 0x1

    const/4 v2, 0x0

    sub-float v3, p4, p3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, p2, v1, v2, v3}, Landroid/graphics/Paint;->breakText(Ljava/lang/String;ZF[F)I

    move-result v0

    invoke-virtual {p2, v7, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/high16 v4, 0x42340000    # 45.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->sub()I

    move-result v6

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object v0, p0

    move-object v1, p1

    move v3, p3

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1469
    return-void
.end method

.method private drive(Landroid/graphics/Canvas;Ljava/util/Map;)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 1703
    invoke-static/range {p2 .. p2}, Lcom/gen5w/launcher/render/ObdPage;->rear(Ljava/util/Map;)D

    move-result-wide v2

    .line 1704
    cmpl-double v4, v2, v2

    if-eqz v4, :cond_65

    :cond_8
    :goto_8
    move-object/from16 v0, p0

    iput-wide v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->share:D

    .line 1705
    const/4 v2, 0x0

    move v14, v2

    :goto_e
    const/4 v2, 0x4

    if-ge v14, v2, :cond_d4

    .line 1706
    rem-int/lit8 v2, v14, 0x2

    if-nez v2, :cond_82

    const/4 v2, 0x1

    move v13, v2

    .line 1707
    :goto_17
    if-eqz v13, :cond_85

    const/high16 v4, 0x43000000    # 128.0f

    :goto_1b
    const/4 v2, 0x2

    if-ge v14, v2, :cond_88

    const/high16 v2, 0x42d80000    # 108.0f

    move v12, v2

    .line 1708
    :goto_21
    const/4 v2, 0x2

    if-ge v14, v2, :cond_8c

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    move-object/from16 v0, p0

    iget-wide v6, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->share:D

    sub-double/2addr v2, v6

    :goto_2b
    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double v16, v2, v6

    .line 1709
    invoke-static/range {v16 .. v17}, Lcom/gen5w/launcher/render/ObdPage;->blocks(D)I

    move-result v15

    const/4 v2, 0x2

    if-ge v14, v2, :cond_91

    const v2, -0xc74208

    :goto_39
    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v10

    .line 1710
    const/4 v2, 0x0

    move v11, v2

    :goto_41
    const/16 v2, 0xa

    if-ge v11, v2, :cond_a3

    .line 1711
    rsub-int/lit8 v2, v11, 0x9

    int-to-float v2, v2

    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v2, v3

    add-float v5, v12, v2

    .line 1712
    const/high16 v2, 0x42400000    # 48.0f

    add-float v6, v4, v2

    const/high16 v2, 0x41200000    # 10.0f

    add-float v7, v5, v2

    const/high16 v8, 0x40600000    # 3.5f

    if-ge v11, v15, :cond_95

    move v9, v10

    :goto_5a
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v9}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1710
    add-int/lit8 v2, v11, 0x1

    move v11, v2

    goto :goto_41

    .line 1704
    :cond_65
    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->share:D

    move-object/from16 v0, p0

    iget-wide v6, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->share:D

    cmpl-double v4, v4, v6

    if-nez v4, :cond_8

    move-object/from16 v0, p0

    iget-wide v4, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->share:D

    move-object/from16 v0, p0

    iget-wide v6, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->share:D

    sub-double/2addr v2, v6

    const-wide v6, 0x3fe3333333333333L    # 0.6

    mul-double/2addr v2, v6

    add-double/2addr v2, v4

    goto :goto_8

    .line 1706
    :cond_82
    const/4 v2, 0x0

    move v13, v2

    goto :goto_17

    .line 1707
    :cond_85
    const/high16 v4, 0x43cf0000    # 414.0f

    goto :goto_1b

    :cond_88
    const/high16 v2, 0x43970000    # 302.0f

    move v12, v2

    goto :goto_21

    .line 1708
    :cond_8c
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->share:D

    goto :goto_2b

    .line 1709
    :cond_91
    const v2, -0xb52180

    goto :goto_39

    .line 1712
    :cond_95
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_9f

    const v9, 0x1c1e252d

    goto :goto_5a

    :cond_9f
    const v9, 0x24ffffff

    goto :goto_5a

    .line 1714
    :cond_a3
    cmpl-double v2, v16, v16

    if-eqz v2, :cond_c7

    const-string v4, "--"

    :goto_a9
    const-string v5, "%"

    if-eqz v13, :cond_d1

    const/high16 v6, 0x42940000    # 74.0f

    :goto_af
    const/high16 v2, 0x42a80000    # 84.0f

    add-float v7, v12, v2

    const/high16 v8, 0x42280000    # 42.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v9

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->value(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 1705
    add-int/lit8 v2, v14, 0x1

    move v14, v2

    goto/16 :goto_e

    .line 1714
    :cond_c7
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double v2, v2, v16

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Lcom/gen5w/launcher/render/ObdPage;->text(DI)Ljava/lang/String;

    move-result-object v4

    goto :goto_a9

    :cond_d1
    const/high16 v6, 0x44010000    # 516.0f

    goto :goto_af

    .line 1716
    :cond_d4
    return-void
.end method

.method private edge(Landroid/graphics/Canvas;)V
    .registers 11

    .prologue
    const/high16 v8, 0x41600000    # 14.0f

    const/high16 v7, 0x40000000    # 2.0f

    const/high16 v6, 0x40800000    # 4.0f

    const/high16 v5, 0x3f800000    # 1.0f

    .line 1679
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v0, :cond_47

    const v0, -0x1595f6

    .line 1680
    :goto_f
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1681
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1682
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1683
    const/4 v1, 0x0

    move v2, v1

    :goto_23
    const/16 v1, 0xe

    if-ge v2, v1, :cond_4e

    int-to-float v1, v2

    mul-float/2addr v1, v7

    add-float v3, v5, v1

    iget-boolean v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v1, :cond_4a

    const v1, 0x3e99999a    # 0.3f

    :goto_32
    int-to-float v4, v2

    div-float/2addr v4, v8

    sub-float v4, v5, v4

    mul-float/2addr v1, v4

    int-to-float v4, v2

    div-float/2addr v4, v8

    sub-float v4, v5, v4

    mul-float/2addr v1, v4

    invoke-direct {p0, v0, v1}, Lcom/gen5w/launcher/render/ObdPage$Card;->glow(IF)I

    move-result v1

    invoke-direct {p0, p1, v3, v1}, Lcom/gen5w/launcher/render/ObdPage$Card;->ring(Landroid/graphics/Canvas;FI)V

    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_23

    .line 1679
    :cond_47
    const/16 v0, -0x75e2

    goto :goto_f

    .line 1683
    :cond_4a
    const v1, 0x3eeb851f    # 0.46f

    goto :goto_32

    .line 1684
    :cond_4e
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1685
    invoke-direct {p0, p1, v6, v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ring(Landroid/graphics/Canvas;FI)V

    .line 1686
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-nez v0, :cond_68

    .line 1687
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const v1, 0x3fcccccd    # 1.6f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1688
    const v0, -0x26001c3e

    invoke-direct {p0, p1, v6, v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ring(Landroid/graphics/Canvas;FI)V

    .line 1690
    :cond_68
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1691
    return-void
.end method

.method private fill(Landroid/graphics/Canvas;FFFFFI)V
    .registers 10

    .prologue
    .line 1352
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1353
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1354
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p7}, Landroid/graphics/Paint;->setColor(I)V

    .line 1355
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->r:Landroid/graphics/RectF;

    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1356
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p6, p6, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1357
    return-void
.end method

.method private gears(Landroid/graphics/Canvas;Ljava/util/Map;)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 1723
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 1724
    move-object/from16 v0, p2

    invoke-static {v0, v4, v5}, Lcom/gen5w/launcher/render/ObdPage;->gear(Ljava/util/Map;J)I

    move-result v16

    .line 1725
    move-object/from16 v0, p0

    iget v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->lit:I

    move/from16 v0, v16

    if-eq v0, v2, :cond_25

    .line 1726
    move-object/from16 v0, p0

    iget v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->lit:I

    const/4 v3, -0x2

    if-ne v2, v3, :cond_76

    const-wide/16 v2, 0x0

    :goto_1b
    move-object/from16 v0, p0

    iput-wide v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->litAt:J

    .line 1727
    move/from16 v0, v16

    move-object/from16 v1, p0

    iput v0, v1, Lcom/gen5w/launcher/render/ObdPage$Card;->lit:I

    .line 1729
    :cond_25
    const/high16 v2, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget-wide v6, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->litAt:J

    sub-long/2addr v4, v6

    long-to-float v3, v4

    const/high16 v4, 0x43200000    # 160.0f

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v17

    const v2, 0x3f266666    # 0.65f

    const v3, 0x3eb33333    # 0.35f

    mul-float v3, v3, v17

    add-float v14, v2, v3

    .line 1730
    const/4 v2, 0x0

    move v15, v2

    :goto_40
    const/4 v2, 0x4

    if-ge v15, v2, :cond_1c4

    .line 1731
    const v2, 0x43938000    # 295.0f

    int-to-float v3, v15

    const/high16 v4, 0x3fc00000    # 1.5f

    sub-float/2addr v3, v4

    const/high16 v4, 0x42d00000    # 104.0f

    mul-float/2addr v3, v4

    add-float v5, v2, v3

    .line 1732
    const-string v2, "PRND"

    add-int/lit8 v3, v15, 0x1

    invoke-virtual {v2, v15, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 1733
    move/from16 v0, v16

    if-eq v15, v0, :cond_7c

    .line 1734
    const/high16 v6, 0x42840000    # 66.0f

    const/high16 v7, 0x42280000    # 42.0f

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_78

    const v8, 0x661e252d

    :goto_68
    const/4 v9, 0x1

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1730
    :goto_72
    add-int/lit8 v2, v15, 0x1

    move v15, v2

    goto :goto_40

    :cond_76
    move-wide v2, v4

    .line 1726
    goto :goto_1b

    .line 1734
    :cond_78
    const v8, 0x59f8fafc

    goto :goto_68

    .line 1737
    :cond_7c
    const/4 v2, 0x1

    if-ne v15, v2, :cond_178

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_172

    const v2, -0x23d9da

    move v13, v2

    .line 1738
    :goto_89
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1739
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/high16 v3, -0x1000000

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1740
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/RadialGradient;

    const/high16 v8, 0x42480000    # 50.0f

    const/high16 v9, 0x42380000    # 46.0f

    const/4 v2, 0x3

    new-array v10, v2, [I

    const/4 v7, 0x0

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_1b3

    const v2, 0x3e0f5c29    # 0.14f

    :goto_b2
    mul-float/2addr v2, v14

    move-object/from16 v0, p0

    invoke-direct {v0, v13, v2}, Lcom/gen5w/launcher/render/ObdPage$Card;->glow(IF)I

    move-result v2

    aput v2, v10, v7

    const/4 v7, 0x1

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_1b8

    const v2, 0x3d4ccccd    # 0.05f

    :goto_c5
    mul-float/2addr v2, v14

    move-object/from16 v0, p0

    invoke-direct {v0, v13, v2}, Lcom/gen5w/launcher/render/ObdPage$Card;->glow(IF)I

    move-result v2

    aput v2, v10, v7

    const/4 v2, 0x2

    const/4 v7, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v13, v7}, Lcom/gen5w/launcher/render/ObdPage$Card;->glow(IF)I

    move-result v7

    aput v7, v10, v2

    const/4 v2, 0x3

    new-array v11, v2, [F

    fill-array-data v11, :array_1d2

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v7, v5

    invoke-direct/range {v6 .. v12}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1741
    const/high16 v2, 0x42480000    # 50.0f

    const/high16 v3, 0x42380000    # 46.0f

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v5, v2, v3, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1742
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1743
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_1bd

    const/high16 v2, 0x40e00000    # 7.0f

    :goto_108
    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v3, :cond_1c1

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v3, v14

    :goto_114
    move-object/from16 v0, p0

    invoke-direct {v0, v13, v3}, Lcom/gen5w/launcher/render/ObdPage$Card;->glow(IF)I

    move-result v3

    invoke-virtual {v6, v2, v7, v8, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1744
    const/high16 v6, 0x428a0000    # 69.0f

    const/high16 v7, 0x42500000    # 52.0f

    const v2, 0x3eb33333    # 0.35f

    const v3, 0x3f266666    # 0.65f

    mul-float/2addr v3, v14

    add-float/2addr v2, v3

    move-object/from16 v0, p0

    invoke-direct {v0, v13, v2}, Lcom/gen5w/launcher/render/ObdPage$Card;->glow(IF)I

    move-result v8

    const/4 v9, 0x1

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1745
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-nez v2, :cond_169

    .line 1746
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x40e00000    # 7.0f

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v13, v14}, Lcom/gen5w/launcher/render/ObdPage$Card;->glow(IF)I

    move-result v8

    invoke-virtual {v2, v3, v6, v7, v8}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1747
    const/high16 v6, 0x428a0000    # 69.0f

    const/high16 v7, 0x42500000    # 52.0f

    const/4 v2, -0x1

    const v3, 0x3f51eb85    # 0.82f

    mul-float/2addr v3, v14

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v3}, Lcom/gen5w/launcher/render/ObdPage$Card;->glow(IF)I

    move-result v8

    const/4 v9, 0x1

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1749
    :cond_169
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->clearShadowLayer()V

    goto/16 :goto_72

    .line 1737
    :cond_172
    const v2, -0xb2a2

    move v13, v2

    goto/16 :goto_89

    :cond_178
    const/4 v2, 0x2

    if-ne v15, v2, :cond_18c

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_187

    const v2, -0x3da8f4

    move v13, v2

    goto/16 :goto_89

    :cond_187
    const/16 v2, -0x4fe0

    move v13, v2

    goto/16 :goto_89

    :cond_18c
    const/4 v2, 0x3

    if-ne v15, v2, :cond_1a1

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_19b

    const v2, -0xf470b3

    move v13, v2

    goto/16 :goto_89

    :cond_19b
    const v2, -0xd40066

    move v13, v2

    goto/16 :goto_89

    :cond_1a1
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_1ad

    const v2, -0xff8838

    move v13, v2

    goto/16 :goto_89

    :cond_1ad
    const v2, -0xd03701

    move v13, v2

    goto/16 :goto_89

    .line 1740
    :cond_1b3
    const v2, 0x3e851eb8    # 0.26f

    goto/16 :goto_b2

    :cond_1b8
    const v2, 0x3db851ec    # 0.09f

    goto/16 :goto_c5

    .line 1743
    :cond_1bd
    const/high16 v2, 0x41a00000    # 20.0f

    goto/16 :goto_108

    :cond_1c1
    move v3, v14

    goto/16 :goto_114

    .line 1751
    :cond_1c4
    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v2, v17, v2

    if-gez v2, :cond_1d1

    const-wide/16 v2, 0x10

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lcom/gen5w/launcher/render/ObdPage$Card;->postInvalidateDelayed(J)V

    .line 1752
    :cond_1d1
    return-void

    .line 1740
    :array_1d2
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private glow(IF)I
    .registers 7

    .prologue
    .line 1754
    const v0, 0xffffff

    and-int/2addr v0, p1

    const/high16 v1, 0x437f0000    # 255.0f

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, p2}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    return v0
.end method

.method private ink()I
    .registers 2

    .prologue
    .line 1311
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v0, :cond_8

    const v0, -0xe1dad3

    :goto_7
    return v0

    :cond_8
    const v0, -0x70504

    goto :goto_7
.end method

.method private meter(Landroid/graphics/Canvas;FLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFI)V
    .registers 20

    .prologue
    .line 1373
    const-string v1, "--"

    invoke-virtual {v1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    .line 1374
    const v4, 0x440c8000    # 562.0f

    .line 1375
    if-nez v10, :cond_2b

    .line 1376
    const/high16 v1, 0x42080000    # 34.0f

    add-float v5, p2, v1

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->sub()I

    move-result v7

    const/4 v8, 0x0

    sget-object v9, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p5

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1377
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p5

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    add-float/2addr v1, v2

    sub-float/2addr v4, v1

    .line 1379
    :cond_2b
    const/high16 v1, 0x42080000    # 34.0f

    add-float v5, p2, v1

    const/high16 v6, 0x42300000    # 44.0f

    if-eqz v10, :cond_6d

    iget-boolean v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v1, :cond_69

    const v7, -0x94897d

    :goto_3a
    const/4 v8, 0x1

    sget-object v9, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p4

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1380
    const/high16 v9, 0x41e00000    # 28.0f

    const/high16 v1, 0x41f00000    # 30.0f

    add-float v5, p2, v1

    const/high16 v6, 0x41a00000    # 20.0f

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, p4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    sub-float v1, v4, v1

    const/high16 v2, 0x42300000    # 44.0f

    sub-float v7, v1, v2

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->sub()I

    move-result v8

    move-object v1, p0

    move-object v2, p1

    move-object v3, p3

    move v4, v9

    invoke-direct/range {v1 .. v8}, Lcom/gen5w/launcher/render/ObdPage$Card;->name(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 1381
    if-nez v10, :cond_72

    cmpl-float v1, p6, p6

    if-eqz v1, :cond_72

    .line 1387
    :cond_68
    :goto_68
    return-void

    .line 1379
    :cond_69
    const v7, -0x63584d

    goto :goto_3a

    :cond_6d
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v7

    goto :goto_3a

    .line 1382
    :cond_72
    const/high16 v3, 0x41e00000    # 28.0f

    const/high16 v1, 0x42480000    # 50.0f

    add-float v4, p2, v1

    const v5, 0x440c8000    # 562.0f

    const/high16 v1, 0x42700000    # 60.0f

    add-float v6, p2, v1

    const/high16 v7, 0x40a00000    # 5.0f

    iget-boolean v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v1, :cond_e1

    const v8, 0x241e252d

    :goto_88
    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v8}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1383
    if-nez v10, :cond_68

    cmpl-float v1, p6, p6

    if-nez v1, :cond_68

    cmpl-float v1, p7, p7

    if-nez v1, :cond_68

    .line 1384
    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v0, p6

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 1385
    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    move/from16 v0, p7

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 1386
    sub-float v3, v2, v1

    const v4, 0x3b83126f    # 0.004f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_68

    const/high16 v3, 0x41e00000    # 28.0f

    const v4, 0x44058000    # 534.0f

    mul-float/2addr v4, v1

    add-float/2addr v3, v4

    const/high16 v4, 0x42480000    # 50.0f

    add-float/2addr v4, p2

    const/high16 v5, 0x41e00000    # 28.0f

    const v6, 0x44058000    # 534.0f

    const v7, 0x3ca3d70a    # 0.02f

    add-float/2addr v1, v7

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float/2addr v1, v6

    add-float/2addr v5, v1

    const/high16 v1, 0x42700000    # 60.0f

    add-float v6, p2, v1

    const/high16 v7, 0x40a00000    # 5.0f

    move-object v1, p0

    move-object v2, p1

    move/from16 v8, p8

    invoke-direct/range {v1 .. v8}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    goto :goto_68

    .line 1382
    :cond_e1
    const v8, 0x24ffffff

    goto :goto_88
.end method

.method private name(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V
    .registers 17

    .prologue
    .line 1329
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->plain:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1330
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1331
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    .line 1332
    cmpl-float v1, v0, p6

    if-lez v1, :cond_28

    mul-float v1, p5, p6

    div-float v5, v1, v0

    :goto_1a
    const/4 v7, 0x0

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move/from16 v6, p7

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1333
    return-void

    :cond_28
    move v5, p5

    .line 1332
    goto :goto_1a
.end method

.method private places(Landroid/graphics/Canvas;Ljava/util/Map;I)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .prologue
    .line 1416
    const/4 v2, 0x0

    move v12, v2

    :goto_2
    const/16 v2, 0x8

    if-ge v12, v2, :cond_112

    .line 1417
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->slots:[Ljava/lang/String;
    invoke-static {v2}, Lcom/gen5w/launcher/render/ObdPage;->access$3600(Lcom/gen5w/launcher/render/ObdPage;)[Ljava/lang/String;

    move-result-object v2

    add-int v3, p3, v12

    aget-object v2, v2, v3

    invoke-static {v2}, Lcom/gen5w/launcher/render/ObdPage;->item(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    .line 1418
    const/4 v2, 0x0

    aget-object v2, v13, v2

    const-string v3, "none"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 1416
    :goto_21
    add-int/lit8 v2, v12, 0x1

    move v12, v2

    goto :goto_2

    .line 1419
    :cond_25
    const/4 v2, 0x0

    aget-object v2, v13, v2

    move-object/from16 v0, p2

    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/ObdPage;->value(Ljava/util/Map;Ljava/lang/String;)D

    move-result-wide v14

    .line 1420
    move-object/from16 v0, p2

    invoke-static {v0, v13, v14, v15}, Lcom/gen5w/launcher/render/ObdPage;->written(Ljava/util/Map;[Ljava/lang/String;D)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/gen5w/launcher/render/ObdPage;->isDigit(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5a

    const/4 v2, 0x2

    aget-object v7, v13, v2

    .line 1421
    :goto_3d
    const/4 v2, 0x0

    aget-object v2, v13, v2

    invoke-static {v2, v14, v15}, Lcom/gen5w/launcher/render/ObdPage;->alarm(Ljava/lang/String;D)I

    move-result v3

    .line 1422
    const/4 v2, 0x1

    if-le v12, v2, :cond_64

    .line 1423
    add-int/lit8 v4, v12, -0x2

    const/4 v2, 0x1

    aget-object v5, v13, v2

    if-nez v3, :cond_5d

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v8

    :goto_52
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v8}, Lcom/gen5w/launcher/render/ObdPage$Card;->tile(Landroid/graphics/Canvas;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_21

    .line 1420
    :cond_5a
    const-string v7, ""

    goto :goto_3d

    .line 1423
    :cond_5d
    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v8

    goto :goto_52

    .line 1426
    :cond_64
    const/high16 v8, 0x7fc00000    # Float.NaN

    const/high16 v9, 0x7fc00000    # Float.NaN

    .line 1427
    const/4 v2, 0x5

    aget-object v2, v13, v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_a1

    .line 1428
    const/4 v2, 0x5

    aget-object v2, v13, v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    .line 1429
    const/4 v2, 0x6

    aget-object v2, v13, v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    .line 1430
    const/4 v2, 0x0

    aget-object v2, v13, v2

    const-string v8, "coolant"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8f

    const/4 v2, 0x0

    cmpl-float v2, v4, v2

    if-ltz v2, :cond_f7

    :cond_8f
    const/4 v2, 0x0

    :goto_90
    float-to-double v8, v4

    sub-double v8, v14, v8

    sub-float v4, v5, v4

    float-to-double v4, v4

    div-double v4, v8, v4

    double-to-float v4, v4

    .line 1431
    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 1432
    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 1434
    :cond_a1
    const/4 v2, 0x0

    aget-object v2, v13, v2

    const-string v4, "fuel"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_fc

    const-string v2, "fuelL"

    move-object/from16 v0, p2

    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/ObdPage;->value(Ljava/util/Map;Ljava/lang/String;)D

    move-result-wide v4

    move-wide v10, v4

    .line 1435
    :goto_b5
    const/high16 v2, 0x42680000    # 58.0f

    const/high16 v4, 0x42a20000    # 81.0f

    int-to-float v5, v12

    mul-float/2addr v4, v5

    add-float/2addr v4, v2

    cmpl-double v2, v10, v10

    if-nez v2, :cond_100

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x1

    aget-object v5, v13, v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "  "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v5, 0x0

    invoke-static {v10, v11, v5}, Lcom/gen5w/launcher/render/ObdPage;->text(DI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " L"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_e5
    if-eqz v3, :cond_104

    move v2, v3

    :goto_e8
    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v10

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->meter(Landroid/graphics/Canvas;FLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFI)V

    goto/16 :goto_21

    .line 1430
    :cond_f7
    neg-float v2, v4

    sub-float v8, v5, v4

    div-float/2addr v2, v8

    goto :goto_90

    .line 1434
    :cond_fc
    const-wide/high16 v4, 0x7ff8000000000000L    # Double.NaN

    move-wide v10, v4

    goto :goto_b5

    .line 1435
    :cond_100
    const/4 v2, 0x1

    aget-object v5, v13, v2

    goto :goto_e5

    :cond_104
    const-wide/16 v2, 0x0

    cmpg-double v2, v14, v2

    if-gez v2, :cond_10e

    const v2, -0x6b5c48

    goto :goto_e8

    :cond_10e
    const v2, -0xc74208

    goto :goto_e8

    .line 1437
    :cond_112
    return-void
.end method

.method private question(Landroid/graphics/Canvas;)V
    .registers 15

    .prologue
    .line 1598
    const/high16 v3, 0x44660000    # 920.0f

    .line 1599
    const-string v2, "\uace0\uc7a5\ucf54\ub4dc\ub97c \uc9c0\uc6b8\uae4c\uc694?"

    const/high16 v4, 0x42ec0000    # 118.0f

    const/high16 v5, 0x42100000    # 36.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v6

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1600
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1601
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->found:Ljava/util/List;
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$4300()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_21
    :goto_21
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_71

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const-string v1, "1"

    const/4 v5, 0x0

    aget-object v5, v0, v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    const/4 v1, 0x1

    aget-object v1, v0, v1

    const-string v5, "\uace0\uc7a5\ucf54\ub4dc"

    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4e

    const/4 v1, 0x1

    aget-object v1, v0, v1

    const-string v5, "\uc5d4\uc9c4 \uacbd\uace0\ub4f1"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    :cond_4e
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_6e

    const-string v1, "   \u00b7   "

    :goto_56
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v5, 0x1

    aget-object v5, v0, v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v5, 0x20

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v5, 0x2

    aget-object v0, v0, v5

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_21

    :cond_6e
    const-string v1, ""

    goto :goto_56

    .line 1602
    :cond_71
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->bold:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1603
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1604
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1605
    const/4 v1, 0x0

    iget-object v2, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/4 v4, 0x1

    const/high16 v5, 0x44d70000    # 1720.0f

    const/4 v6, 0x0

    invoke-virtual {v2, v0, v4, v5, v6}, Landroid/graphics/Paint;->breakText(Ljava/lang/String;ZF[F)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/high16 v4, 0x432c0000    # 172.0f

    const/high16 v5, 0x41c00000    # 24.0f

    const v0, -0x46dc4

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v6

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1606
    const/4 v0, 0x4

    new-array v10, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "\uc2dc\ub3d9\uc744 \ub048 \ub4a4, \ube0c\ub808\uc774\ud06c\ub97c \ubc1f\uc9c0 \uc54a\uace0 \uc2dc\ub3d9 \ubc84\ud2bc\uc744 \ub450 \ubc88 \ub20c\ub7ec \uc804\uc6d0\ub9cc \ucf20 \uc0c1\ud0dc\uc5d0\uc11c \ud574 \uc8fc\uc138\uc694."

    aput-object v1, v10, v0

    const/4 v0, 0x1

    const-string v1, "\uc9c0\uc6b0\uae30 \uc804\uc5d0 \ucf54\ub4dc\ub97c \uba3c\uc800 \uae30\ub85d\ud574 \ub46c\uc694. \uc5d4\uc9c4\uc774 \ub3cc\uac70\ub098 \ucc28\uac00 \uc6c0\uc9c1\uc774\uba74 \uc9c0\uc6b0\uc9c0 \uc54a\uc544\uc694."

    aput-object v1, v10, v0

    const/4 v0, 0x2

    const-string v1, "\uc9c0\uc6b0\uba74 \uacbd\uace0\ub4f1\uc774 \uaebc\uc9c0\uace0 \ubc30\ucd9c\uac00\uc2a4 \uc790\uac00\uc9c4\ub2e8\uc774 \ucc98\uc74c\ubd80\ud130 \ub2e4\uc2dc \uc2dc\uc791\ub3fc\uc694. \uace0\uc7a5\uc774 \uace0\uccd0\uc9c0\ub294 \uac83\uc740 \uc544\ub2c8\ub77c\uc11c, \uc6d0\uc778\uc774 \ub0a8\uc544 \uc788\uc73c\uba74 \ub2e4\uc2dc \uc0dd\uaca8\uc694."

    aput-object v1, v10, v0

    const/4 v0, 0x3

    const-string v1, "\uc5d4\uc9c4\u00b7\ubcc0\uc18d\uae30\u00b7\ud558\uc774\ube0c\ub9ac\ub4dc \ucabd \ucf54\ub4dc\ub9cc \uc9c0\uc6cc\uc694. \uc5d0\uc5b4\ubc31\u00b7\ube0c\ub808\uc774\ud06c \ucf54\ub4dc\uc640 \uc601\uad6c \ucf54\ub4dc\ub294 \uc9c0\uc6cc\uc9c0\uc9c0 \uc54a\uc544\uc694."

    aput-object v1, v10, v0

    .line 1610
    const/4 v0, 0x0

    move v9, v0

    :goto_be
    array-length v0, v10

    if-ge v9, v0, :cond_e8

    aget-object v2, v10, v9

    const/high16 v0, 0x436c0000    # 236.0f

    const/high16 v1, 0x42380000    # 46.0f

    int-to-float v4, v9

    mul-float/2addr v1, v4

    add-float v4, v0, v1

    const/high16 v5, 0x41b00000    # 22.0f

    if-nez v9, :cond_e1

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v6

    :goto_d3
    if-nez v9, :cond_e6

    const/4 v7, 0x1

    :goto_d6
    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    add-int/lit8 v0, v9, 0x1

    move v9, v0

    goto :goto_be

    :cond_e1
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->sub()I

    move-result v6

    goto :goto_d3

    :cond_e6
    const/4 v7, 0x0

    goto :goto_d6

    .line 1611
    :cond_e8
    const/high16 v0, 0x43a50000    # 330.0f

    sub-float v6, v3, v0

    const/high16 v7, 0x43e20000    # 452.0f

    const/high16 v0, 0x41200000    # 10.0f

    sub-float v8, v3, v0

    const v9, 0x44018000    # 518.0f

    const/high16 v10, 0x42040000    # 33.0f

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v0, :cond_147

    const v11, 0x1e0f172a

    :goto_fe
    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v4 .. v11}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1612
    const-string v6, "\ucde8\uc18c"

    const/high16 v0, 0x432a0000    # 170.0f

    sub-float v7, v3, v0

    const/high16 v8, 0x43f70000    # 494.0f

    const/high16 v9, 0x41c00000    # 24.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v10

    const/4 v11, 0x1

    sget-object v12, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v4 .. v12}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1613
    const/high16 v0, 0x41200000    # 10.0f

    add-float v6, v3, v0

    const/high16 v7, 0x43e20000    # 452.0f

    const/high16 v0, 0x43a50000    # 330.0f

    add-float v8, v3, v0

    const v9, 0x44018000    # 518.0f

    const/high16 v10, 0x42040000    # 33.0f

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v0, :cond_14b

    const v11, -0x23d9da

    :goto_12f
    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v4 .. v11}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1614
    const-string v2, "\uc9c0\uc6b0\uae30"

    const/high16 v0, 0x432a0000    # 170.0f

    add-float/2addr v3, v0

    const/high16 v4, 0x43f70000    # 494.0f

    const/high16 v5, 0x41c00000    # 24.0f

    const/4 v6, -0x1

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1615
    return-void

    .line 1611
    :cond_147
    const v11, 0x2cffffff

    goto :goto_fe

    .line 1613
    :cond_14b
    const v11, -0x1ab7b3

    goto :goto_12f
.end method

.method private ring(Landroid/graphics/Canvas;FI)V
    .registers 9

    .prologue
    const/high16 v4, 0x41e00000    # 28.0f

    const/high16 v3, 0x3f000000    # 0.5f

    .line 1694
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1695
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->r:Landroid/graphics/RectF;

    const v1, 0x44138000    # 590.0f

    sub-float/2addr v1, p2

    const v2, 0x440ac000    # 555.0f

    sub-float/2addr v2, p2

    invoke-virtual {v0, p2, p2, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1696
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->r:Landroid/graphics/RectF;

    mul-float v1, p2, v3

    sub-float v1, v4, v1

    mul-float v2, p2, v3

    sub-float v2, v4, v2

    iget-object v3, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1697
    return-void
.end method

.method private sub()I
    .registers 2

    .prologue
    .line 1312
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v0, :cond_8

    const v0, -0xb5a99e

    :goto_7
    return v0

    :cond_8
    const v0, -0x362e27

    goto :goto_7
.end method

.method private tabs(Landroid/graphics/Canvas;[Ljava/lang/String;I[I)V
    .registers 17

    .prologue
    .line 1450
    const/4 v0, 0x0

    move v9, v0

    :goto_2
    array-length v0, p2

    if-ge v9, v0, :cond_c3

    .line 1451
    const/high16 v0, 0x43810000    # 258.0f

    const/high16 v1, 0x43300000    # 176.0f

    int-to-float v2, v9

    mul-float/2addr v1, v2

    add-float v2, v0, v1

    .line 1452
    if-ne v9, p3, :cond_a4

    const/4 v0, 0x1

    move v11, v0

    :goto_11
    if-eqz p4, :cond_a8

    aget v0, p4, v9

    if-lez v0, :cond_a8

    const/4 v0, 0x1

    move v8, v0

    .line 1453
    :goto_19
    const/high16 v3, 0x41500000    # 13.0f

    const/high16 v0, 0x43300000    # 176.0f

    add-float/2addr v0, v2

    const/high16 v1, 0x41200000    # 10.0f

    sub-float v4, v0, v1

    const/high16 v5, 0x426c0000    # 59.0f

    const/high16 v6, 0x41b80000    # 23.0f

    if-eqz v11, :cond_ac

    const v0, -0xc74208

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v0

    const v1, 0xffffff

    and-int/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    or-int v7, v0, v1

    :goto_37
    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1454
    if-eqz v11, :cond_63

    .line 1455
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1456
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1457
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const v1, -0xc74208

    invoke-direct {p0, v1}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1458
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x41b80000    # 23.0f

    const/high16 v3, 0x41b80000    # 23.0f

    iget-object v4, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1460
    :cond_63
    if-eqz v8, :cond_b8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v1, p2, v9

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v1, p4, v9

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v10, v0

    .line 1461
    :goto_81
    const/high16 v0, 0x42a60000    # 83.0f

    add-float v3, v2, v0

    const/high16 v4, 0x422c0000    # 43.0f

    const/high16 v5, 0x41a00000    # 20.0f

    if-eqz v8, :cond_bc

    const v0, -0x46dc4

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v6

    :goto_92
    if-nez v11, :cond_96

    if-eqz v8, :cond_c1

    :cond_96
    const/4 v7, 0x1

    :goto_97
    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object v0, p0

    move-object v1, p1

    move-object v2, v10

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1450
    add-int/lit8 v0, v9, 0x1

    move v9, v0

    goto/16 :goto_2

    .line 1452
    :cond_a4
    const/4 v0, 0x0

    move v11, v0

    goto/16 :goto_11

    :cond_a8
    const/4 v0, 0x0

    move v8, v0

    goto/16 :goto_19

    .line 1453
    :cond_ac
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v0, :cond_b4

    const v7, 0x140f172a

    goto :goto_37

    :cond_b4
    const v7, 0x1cffffff

    goto :goto_37

    .line 1460
    :cond_b8
    aget-object v0, p2, v9

    move-object v10, v0

    goto :goto_81

    .line 1461
    :cond_bc
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v6

    goto :goto_92

    :cond_c1
    const/4 v7, 0x0

    goto :goto_97

    .line 1463
    :cond_c3
    return-void
.end method

.method private tile(Landroid/graphics/Canvas;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 19

    .prologue
    .line 1360
    const/high16 v0, 0x41900000    # 18.0f

    rem-int/lit8 v1, p2, 0x2

    int-to-float v1, v1

    const/high16 v2, 0x438e0000    # 284.0f

    mul-float/2addr v1, v2

    add-float v2, v0, v1

    const/high16 v0, 0x43600000    # 224.0f

    div-int/lit8 v1, p2, 0x2

    int-to-float v1, v1

    const/high16 v3, 0x42d40000    # 106.0f

    mul-float/2addr v1, v3

    add-float v3, v0, v1

    .line 1361
    const/high16 v0, 0x43870000    # 270.0f

    add-float v4, v2, v0

    const/high16 v0, 0x42bc0000    # 94.0f

    add-float v5, v3, v0

    const/high16 v6, 0x41a00000    # 20.0f

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v0, :cond_86

    const v7, 0xe0f172a

    :goto_25
    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1362
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1363
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1364
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v0, :cond_8a

    const v0, 0x140f172a

    :goto_41
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1365
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x3f000000    # 0.5f

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1, v4}, Landroid/graphics/RectF;->inset(FF)V

    .line 1366
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x41a00000    # 20.0f

    const/high16 v4, 0x41a00000    # 20.0f

    iget-object v5, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1367
    const/high16 v0, 0x41a00000    # 20.0f

    add-float v7, v2, v0

    const/high16 v0, 0x41f80000    # 31.0f

    add-float v8, v3, v0

    const/high16 v9, 0x41900000    # 18.0f

    const/high16 v10, 0x436c0000    # 236.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->sub()I

    move-result v11

    move-object v4, p0

    move-object v5, p1

    move-object v6, p3

    invoke-direct/range {v4 .. v11}, Lcom/gen5w/launcher/render/ObdPage$Card;->name(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 1368
    const/high16 v0, 0x41a00000    # 20.0f

    add-float v4, v2, v0

    const/high16 v0, 0x42940000    # 74.0f

    add-float v5, v3, v0

    const/high16 v6, 0x42180000    # 38.0f

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move/from16 v7, p6

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/ObdPage$Card;->value(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 1369
    return-void

    .line 1361
    :cond_86
    const v7, 0x13ffffff

    goto :goto_25

    .line 1364
    :cond_8a
    const v0, 0x16ffffff

    goto :goto_41
.end method

.method private title(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v2, 0x0

    .line 1440
    move v1, v2

    move v0, v2

    .line 1441
    :goto_3
    const/16 v3, 0x8

    if-ge v1, v3, :cond_2d

    .line 1442
    iget-object v3, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->slots:[Ljava/lang/String;
    invoke-static {v3}, Lcom/gen5w/launcher/render/ObdPage;->access$3600(Lcom/gen5w/launcher/render/ObdPage;)[Ljava/lang/String;

    move-result-object v3

    add-int v4, p1, v1

    aget-object v3, v3, v4

    invoke-static {v3}, Lcom/gen5w/launcher/render/ObdPage;->item(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 1443
    aget-object v4, v3, v2

    const-string v5, "none"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2a

    const/4 v4, 0x4

    aget-object v3, v3, v4

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2a

    add-int/lit8 v0, v0, 0x1

    .line 1441
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 1445
    :cond_2d
    const/4 v1, 0x3

    if-le v0, v1, :cond_32

    const-string p3, "\ucc28\ub7c9 \uc815\ubcf4"

    :cond_32
    return-object p3
.end method

.method private tone(I)I
    .registers 3

    .prologue
    .line 1313
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-nez v0, :cond_5

    :cond_4
    :goto_4
    return p1

    :cond_5
    const v0, -0xc74208

    if-ne p1, v0, :cond_e

    const p1, -0xfc965f

    goto :goto_4

    :cond_e
    const v0, -0x46dc4

    if-ne p1, v0, :cond_17

    const p1, -0x3dbef4

    goto :goto_4

    :cond_17
    const v0, -0xa5b2

    if-ne p1, v0, :cond_20

    const p1, -0x23d9da

    goto :goto_4

    :cond_20
    const v0, -0xb52180

    if-ne p1, v0, :cond_4

    const p1, -0xea7fc3

    goto :goto_4
.end method

.method private value(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V
    .registers 19

    .prologue
    .line 1337
    const-string v1, "--"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 1338
    if-eqz v1, :cond_90

    iget-boolean v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v1, :cond_8a

    const v1, -0x94897d

    :goto_f
    const-string p3, ""

    move v7, v1

    .line 1339
    :goto_12
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->bold:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1340
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    move/from16 v0, p6

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1341
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    .line 1342
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v0, p8

    if-ne v0, v1, :cond_8e

    .line 1343
    const/4 v1, 0x0

    .line 1344
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_53

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->plain:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x41a00000    # 20.0f

    const v4, 0x3ed70a3d    # 0.42f

    mul-float v4, v4, p6

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, p3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v3, 0x40a00000    # 5.0f

    add-float/2addr v1, v3

    .line 1345
    :cond_53
    add-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float v4, p4, v1

    .line 1347
    :goto_59
    const/4 v8, 0x1

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v5, p5

    move/from16 v6, p6

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    move-result v1

    .line 1348
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_89

    const/high16 v2, 0x40a00000    # 5.0f

    add-float v4, v1, v2

    const/high16 v1, 0x41a00000    # 20.0f

    const v2, 0x3ed70a3d    # 0.42f

    mul-float v2, v2, p6

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->sub()I

    move-result v7

    const/4 v8, 0x0

    sget-object v9, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p3

    move v5, p5

    invoke-direct/range {v1 .. v9}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1349
    :cond_89
    return-void

    .line 1338
    :cond_8a
    const v1, -0x63584d

    goto :goto_f

    :cond_8e
    move v4, p4

    goto :goto_59

    :cond_90
    move/from16 v7, p7

    goto :goto_12
.end method

.method private warn(Landroid/graphics/Canvas;Ljava/util/Map;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/high16 v6, 0x41b00000    # 22.0f

    const/4 v7, 0x1

    const/4 v10, 0x0

    .line 1653
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->reached:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$2700(Lcom/gen5w/launcher/render/ObdPage;)Z

    move-result v0

    invoke-static {p2, v0}, Lcom/gen5w/launcher/render/ObdPage;->alarms(Ljava/util/Map;Z)Ljava/util/List;

    move-result-object v1

    .line 1654
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 1655
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    iget v4, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->count:I

    if-eq v0, v4, :cond_22

    .line 1656
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->count:I

    .line 1657
    iput-wide v2, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->seen:J

    .line 1659
    :cond_22
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->count:I

    if-nez v0, :cond_27

    .line 1675
    :cond_26
    :goto_26
    return-void

    .line 1660
    :cond_27
    iget-wide v4, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->seen:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xdac

    div-long/2addr v2, v4

    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->count:I

    int-to-long v4, v0

    rem-long/2addr v2, v4

    long-to-int v2, v2

    .line 1661
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 1663
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v9, v10

    :goto_3d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    aget-object v1, v1, v10

    const-string v4, "2"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v1, v9

    move v9, v1

    goto :goto_3d

    .line 1664
    :cond_54
    iget v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->count:I

    if-le v1, v7, :cond_bd

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v3, v0, v7

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "  "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->count:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v11, v1

    .line 1665
    :goto_80
    aget-object v0, v0, v10

    const-string v1, "2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c1

    const v0, -0x46dc4

    :goto_8d
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v8

    .line 1666
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->plain:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1667
    const/high16 v0, 0x41a80000    # 21.0f

    .line 1668
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    move v12, v0

    :goto_a0
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x43eb0000    # 470.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_c5

    const/high16 v0, 0x41700000    # 15.0f

    cmpl-float v0, v12, v0

    if-lez v0, :cond_c5

    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v0, v12, v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    move v12, v0

    goto :goto_a0

    .line 1664
    :cond_bd
    aget-object v1, v0, v7

    move-object v11, v1

    goto :goto_80

    .line 1665
    :cond_c1
    const v0, -0xc74208

    goto :goto_8d

    .line 1669
    :cond_c5
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x42600000    # 56.0f

    add-float/2addr v0, v1

    const v1, 0x43938000    # 295.0f

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v0, v2

    sub-float v2, v1, v2

    .line 1670
    const/high16 v3, 0x43f30000    # 486.0f

    add-float v4, v2, v0

    const v5, 0x44048000    # 530.0f

    const v0, 0xffffff

    and-int v1, v8, v0

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v0, :cond_11c

    const/high16 v0, 0x1f000000

    :goto_e9
    or-int v7, v1, v0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1671
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1672
    add-float v0, v2, v6

    const/high16 v1, 0x43fe0000    # 508.0f

    const/high16 v3, 0x40b00000    # 5.5f

    iget-object v4, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1673
    const/high16 v0, 0x42180000    # 38.0f

    add-float v3, v2, v0

    const v4, 0x4400c000    # 515.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v6

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object v0, p0

    move-object v1, p1

    move-object v2, v11

    move v5, v12

    move v7, v10

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1674
    if-eqz v9, :cond_26

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/ObdPage$Card;->edge(Landroid/graphics/Canvas;)V

    goto/16 :goto_26

    .line 1670
    :cond_11c
    const/high16 v0, 0x2b000000

    goto :goto_e9
.end method

.method private wheels(Landroid/graphics/Canvas;Ljava/util/Map;Z)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .prologue
    .line 1618
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->car:Landroid/graphics/Bitmap;
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$4700()Landroid/graphics/Bitmap;

    move-result-object v2

    if-nez v2, :cond_1e

    .line 1619
    :try_start_6
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "km/car_top.png"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 1620
    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v3

    # setter for: Lcom/gen5w/launcher/render/ObdPage;->car:Landroid/graphics/Bitmap;
    invoke-static {v3}, Lcom/gen5w/launcher/render/ObdPage;->access$4702(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 1621
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_1e} :catch_f0

    .line 1625
    :cond_1e
    :goto_1e
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->car:Landroid/graphics/Bitmap;
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$4700()Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_57

    .line 1626
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1627
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/high16 v3, -0x1000000

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1628
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->r:Landroid/graphics/RectF;

    const/high16 v3, 0x43460000    # 198.0f

    const/high16 v4, 0x42bc0000    # 94.0f

    const/high16 v5, 0x43c40000    # 392.0f

    const v6, 0x43ef8000    # 479.0f

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1629
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->car:Landroid/graphics/Bitmap;
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$4700()Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->r:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1631
    :cond_57
    invoke-static/range {p2 .. p2}, Lcom/gen5w/launcher/render/ObdPage;->tyres(Ljava/util/Map;)[D

    move-result-object v13

    .line 1632
    const/4 v2, 0x4

    new-array v14, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "Fl"

    aput-object v3, v14, v2

    const/4 v2, 0x1

    const-string v3, "Fr"

    aput-object v3, v14, v2

    const/4 v2, 0x2

    const-string v3, "Rl"

    aput-object v3, v14, v2

    const/4 v2, 0x3

    const-string v3, "Rr"

    aput-object v3, v14, v2

    .line 1633
    const/4 v2, 0x0

    move v12, v2

    :goto_74
    if-eqz p3, :cond_14e

    const/4 v2, 0x4

    if-ge v12, v2, :cond_14e

    .line 1634
    rem-int/lit8 v2, v12, 0x2

    if-nez v2, :cond_10b

    const/high16 v6, 0x42c80000    # 100.0f

    :goto_7f
    const/4 v2, 0x2

    if-ge v12, v2, :cond_10f

    const/high16 v7, 0x43420000    # 194.0f

    .line 1635
    :goto_84
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "obdTt"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v5, v14, v12

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    move-object/from16 v0, p2

    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/ObdPage;->num(Ljava/util/Map;[Ljava/lang/String;)D

    move-result-wide v16

    .line 1636
    aget-wide v2, v13, v12

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Lcom/gen5w/launcher/render/ObdPage;->text(DI)Ljava/lang/String;

    move-result-object v4

    const-string v5, "psi"

    const/high16 v8, 0x42780000    # 62.0f

    aget-wide v2, v13, v12

    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/ObdPage;->low(D)Z

    move-result v2

    if-eqz v2, :cond_113

    const v2, -0x46dc4

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v9

    :goto_c1
    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->value(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;)V

    .line 1637
    cmpl-double v2, v16, v16

    if-eqz v2, :cond_118

    const-string v5, "--"

    :goto_d0
    const/high16 v2, 0x42100000    # 36.0f

    add-float/2addr v7, v2

    const/high16 v8, 0x41c80000    # 25.0f

    cmpl-double v2, v16, v16

    if-eqz v2, :cond_137

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v2, :cond_133

    const v9, -0x94897d

    :goto_e2
    const/4 v10, 0x0

    sget-object v11, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v3 .. v11}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1633
    add-int/lit8 v2, v12, 0x1

    move v12, v2

    goto :goto_74

    .line 1622
    :catch_f0
    move-exception v2

    .line 1623
    const-string v3, "KmObd"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "car: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1e

    .line 1634
    :cond_10b
    const/high16 v6, 0x43f50000    # 490.0f

    goto/16 :goto_7f

    :cond_10f
    const/high16 v7, 0x43c20000    # 388.0f

    goto/16 :goto_84

    .line 1636
    :cond_113
    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v9

    goto :goto_c1

    .line 1637
    :cond_118
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    move-wide/from16 v0, v16

    invoke-static {v0, v1, v3}, Lcom/gen5w/launcher/render/ObdPage;->text(DI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u00b0C"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_d0

    :cond_133
    const v9, -0x63584d

    goto :goto_e2

    :cond_137
    const-wide v2, 0x4055400000000000L    # 85.0

    cmpl-double v2, v16, v2

    if-ltz v2, :cond_14a

    const v2, -0x46dc4

    :goto_143
    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/ObdPage$Card;->tone(I)I

    move-result v9

    goto :goto_e2

    :cond_14a
    const v2, -0xc74208

    goto :goto_143

    .line 1639
    :cond_14e
    const-string v2, "obdErr"

    move-object/from16 v0, p2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "obd"

    move-object/from16 v0, p2

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1640
    if-eqz v2, :cond_1be

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_1be

    const-string v4, "nocar"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_182

    const-string v4, "fail"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_182

    const-string v4, "none"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1be

    .line 1641
    :cond_182
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->plain:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1642
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1643
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/4 v4, 0x1

    const v5, 0x44098000    # 550.0f

    const/4 v6, 0x0

    invoke-virtual {v3, v2, v4, v5, v6}, Landroid/graphics/Paint;->breakText(Ljava/lang/String;ZF[F)I

    move-result v3

    .line 1644
    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const v5, 0x43938000    # 295.0f

    const v6, 0x44084000    # 545.0f

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->sub()I

    move-result v8

    const/4 v9, 0x0

    sget-object v10, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1646
    :cond_1be
    return-void
.end method

.method private write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F
    .registers 11

    .prologue
    .line 1317
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1318
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1319
    iget-object v1, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    if-eqz p7, :cond_32

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->bold:Landroid/graphics/Typeface;

    :goto_13
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1320
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1321
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1322
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1323
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1324
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    add-float/2addr v0, p3

    return v0

    .line 1319
    :cond_32
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->plain:Landroid/graphics/Typeface;

    goto :goto_13
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .prologue
    const/16 v10, 0x8

    const/4 v4, 0x3

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/4 v7, 0x1

    .line 1390
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v0

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    .line 1391
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->data:Ljava/util/Map;
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$2800(Lcom/gen5w/launcher/render/ObdPage;)Ljava/util/Map;

    move-result-object v11

    .line 1392
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1393
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->getWidth()I

    move-result v0

    int-to-float v1, v0

    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->kind:I

    if-lt v0, v4, :cond_4a

    const/high16 v0, 0x44e60000    # 1840.0f

    :goto_21
    div-float v0, v1, v0

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const v3, 0x440ac000    # 555.0f

    div-float/2addr v1, v3

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 1394
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->kind:I

    if-ne v0, v4, :cond_4e

    .line 1395
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->choosing:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$700(Lcom/gen5w/launcher/render/ObdPage;)I

    move-result v0

    if-gez v0, :cond_43

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->viewing:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$800(Lcom/gen5w/launcher/render/ObdPage;)Z

    move-result v0

    if-eqz v0, :cond_46

    :cond_43
    invoke-direct {p0, p1, v11}, Lcom/gen5w/launcher/render/ObdPage$Card;->choices(Landroid/graphics/Canvas;Ljava/util/Map;)V

    .line 1411
    :cond_46
    :goto_46
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 1412
    return-void

    .line 1393
    :cond_4a
    const v0, 0x44138000    # 590.0f

    goto :goto_21

    .line 1396
    :cond_4e
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->kind:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_84

    .line 1397
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->popup:Z
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$3500()Z

    move-result v0

    if-eqz v0, :cond_76

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->page:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$2000(Lcom/gen5w/launcher/render/ObdPage;)I

    move-result v0

    if-nez v0, :cond_76

    const v4, 0x44e5e000    # 1839.0f

    const v5, 0x440a8000    # 554.0f

    const/high16 v6, 0x41d80000    # 27.0f

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->day:Z

    if-eqz v0, :cond_80

    const v7, -0x90706

    :goto_70
    move-object v0, p0

    move-object v1, p1

    move v3, v2

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/render/ObdPage$Card;->fill(Landroid/graphics/Canvas;FFFFFI)V

    .line 1398
    :cond_76
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->window:Z
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$500()Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/ObdPage$Card;->checked(Landroid/graphics/Canvas;)V

    goto :goto_46

    .line 1397
    :cond_80
    const v7, -0xe8e3dd

    goto :goto_70

    .line 1400
    :cond_84
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->kind:I

    if-nez v0, :cond_c7

    const-string v0, "e"

    const-string v1, "\uc5d4\uc9c4"

    invoke-direct {p0, v9, v0, v1}, Lcom/gen5w/launcher/render/ObdPage$Card;->title(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_90
    const/high16 v3, 0x41e00000    # 28.0f

    const/high16 v4, 0x42280000    # 42.0f

    const/high16 v5, 0x41c80000    # 25.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->ink()I

    move-result v6

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/ObdPage$Card;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1401
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->kind:I

    if-ne v0, v7, :cond_db

    .line 1402
    invoke-direct {p0, p1, v11}, Lcom/gen5w/launcher/render/ObdPage$Card;->gears(Landroid/graphics/Canvas;Ljava/util/Map;)V

    .line 1403
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ObdPage$Card;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->drive(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_d7

    invoke-static {v11}, Lcom/gen5w/launcher/render/ObdPage;->twoWheels(Ljava/util/Map;)Z

    move-result v0

    if-nez v0, :cond_d7

    move v0, v7

    .line 1404
    :goto_b9
    if-nez v0, :cond_d9

    :goto_bb
    invoke-direct {p0, p1, v11, v7}, Lcom/gen5w/launcher/render/ObdPage$Card;->wheels(Landroid/graphics/Canvas;Ljava/util/Map;Z)V

    .line 1405
    if-eqz v0, :cond_c3

    invoke-direct {p0, p1, v11}, Lcom/gen5w/launcher/render/ObdPage$Card;->drive(Landroid/graphics/Canvas;Ljava/util/Map;)V

    .line 1406
    :cond_c3
    invoke-direct {p0, p1, v11}, Lcom/gen5w/launcher/render/ObdPage$Card;->warn(Landroid/graphics/Canvas;Ljava/util/Map;)V

    goto :goto_46

    .line 1400
    :cond_c7
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->kind:I

    if-ne v0, v7, :cond_ce

    const-string v2, ""

    goto :goto_90

    :cond_ce
    const-string v0, "t"

    const-string v1, "\ubcc0\uc18d\uae30 \u00b7 \uc804\uae30"

    invoke-direct {p0, v10, v0, v1}, Lcom/gen5w/launcher/render/ObdPage$Card;->title(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_90

    :cond_d7
    move v0, v9

    .line 1403
    goto :goto_b9

    :cond_d9
    move v7, v9

    .line 1404
    goto :goto_bb

    .line 1408
    :cond_db
    iget v0, p0, Lcom/gen5w/launcher/render/ObdPage$Card;->kind:I

    if-nez v0, :cond_e4

    :goto_df
    invoke-direct {p0, p1, v11, v9}, Lcom/gen5w/launcher/render/ObdPage$Card;->places(Landroid/graphics/Canvas;Ljava/util/Map;I)V

    goto/16 :goto_46

    :cond_e4
    move v9, v10

    goto :goto_df
.end method

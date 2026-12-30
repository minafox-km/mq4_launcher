.class final Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;
.super Ljava/lang/Object;
.source "MiniSvgDrawable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/MiniSvgDrawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PathParserTokenizer"
.end annotation


# instance fields
.field private i:I

.field private final s:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 565
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 566
    iput-object p1, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method advance()V
    .registers 3

    .line 586
    iget v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    iget-object v1, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_10

    .line 587
    iget v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    :cond_10
    return-void
.end method

.method hasNextNumber()Z
    .registers 4

    .line 592
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->skipSeparators()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 595
    :cond_8
    iget-object v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    iget v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x30

    if-lt v0, v2, :cond_18

    const/16 v2, 0x39

    if-le v0, v2, :cond_24

    :cond_18
    const/16 v2, 0x2d

    if-eq v0, v2, :cond_24

    const/16 v2, 0x2b

    if-eq v0, v2, :cond_24

    const/16 v2, 0x2e

    if-ne v0, v2, :cond_25

    :cond_24
    const/4 v1, 0x1

    :cond_25
    return v1
.end method

.method nextArcFlag()Z
    .registers 6

    .line 600
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->skipSeparators()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 603
    :cond_8
    iget-object v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    iget v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x30

    const/16 v3, 0x31

    const/4 v4, 0x1

    if-eq v0, v2, :cond_25

    if-ne v0, v3, :cond_1a

    goto :goto_25

    .line 608
    :cond_1a
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v0

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_24

    const/4 v1, 0x1

    :cond_24
    return v1

    .line 605
    :cond_25
    :goto_25
    iget v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    add-int/2addr v2, v4

    iput v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    if-ne v0, v3, :cond_2d

    const/4 v1, 0x1

    :cond_2d
    return v1
.end method

.method nextFloat()F
    .registers 10

    .line 612
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->skipSeparators()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 615
    :cond_8
    iget v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    .line 616
    iget v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    iget-object v3, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x2b

    const/16 v5, 0x2d

    const/4 v6, 0x1

    if-ge v2, v3, :cond_32

    iget-object v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    iget v3, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-eq v2, v5, :cond_2d

    iget-object v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    iget v3, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v4, :cond_32

    .line 617
    :cond_2d
    iget v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    add-int/2addr v2, v6

    iput v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    :cond_32
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 621
    :goto_34
    iget v7, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    iget-object v8, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v7, v8, :cond_9b

    .line 622
    iget-object v7, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    iget v8, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x30

    if-lt v7, v8, :cond_54

    const/16 v8, 0x39

    if-gt v7, v8, :cond_54

    .line 624
    iget v7, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    add-int/2addr v7, v6

    iput v7, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    goto :goto_34

    :cond_54
    const/16 v8, 0x2e

    if-ne v7, v8, :cond_63

    if-nez v2, :cond_63

    if-nez v3, :cond_63

    .line 627
    iget v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    add-int/2addr v2, v6

    iput v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    const/4 v2, 0x1

    goto :goto_34

    :cond_63
    const/16 v8, 0x65

    if-eq v7, v8, :cond_6b

    const/16 v8, 0x45

    if-ne v7, v8, :cond_9b

    :cond_6b
    if-nez v3, :cond_9b

    .line 628
    iget v3, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    if-le v3, v0, :cond_9b

    .line 630
    iget v3, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    add-int/2addr v3, v6

    iput v3, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    .line 631
    iget v3, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    iget-object v7, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v3, v7, :cond_99

    iget-object v3, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    iget v7, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v5, :cond_94

    iget-object v3, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    iget v7, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, v4, :cond_99

    .line 632
    :cond_94
    iget v3, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    add-int/2addr v3, v6

    iput v3, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    :cond_99
    const/4 v3, 0x1

    goto :goto_34

    .line 638
    :cond_9b
    iget v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    if-ne v2, v0, :cond_a0

    return v1

    .line 642
    :cond_a0
    :try_start_a0
    iget-object v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    iget v3, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_ac
    .catch Ljava/lang/NumberFormatException; {:try_start_a0 .. :try_end_ac} :catch_ad

    return v0

    :catch_ad
    return v1
.end method

.method peek()C
    .registers 3

    .line 582
    iget v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    iget-object v1, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_13

    iget-object v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    iget v1, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    return v0
.end method

.method skipSeparators()Z
    .registers 4

    .line 570
    :goto_0
    iget v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    iget-object v1, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_2f

    .line 571
    iget-object v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->s:Ljava/lang/String;

    iget v1, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x20

    const/4 v2, 0x1

    if-eq v0, v1, :cond_29

    const/16 v1, 0x2c

    if-eq v0, v1, :cond_29

    const/16 v1, 0xa

    if-eq v0, v1, :cond_29

    const/16 v1, 0xd

    if-eq v0, v1, :cond_29

    const/16 v1, 0x9

    if-ne v0, v1, :cond_28

    goto :goto_29

    :cond_28
    return v2

    .line 573
    :cond_29
    :goto_29
    iget v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->i:I

    goto :goto_0

    :cond_2f
    const/4 v0, 0x0

    return v0
.end method

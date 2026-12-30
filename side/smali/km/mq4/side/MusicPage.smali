.class final Lkm/mq4/side/MusicPage;
.super Landroid/view/ViewGroup;
.source "MusicPage.java"

# interfaces
.implements Lkm/mq4/side/Deck$Page;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkm/mq4/side/MusicPage$Body;
    }
.end annotation


# instance fields
.field private final body:Lkm/mq4/side/MusicPage$Body;

.field private downX:F

.field private downY:F

.field private final face:Lkm/mq4/side/MusicFace;

.field private final hint:Lkm/mq4/side/MusicSource$Hint;

.field private final onChange:Ljava/lang/Runnable;

.field private final radio:Lkm/mq4/side/RadioCard;

.field private said:Ljava/lang/String;

.field private final slop:I

.field private speed:Landroid/view/VelocityTracker;

.field private state:I

.field private final title:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 6

    .prologue
    const v2, -0x1d1710

    const v1, -0xe1dad3

    .line 66
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 29
    const-string v0, ""

    iput-object v0, p0, Lkm/mq4/side/MusicPage;->said:Ljava/lang/String;

    .line 31
    new-instance v0, Lkm/mq4/side/MusicPage$1;

    invoke-direct {v0, p0}, Lkm/mq4/side/MusicPage$1;-><init>(Lkm/mq4/side/MusicPage;)V

    iput-object v0, p0, Lkm/mq4/side/MusicPage;->onChange:Ljava/lang/Runnable;

    .line 67
    const/16 v0, 0xc

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lkm/mq4/side/MusicPage;->slop:I

    .line 68
    invoke-static {}, Lkm/mq4/side/Theme;->isDay()Z

    move-result v0

    if-eqz v0, :cond_9d

    move v0, v1

    .line 69
    :goto_2b
    new-instance v3, Lkm/mq4/side/MusicFace;

    invoke-direct {v3, p1}, Lkm/mq4/side/MusicFace;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lkm/mq4/side/MusicPage;->face:Lkm/mq4/side/MusicFace;

    .line 70
    new-instance v3, Lkm/mq4/side/RadioCard;

    invoke-direct {v3, p1, v0}, Lkm/mq4/side/RadioCard;-><init>(Landroid/content/Context;I)V

    iput-object v3, p0, Lkm/mq4/side/MusicPage;->radio:Lkm/mq4/side/RadioCard;

    .line 71
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lkm/mq4/side/MusicPage;->title:Landroid/widget/TextView;

    .line 72
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->title:Landroid/widget/TextView;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 73
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->title:Landroid/widget/TextView;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 74
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->title:Landroid/widget/TextView;

    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setMarqueeRepeatLimit(I)V

    .line 75
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->title:Landroid/widget/TextView;

    const/16 v3, 0x11

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 76
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->title:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 77
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->title:Landroid/widget/TextView;

    invoke-static {}, Lkm/mq4/side/Theme;->isDay()Z

    move-result v3

    if-eqz v3, :cond_9f

    :goto_69
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 78
    new-instance v0, Lkm/mq4/side/MusicPage$Body;

    invoke-direct {v0, p0, p1}, Lkm/mq4/side/MusicPage$Body;-><init>(Lkm/mq4/side/MusicPage;Landroid/content/Context;)V

    iput-object v0, p0, Lkm/mq4/side/MusicPage;->body:Lkm/mq4/side/MusicPage$Body;

    .line 79
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->body:Lkm/mq4/side/MusicPage$Body;

    iget-object v1, p0, Lkm/mq4/side/MusicPage;->face:Lkm/mq4/side/MusicFace;

    invoke-virtual {v0, v1}, Lkm/mq4/side/MusicPage$Body;->addView(Landroid/view/View;)V

    .line 80
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->body:Lkm/mq4/side/MusicPage$Body;

    iget-object v1, p0, Lkm/mq4/side/MusicPage;->radio:Lkm/mq4/side/RadioCard;

    invoke-virtual {v0, v1}, Lkm/mq4/side/MusicPage$Body;->addView(Landroid/view/View;)V

    .line 81
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->body:Lkm/mq4/side/MusicPage$Body;

    iget-object v1, p0, Lkm/mq4/side/MusicPage;->title:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Lkm/mq4/side/MusicPage$Body;->addView(Landroid/view/View;)V

    .line 82
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->body:Lkm/mq4/side/MusicPage$Body;

    invoke-virtual {p0, v0}, Lkm/mq4/side/MusicPage;->addView(Landroid/view/View;)V

    .line 83
    new-instance v0, Lkm/mq4/side/MusicSource$Hint;

    invoke-direct {v0, p1, v2}, Lkm/mq4/side/MusicSource$Hint;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lkm/mq4/side/MusicPage;->hint:Lkm/mq4/side/MusicSource$Hint;

    .line 84
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->hint:Lkm/mq4/side/MusicSource$Hint;

    invoke-virtual {p0, v0}, Lkm/mq4/side/MusicPage;->addView(Landroid/view/View;)V

    .line 85
    invoke-direct {p0}, Lkm/mq4/side/MusicPage;->fill()V

    .line 86
    return-void

    :cond_9d
    move v0, v2

    .line 68
    goto :goto_2b

    .line 77
    :cond_9f
    const v1, -0x70504

    goto :goto_69
.end method

.method static synthetic access$000(Lkm/mq4/side/MusicPage;)V
    .registers 1

    .prologue
    .line 19
    invoke-direct {p0}, Lkm/mq4/side/MusicPage;->fill()V

    return-void
.end method

.method static synthetic access$100(I)I
    .registers 2

    .prologue
    .line 19
    invoke-static {p0}, Lkm/mq4/side/MusicPage;->exactly(I)I

    move-result v0

    return v0
.end method

.method static synthetic access$200(Lkm/mq4/side/MusicPage;)Lkm/mq4/side/MusicFace;
    .registers 2

    .prologue
    .line 19
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->face:Lkm/mq4/side/MusicFace;

    return-object v0
.end method

.method static synthetic access$300(Lkm/mq4/side/MusicPage;)Lkm/mq4/side/RadioCard;
    .registers 2

    .prologue
    .line 19
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->radio:Lkm/mq4/side/RadioCard;

    return-object v0
.end method

.method static synthetic access$400(Lkm/mq4/side/MusicPage;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 19
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->title:Landroid/widget/TextView;

    return-object v0
.end method

.method private back()V
    .registers 5

    .prologue
    .line 219
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->body:Lkm/mq4/side/MusicPage$Body;

    invoke-virtual {v0}, Lkm/mq4/side/MusicPage$Body;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xdc

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 220
    return-void
.end method

.method private static exactly(I)I
    .registers 2

    .prologue
    .line 62
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    return v0
.end method

.method private fill()V
    .registers 10

    .prologue
    const/4 v3, 0x0

    .line 127
    invoke-static {}, Lkm/mq4/side/MediaFeed;->now()Lkm/mq4/side/MediaFeed$Src;

    move-result-object v1

    .line 129
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->face:Lkm/mq4/side/MusicFace;

    invoke-virtual {v0}, Lkm/mq4/side/MusicFace;->radio()Z

    move-result v4

    .line 130
    if-eqz v4, :cond_d6

    .line 131
    iget-object v0, v1, Lkm/mq4/side/MediaFeed$Src;->title:Ljava/lang/String;

    .line 132
    const/16 v2, 0x5b

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 133
    if-lez v2, :cond_1f

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 134
    :cond_1f
    iget-object v1, v1, Lkm/mq4/side/MediaFeed$Src;->freq:Ljava/lang/String;

    invoke-static {v1}, Lkm/mq4/side/RadioCard;->tune(Ljava/lang/String;)F

    move-result v1

    .line 135
    invoke-static {v0}, Lkm/mq4/side/RadioCard;->tune(Ljava/lang/String;)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-nez v2, :cond_118

    const-string v2, "(?i)((FM|AM)\\s*)?[0-9.]+\\s*([MK]HZ)?"

    invoke-virtual {v0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_118

    .line 136
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_115

    invoke-static {v0}, Lkm/mq4/side/RadioCard;->tune(Ljava/lang/String;)F

    move-result v0

    .line 137
    :goto_41
    const-string v2, ""

    move v1, v0

    .line 139
    :goto_44
    invoke-static {v1}, Lkm/mq4/side/RadioCard;->tuneText(F)Ljava/lang/String;

    move-result-object v5

    const-string v0, "radio.art"

    invoke-static {v0}, Lkm/mq4/side/CarFeed;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 140
    iget-object v6, p0, Lkm/mq4/side/MusicPage;->radio:Lkm/mq4/side/RadioCard;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x1

    if-le v7, v8, :cond_a3

    const-string v7, "radio.art_frq"

    invoke-static {v7}, Lkm/mq4/side/CarFeed;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lkm/mq4/side/RadioCard;->tune(Ljava/lang/String;)F

    move-result v7

    sub-float/2addr v7, v1

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const v8, 0x3d4ccccd    # 0.05f

    cmpg-float v7, v7, v8

    if-gez v7, :cond_a3

    :goto_6d
    invoke-virtual {v6, v2, v1, v0}, Lkm/mq4/side/RadioCard;->set(Ljava/lang/String;FLjava/lang/String;)V

    .line 141
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_b2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_a6

    const-string v2, "\ub77c\ub514\uc624"

    .line 143
    :cond_7e
    :goto_7e
    if-eqz v4, :cond_111

    move v0, v3

    .line 144
    :goto_81
    iget-object v1, p0, Lkm/mq4/side/MusicPage;->radio:Lkm/mq4/side/RadioCard;

    invoke-virtual {v1}, Lkm/mq4/side/RadioCard;->getVisibility()I

    move-result v1

    if-eq v1, v0, :cond_8e

    iget-object v1, p0, Lkm/mq4/side/MusicPage;->radio:Lkm/mq4/side/RadioCard;

    invoke-virtual {v1, v0}, Lkm/mq4/side/RadioCard;->setVisibility(I)V

    .line 145
    :cond_8e
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->said:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9d

    .line 146
    iput-object v2, p0, Lkm/mq4/side/MusicPage;->said:Ljava/lang/String;

    .line 147
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->title:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    :cond_9d
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->face:Lkm/mq4/side/MusicFace;

    invoke-virtual {v0}, Lkm/mq4/side/MusicFace;->invalidate()V

    .line 150
    return-void

    .line 140
    :cond_a3
    const-string v0, ""

    goto :goto_6d

    .line 141
    :cond_a6
    const/high16 v0, 0x43480000    # 200.0f

    cmpg-float v0, v1, v0

    if-gez v0, :cond_af

    const-string v2, "FM \ub77c\ub514\uc624"

    goto :goto_7e

    :cond_af
    const-string v2, "AM \ub77c\ub514\uc624"

    goto :goto_7e

    :cond_b2
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_7e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_7e

    .line 142
    :cond_d6
    if-eqz v1, :cond_e0

    iget-object v0, v1, Lkm/mq4/side/MediaFeed$Src;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_e4

    :cond_e0
    const-string v0, "\uc7ac\uc0dd \uc911\uc778 \uace1 \uc5c6\uc74c"

    :goto_e2
    move-object v2, v0

    goto :goto_7e

    :cond_e4
    iget-object v0, v1, Lkm/mq4/side/MediaFeed$Src;->artist:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_ef

    iget-object v0, v1, Lkm/mq4/side/MediaFeed$Src;->title:Ljava/lang/String;

    goto :goto_e2

    :cond_ef
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v1, Lkm/mq4/side/MediaFeed$Src;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v1, Lkm/mq4/side/MediaFeed$Src;->artist:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_e2

    .line 143
    :cond_111
    const/16 v0, 0x8

    goto/16 :goto_81

    :cond_115
    move v0, v1

    goto/16 :goto_41

    :cond_118
    move-object v2, v0

    goto/16 :goto_44
.end method

.method private press(I)V
    .registers 5

    .prologue
    const/4 v2, 0x3

    .line 159
    iget-object v1, p0, Lkm/mq4/side/MusicPage;->face:Lkm/mq4/side/MusicFace;

    if-ne p1, v2, :cond_22

    iget-object v0, p0, Lkm/mq4/side/MusicPage;->face:Lkm/mq4/side/MusicFace;

    invoke-virtual {v0}, Lkm/mq4/side/MusicFace;->radio()Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 v0, -0x1

    :goto_e
    invoke-virtual {v1, v0}, Lkm/mq4/side/MusicFace;->press(I)V

    .line 160
    iget-object v1, p0, Lkm/mq4/side/MusicPage;->radio:Lkm/mq4/side/RadioCard;

    if-ne p1, v2, :cond_24

    iget-object v0, p0, Lkm/mq4/side/MusicPage;->face:Lkm/mq4/side/MusicFace;

    invoke-virtual {v0}, Lkm/mq4/side/MusicFace;->radio()Z

    move-result v0

    if-eqz v0, :cond_24

    const/4 v0, 0x1

    :goto_1e
    invoke-virtual {v1, v0}, Lkm/mq4/side/RadioCard;->press(Z)V

    .line 161
    return-void

    :cond_22
    move v0, p1

    .line 159
    goto :goto_e

    .line 160
    :cond_24
    const/4 v0, 0x0

    goto :goto_1e
.end method

.method private tap(I)V
    .registers 3

    .prologue
    .line 223
    if-nez p1, :cond_6

    invoke-static {}, Lkm/mq4/side/MediaFeed;->prev()V

    .line 227
    :cond_5
    :goto_5
    return-void

    .line 224
    :cond_6
    const/4 v0, 0x1

    if-ne p1, v0, :cond_d

    invoke-static {}, Lkm/mq4/side/MediaFeed;->playPause()V

    goto :goto_5

    .line 225
    :cond_d
    const/4 v0, 0x2

    if-ne p1, v0, :cond_14

    invoke-static {}, Lkm/mq4/side/MediaFeed;->next()V

    goto :goto_5

    .line 226
    :cond_14
    const/4 v0, 0x3

    if-ne p1, v0, :cond_5

    invoke-virtual {p0}, Lkm/mq4/side/MusicPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lkm/mq4/side/MusicSource;->open(Landroid/content/Context;)V

    goto :goto_5
.end method


# virtual methods
.method public active(Z)V
    .registers 3

    .prologue
    .line 118
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 119
    if-eqz p1, :cond_f

    .line 120
    invoke-static {}, Lkm/mq4/side/MediaFeed;->refresh()V

    .line 121
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->face:Lkm/mq4/side/MusicFace;

    invoke-virtual {v0}, Lkm/mq4/side/MusicFace;->invalidate()V

    .line 123
    :cond_f
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .prologue
    .line 105
    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    .line 106
    invoke-virtual {p0}, Lkm/mq4/side/MusicPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->start(Landroid/content/Context;)V

    .line 107
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->onChange:Ljava/lang/Runnable;

    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->listen(Ljava/lang/Runnable;)V

    .line 108
    invoke-static {}, Lkm/mq4/side/MediaFeed;->refresh()V

    .line 109
    invoke-direct {p0}, Lkm/mq4/side/MusicPage;->fill()V

    .line 110
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .prologue
    .line 113
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->onChange:Ljava/lang/Runnable;

    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->unlisten(Ljava/lang/Runnable;)V

    .line 114
    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    .line 115
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .prologue
    .line 155
    const/4 v0, 0x1

    return v0
.end method

.method protected onLayout(ZIIII)V
    .registers 12

    .prologue
    const/4 v5, 0x0

    const/high16 v4, 0x44340000    # 720.0f

    .line 97
    sub-int v0, p4, p2

    sub-int v1, p5, p3

    .line 98
    int-to-float v2, v0

    const/high16 v3, 0x44200000    # 640.0f

    div-float/2addr v2, v3

    int-to-float v3, v1

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 99
    iget-object v3, p0, Lkm/mq4/side/MusicPage;->body:Lkm/mq4/side/MusicPage$Body;

    invoke-virtual {v3, v5, v5, v0, v1}, Lkm/mq4/side/MusicPage$Body;->layout(IIII)V

    .line 100
    iget-object v3, p0, Lkm/mq4/side/MusicPage;->hint:Lkm/mq4/side/MusicSource$Hint;

    invoke-virtual {v3}, Lkm/mq4/side/MusicSource$Hint;->getMeasuredWidth()I

    move-result v3

    sub-int/2addr v0, v3

    div-int/lit8 v0, v0, 0x2

    int-to-float v1, v1

    mul-float v3, v4, v2

    sub-float/2addr v1, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    const/high16 v3, 0x43d40000    # 424.0f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 101
    iget-object v2, p0, Lkm/mq4/side/MusicPage;->hint:Lkm/mq4/side/MusicSource$Hint;

    iget-object v3, p0, Lkm/mq4/side/MusicPage;->hint:Lkm/mq4/side/MusicSource$Hint;

    invoke-virtual {v3}, Lkm/mq4/side/MusicSource$Hint;->getMeasuredWidth()I

    move-result v3

    add-int/2addr v3, v0

    iget-object v4, p0, Lkm/mq4/side/MusicPage;->hint:Lkm/mq4/side/MusicSource$Hint;

    invoke-virtual {v4}, Lkm/mq4/side/MusicSource$Hint;->getMeasuredHeight()I

    move-result v4

    add-int/2addr v4, v1

    invoke-virtual {v2, v0, v1, v3, v4}, Lkm/mq4/side/MusicSource$Hint;->layout(IIII)V

    .line 102
    return-void
.end method

.method protected onMeasure(II)V
    .registers 9

    .prologue
    .line 89
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 90
    int-to-float v2, v0

    const/high16 v3, 0x44200000    # 640.0f

    div-float/2addr v2, v3

    int-to-float v3, v1

    const/high16 v4, 0x44340000    # 720.0f

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 91
    iget-object v3, p0, Lkm/mq4/side/MusicPage;->body:Lkm/mq4/side/MusicPage$Body;

    invoke-static {v0}, Lkm/mq4/side/MusicPage;->exactly(I)I

    move-result v4

    invoke-static {v1}, Lkm/mq4/side/MusicPage;->exactly(I)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lkm/mq4/side/MusicPage$Body;->measure(II)V

    .line 92
    iget-object v3, p0, Lkm/mq4/side/MusicPage;->hint:Lkm/mq4/side/MusicSource$Hint;

    const/high16 v4, 0x43a90000    # 338.0f

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v4}, Lkm/mq4/side/MusicPage;->exactly(I)I

    move-result v4

    const/high16 v5, 0x42580000    # 54.0f

    mul-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2}, Lkm/mq4/side/MusicPage;->exactly(I)I

    move-result v2

    invoke-virtual {v3, v4, v2}, Lkm/mq4/side/MusicSource$Hint;->measure(II)V

    .line 93
    invoke-virtual {p0, v0, v1}, Lkm/mq4/side/MusicPage;->setMeasuredDimension(II)V

    .line 94
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 11

    .prologue
    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v2, 0x0

    const/4 v0, -0x1

    const/4 v1, 0x1

    .line 164
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget v4, p0, Lkm/mq4/side/MusicPage;->downX:F

    sub-float v5, v3, v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lkm/mq4/side/MusicPage;->downY:F

    sub-float/2addr v3, v4

    .line 165
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    packed-switch v4, :pswitch_data_156

    .line 215
    :cond_1b
    :goto_1b
    return v1

    .line 167
    :pswitch_1c
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lkm/mq4/side/MusicPage;->downX:F

    .line 168
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lkm/mq4/side/MusicPage;->downY:F

    .line 169
    iput v1, p0, Lkm/mq4/side/MusicPage;->state:I

    .line 170
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->speed:Landroid/view/VelocityTracker;

    if-nez v0, :cond_34

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lkm/mq4/side/MusicPage;->speed:Landroid/view/VelocityTracker;

    .line 171
    :cond_34
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    .line 172
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 173
    iget-object v0, p0, Lkm/mq4/side/MusicPage;->face:Lkm/mq4/side/MusicFace;

    iget v2, p0, Lkm/mq4/side/MusicPage;->downX:F

    iget v3, p0, Lkm/mq4/side/MusicPage;->downY:F

    invoke-virtual {v0, v2, v3}, Lkm/mq4/side/MusicFace;->at(FF)I

    move-result v0

    invoke-direct {p0, v0}, Lkm/mq4/side/MusicPage;->press(I)V

    .line 174
    invoke-virtual {p0}, Lkm/mq4/side/MusicPage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lkm/mq4/side/MusicSource;->begin(Landroid/content/Context;)V

    goto :goto_1b

    .line 177
    :pswitch_53
    iget v4, p0, Lkm/mq4/side/MusicPage;->state:I

    if-eqz v4, :cond_1b

    .line 178
    iget-object v4, p0, Lkm/mq4/side/MusicPage;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v4, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 179
    iget v4, p0, Lkm/mq4/side/MusicPage;->state:I

    if-ne v4, v1, :cond_8d

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget v6, p0, Lkm/mq4/side/MusicPage;->slop:I

    int-to-float v6, v6

    cmpl-float v4, v4, v6

    if-lez v4, :cond_8d

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v6, 0x3f933333    # 1.15f

    mul-float/2addr v3, v6

    cmpl-float v3, v4, v3

    if-lez v3, :cond_8d

    .line 180
    iput v7, p0, Lkm/mq4/side/MusicPage;->state:I

    .line 181
    invoke-direct {p0, v0}, Lkm/mq4/side/MusicPage;->press(I)V

    .line 182
    invoke-virtual {p0}, Lkm/mq4/side/MusicPage;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eqz v3, :cond_8d

    invoke-virtual {p0}, Lkm/mq4/side/MusicPage;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    invoke-interface {v3, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 184
    :cond_8d
    iget v3, p0, Lkm/mq4/side/MusicPage;->state:I

    if-ne v3, v7, :cond_1b

    .line 185
    const/high16 v3, -0x3cf40000    # -140.0f

    const/high16 v4, 0x430c0000    # 140.0f

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v6, v5

    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 186
    iget-object v4, p0, Lkm/mq4/side/MusicPage;->body:Lkm/mq4/side/MusicPage$Body;

    invoke-virtual {v4}, Lkm/mq4/side/MusicPage$Body;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 187
    iget-object v4, p0, Lkm/mq4/side/MusicPage;->body:Lkm/mq4/side/MusicPage$Body;

    invoke-virtual {v4, v3}, Lkm/mq4/side/MusicPage$Body;->setTranslationX(F)V

    .line 188
    iget-object v4, p0, Lkm/mq4/side/MusicPage;->body:Lkm/mq4/side/MusicPage$Body;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v7, 0x438c0000    # 280.0f

    div-float/2addr v3, v7

    sub-float v3, v6, v3

    invoke-virtual {v4, v3}, Lkm/mq4/side/MusicPage$Body;->setAlpha(F)V

    .line 189
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x42700000    # 60.0f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_d3

    cmpg-float v2, v5, v8

    if-gez v2, :cond_ce

    move v0, v1

    :cond_ce
    :goto_ce
    invoke-static {v0}, Lkm/mq4/side/MusicSource;->pull(I)V

    goto/16 :goto_1b

    :cond_d3
    move v0, v2

    goto :goto_ce

    .line 193
    :pswitch_d5
    iget v3, p0, Lkm/mq4/side/MusicPage;->state:I

    if-ne v3, v7, :cond_122

    .line 194
    iget-object v3, p0, Lkm/mq4/side/MusicPage;->speed:Landroid/view/VelocityTracker;

    const/16 v4, 0x3e8

    invoke-virtual {v3, v4}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 195
    iget-object v3, p0, Lkm/mq4/side/MusicPage;->speed:Landroid/view/VelocityTracker;

    invoke-virtual {v3}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v3

    .line 196
    invoke-direct {p0}, Lkm/mq4/side/MusicPage;->back()V

    .line 197
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v6, 0x42700000    # 60.0f

    cmpl-float v4, v4, v6

    if-gtz v4, :cond_109

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v6, 0x43fa0000    # 500.0f

    cmpl-float v4, v4, v6

    if-lez v4, :cond_11e

    cmpg-float v3, v3, v8

    if-gez v3, :cond_118

    move v4, v1

    :goto_102
    cmpg-float v3, v5, v8

    if-gez v3, :cond_11a

    move v3, v1

    :goto_107
    if-ne v4, v3, :cond_11e

    :cond_109
    cmpg-float v3, v5, v8

    if-gez v3, :cond_11c

    move v3, v1

    :goto_10e
    invoke-static {v3}, Lkm/mq4/side/MusicSource;->swipe(I)V

    .line 203
    :cond_111
    :goto_111
    iput v2, p0, Lkm/mq4/side/MusicPage;->state:I

    .line 204
    invoke-direct {p0, v0}, Lkm/mq4/side/MusicPage;->press(I)V

    goto/16 :goto_1b

    :cond_118
    move v4, v2

    .line 197
    goto :goto_102

    :cond_11a
    move v3, v2

    goto :goto_107

    :cond_11c
    move v3, v0

    goto :goto_10e

    .line 198
    :cond_11e
    invoke-static {}, Lkm/mq4/side/MusicSource;->none()V

    goto :goto_111

    .line 199
    :cond_122
    iget v3, p0, Lkm/mq4/side/MusicPage;->state:I

    if-ne v3, v1, :cond_111

    .line 200
    iget-object v3, p0, Lkm/mq4/side/MusicPage;->face:Lkm/mq4/side/MusicFace;

    iget v4, p0, Lkm/mq4/side/MusicPage;->downX:F

    iget v5, p0, Lkm/mq4/side/MusicPage;->downY:F

    invoke-virtual {v3, v4, v5}, Lkm/mq4/side/MusicFace;->at(FF)I

    move-result v3

    .line 201
    iget-object v4, p0, Lkm/mq4/side/MusicPage;->face:Lkm/mq4/side/MusicFace;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    invoke-virtual {v4, v5, v6}, Lkm/mq4/side/MusicFace;->at(FF)I

    move-result v4

    if-ne v3, v4, :cond_111

    invoke-direct {p0, v3}, Lkm/mq4/side/MusicPage;->tap(I)V

    goto :goto_111

    .line 207
    :pswitch_144
    iget v3, p0, Lkm/mq4/side/MusicPage;->state:I

    if-ne v3, v7, :cond_14e

    .line 208
    invoke-direct {p0}, Lkm/mq4/side/MusicPage;->back()V

    .line 209
    invoke-static {}, Lkm/mq4/side/MusicSource;->none()V

    .line 211
    :cond_14e
    iput v2, p0, Lkm/mq4/side/MusicPage;->state:I

    .line 212
    invoke-direct {p0, v0}, Lkm/mq4/side/MusicPage;->press(I)V

    goto/16 :goto_1b

    .line 165
    nop

    :pswitch_data_156
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_d5
        :pswitch_53
        :pswitch_144
    .end packed-switch
.end method

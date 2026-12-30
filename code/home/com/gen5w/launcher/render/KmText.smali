.class final Lcom/gen5w/launcher/render/KmText;
.super Landroid/widget/TextView;
.source "KmText.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/KmText$Arrows;
    }
.end annotation


# instance fields
.field private kind:I

.field private said:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/content/Context;I)V
    .registers 3

    .prologue
    .line 46
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 47
    iput p2, p0, Lcom/gen5w/launcher/render/KmText;->kind:I

    .line 48
    return-void
.end method

.method private static clean([Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .prologue
    .line 77
    array-length v0, p0

    if-ge p1, v0, :cond_1c

    aget-object v0, p0, p1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 78
    :goto_9
    const-string v1, "--"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    const-string v1, "-"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    :cond_19
    const-string v0, ""

    :cond_1b
    return-object v0

    .line 77
    :cond_1c
    const-string v0, ""

    goto :goto_9
.end method

.method static make(Landroid/content/Context;Ljava/lang/Object;)Landroid/widget/TextView;
    .registers 4

    .prologue
    .line 52
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 53
    const-string v1, "km_song"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    new-instance v0, Lcom/gen5w/launcher/render/KmText;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/gen5w/launcher/render/KmText;-><init>(Landroid/content/Context;I)V

    .line 57
    :goto_1c
    return-object v0

    .line 54
    :cond_1d
    const-string v1, "km_source"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    new-instance v0, Lcom/gen5w/launcher/render/KmText;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lcom/gen5w/launcher/render/KmText;-><init>(Landroid/content/Context;I)V
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_2b} :catch_2c

    goto :goto_1c

    .line 55
    :catch_2c
    move-exception v0

    .line 57
    :cond_2d
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    goto :goto_1c
.end method

.method static song(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 83
    const-string v0, "\t"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    .line 84
    invoke-static {v5, v4}, Lcom/gen5w/launcher/render/KmText;->clean([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v3}, Lcom/gen5w/launcher/render/KmText;->clean([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    const/4 v0, 0x2

    invoke-static {v5, v0}, Lcom/gen5w/launcher/render/KmText;->clean([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    .line 85
    const-string v0, "radio"

    const/4 v1, 0x3

    invoke-static {v5, v1}, Lcom/gen5w/launcher/render/KmText;->clean([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 86
    const/4 v1, 0x4

    invoke-static {v5, v1}, Lcom/gen5w/launcher/render/KmText;->clean([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 87
    const/16 v2, 0x5b

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 88
    if-lez v2, :cond_36

    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 89
    :cond_36
    const/4 v2, 0x5

    invoke-static {v5, v2}, Lcom/gen5w/launcher/render/KmText;->clean([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/gen5w/launcher/render/RadioCard;->tune(Ljava/lang/String;)F

    move-result v2

    .line 91
    invoke-static {v1}, Lcom/gen5w/launcher/render/RadioCard;->tune(Ljava/lang/String;)F

    move-result v9

    invoke-static {v9}, Ljava/lang/Float;->isNaN(F)Z

    move-result v9

    if-nez v9, :cond_5e

    const-string v9, "(?i)((FM|AM)\\s*)?[0-9.]+\\s*([MK]HZ)?"

    invoke-virtual {v1, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5e

    .line 92
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v9

    if-eqz v9, :cond_5c

    invoke-static {v1}, Lcom/gen5w/launcher/render/RadioCard;->tune(Ljava/lang/String;)F

    move-result v1

    move v2, v1

    .line 93
    :cond_5c
    const-string v1, ""

    .line 95
    :cond_5e
    const-string v9, "0"

    const/4 v10, 0x6

    invoke-static {v5, v10}, Lcom/gen5w/launcher/render/KmText;->clean([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_92

    :goto_6b
    const/4 v4, 0x7

    invoke-static {v5, v4}, Lcom/gen5w/launcher/render/KmText;->clean([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    const/16 v9, 0x8

    invoke-static {v5, v9}, Lcom/gen5w/launcher/render/KmText;->clean([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/gen5w/launcher/render/RadioCard;->tune(Ljava/lang/String;)F

    move-result v5

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/RadioCard;->update(ZLjava/lang/String;FZLjava/lang/String;F)V

    .line 96
    if-eqz v0, :cond_c6

    .line 97
    invoke-static {v2}, Lcom/gen5w/launcher/render/RadioCard;->tuneText(F)Ljava/lang/String;

    move-result-object v0

    .line 98
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_a0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_94

    const-string v0, "\ub77c\ub514\uc624"

    .line 103
    :goto_91
    return-object v0

    :cond_92
    move v3, v4

    .line 95
    goto :goto_6b

    .line 98
    :cond_94
    const/high16 v0, 0x43480000    # 200.0f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_9d

    const-string v0, "FM \ub77c\ub514\uc624"

    goto :goto_91

    :cond_9d
    const-string v0, "AM \ub77c\ub514\uc624"

    goto :goto_91

    .line 99
    :cond_a0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_a8

    :goto_a6
    move-object v0, v1

    goto :goto_91

    :cond_a8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_a6

    .line 101
    :cond_c6
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_cf

    const-string v0, "\uc7ac\uc0dd \uc911\uc778 \uace1 \uc5c6\uc74c"

    goto :goto_91

    .line 102
    :cond_cf
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_f3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_91

    .line 103
    :cond_f3
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_ff

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_101

    :cond_ff
    move-object v0, v6

    goto :goto_91

    :cond_101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_91
.end method

.method static source(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 107
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    aput-object p0, v0, v1

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmText;->clean([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 108
    const-string v1, "carplay"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v0, "CarPlay"

    .line 113
    :cond_14
    :goto_14
    return-object v0

    .line 109
    :cond_15
    const-string v1, "aa"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    const-string v0, "Android Auto"

    goto :goto_14

    .line 110
    :cond_20
    const-string v1, "bt"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    const-string v0, "\ube14\ub8e8\ud22c\uc2a4"

    goto :goto_14

    .line 111
    :cond_2b
    const-string v1, "usb"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    const-string v0, "USB"

    goto :goto_14

    .line 112
    :cond_36
    const-string v1, "radio"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const-string v0, "\ub77c\ub514\uc624"

    goto :goto_14
.end method


# virtual methods
.method public setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V
    .registers 9

    .prologue
    .line 62
    iget v0, p0, Lcom/gen5w/launcher/render/KmText;->kind:I

    if-eqz v0, :cond_64

    .line 63
    if-nez p1, :cond_1a

    const-string v0, ""

    .line 64
    :goto_8
    iget v1, p0, Lcom/gen5w/launcher/render/KmText;->kind:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1f

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmText;->song(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 65
    :goto_11
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmText;->said:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24

    .line 74
    :goto_19
    return-void

    .line 63
    :cond_1a
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    .line 64
    :cond_1f
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmText;->source(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    .line 66
    :cond_24
    iget v1, p0, Lcom/gen5w/launcher/render/KmText;->kind:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_62

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_62

    .line 67
    new-instance v1, Landroid/text/SpannableString;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  \u00a0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 68
    new-instance v2, Lcom/gen5w/launcher/render/KmText$Arrows;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/render/KmText$Arrows;-><init>(Lcom/gen5w/launcher/render/KmText;)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, 0x3

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 71
    :goto_5c
    iput-object v0, p0, Lcom/gen5w/launcher/render/KmText;->said:Ljava/lang/String;

    .line 73
    :goto_5e
    invoke-super {p0, v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    goto :goto_19

    :cond_62
    move-object v1, v0

    .line 70
    goto :goto_5c

    :cond_64
    move-object v1, p1

    goto :goto_5e
.end method

.class public final Lcom/gen5w/launcher/render/DayTheme;
.super Ljava/lang/Object;
.source "DayTheme.java"


# static fields
.field private static final BKG:Ljava/util/regex/Pattern;

.field private static final COLOR:Ljava/util/regex/Pattern;

.field private static final ICONS:Ljava/util/regex/Pattern;

.field private static volatile checkedAt:J

.field private static volatile day:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 26
    const-string v0, "#([0-9A-Fa-f]{8}|[0-9A-Fa-f]{6})(?![0-9A-Fa-f])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/DayTheme;->COLOR:Ljava/util/regex/Pattern;

    .line 27
    const-string v0, "icons/(teal|white|navy|red|purple)/"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/DayTheme;->ICONS:Ljava/util/regex/Pattern;

    .line 28
    const-string v0, "media/bkg_(teal|white|navy|red|purple)\\.jpg"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/DayTheme;->BKG:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static app()Landroid/content/Context;
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 34
    :try_start_1
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1a} :catch_1b

    .line 36
    :goto_1a
    return-object v0

    .line 35
    :catch_1b
    move-exception v0

    move-object v0, v1

    .line 36
    goto :goto_1a
.end method

.method public static apply(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v8, 0x6

    .line 59
    if-nez p0, :cond_5

    const/4 p0, 0x0

    .line 80
    :cond_4
    :goto_4
    return-object p0

    .line 60
    :cond_5
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/gen5w/launcher/render/DayTheme;->checkedAt:J

    .line 61
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 63
    :try_start_f
    sget-object v0, Lcom/gen5w/launcher/render/DayTheme;->COLOR:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 64
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 65
    :goto_1e
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_7d

    .line 66
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    .line 67
    const/16 v0, 0x10

    invoke-static {v3, v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v4

    .line 68
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-ne v0, v8, :cond_6a

    const-wide v6, 0xff000000L

    or-long/2addr v4, v6

    long-to-int v0, v4

    .line 69
    :goto_3c
    invoke-static {v0}, Lcom/gen5w/launcher/render/DayTheme;->c(I)I

    move-result v0

    .line 70
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v3, v8, :cond_6c

    ushr-int/lit8 v3, v0, 0x18

    const/16 v4, 0xff

    if-ne v3, v4, :cond_6c

    .line 71
    const-string v3, "#%06X"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    const v6, 0xffffff

    and-int/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v5

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 72
    :goto_60
    invoke-static {v0}, Ljava/util/regex/Matcher;->quoteReplacement(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/regex/Matcher;->appendReplacement(Ljava/lang/StringBuffer;Ljava/lang/String;)Ljava/util/regex/Matcher;

    goto :goto_1e

    .line 79
    :catch_68
    move-exception v0

    goto :goto_4

    .line 68
    :cond_6a
    long-to-int v0, v4

    goto :goto_3c

    .line 71
    :cond_6c
    const-string v3, "#%08X"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v5

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_60

    .line 74
    :cond_7d
    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->appendTail(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    .line 75
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 76
    sget-object v1, Lcom/gen5w/launcher/render/DayTheme;->ICONS:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const-string v1, "icons/$1_day/"

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 77
    sget-object v1, Lcom/gen5w/launcher/render/DayTheme;->BKG:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const-string v1, "media/bkg_$1_day.jpg"

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;
    :try_end_9b
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_9b} :catch_68

    move-result-object p0

    goto/16 :goto_4
.end method

.method public static c(I)I
    .registers 2

    .prologue
    .line 86
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v0

    if-nez v0, :cond_7

    .line 87
    :goto_6
    return p0

    :cond_7
    invoke-static {p0}, Lcom/gen5w/launcher/render/DayTheme;->map(I)I

    move-result p0

    goto :goto_6
.end method

.method public static isDay()Z
    .registers 6

    .prologue
    .line 42
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 43
    sget-wide v2, Lcom/gen5w/launcher/render/DayTheme;->checkedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-gtz v2, :cond_16

    sget-wide v2, Lcom/gen5w/launcher/render/DayTheme;->checkedAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_31

    .line 44
    :cond_16
    sput-wide v0, Lcom/gen5w/launcher/render/DayTheme;->checkedAt:J

    .line 46
    :try_start_18
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->app()Landroid/content/Context;

    move-result-object v0

    .line 47
    if-eqz v0, :cond_31

    .line 48
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    .line 49
    const/16 v1, 0x10

    if-ne v0, v1, :cond_34

    const/4 v0, 0x1

    :goto_2f
    sput-boolean v0, Lcom/gen5w/launcher/render/DayTheme;->day:Z
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_31} :catch_36

    .line 54
    :cond_31
    :goto_31
    sget-boolean v0, Lcom/gen5w/launcher/render/DayTheme;->day:Z

    return v0

    .line 49
    :cond_34
    const/4 v0, 0x0

    goto :goto_2f

    .line 51
    :catch_36
    move-exception v0

    goto :goto_31
.end method

.method static map(I)I
    .registers 14

    .prologue
    const/16 v0, 0x64

    const/16 v12, 0x3c

    const/16 v11, 0x80

    .line 91
    sparse-switch p0, :sswitch_data_f6

    .line 100
    ushr-int/lit8 v1, p0, 0x18

    shr-int/lit8 v2, p0, 0x10

    and-int/lit16 v2, v2, 0xff

    shr-int/lit8 v3, p0, 0x8

    and-int/lit16 v3, v3, 0xff

    and-int/lit16 v4, p0, 0xff

    .line 101
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 102
    add-int v7, v2, v3

    add-int/2addr v7, v4

    div-int/lit8 v7, v7, 0x3

    .line 103
    const v8, 0x3e59b3d0    # 0.2126f

    int-to-float v9, v2

    mul-float/2addr v8, v9

    const v9, 0x3f371759    # 0.7152f

    int-to-float v10, v3

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    const v9, 0x3d93dd98    # 0.0722f

    int-to-float v10, v4

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    const/high16 v9, 0x437f0000    # 255.0f

    div-float/2addr v8, v9

    .line 104
    sub-int v6, v5, v6

    const/16 v9, 0x1c

    if-ge v6, v9, :cond_97

    .line 105
    const/16 v5, 0xc8

    if-lt v7, v5, :cond_5e

    shl-int/lit8 v0, v1, 0x18

    const v1, 0x1e252d

    or-int p0, v0, v1

    .line 125
    :cond_4f
    :goto_4f
    :sswitch_4f
    return p0

    .line 92
    :sswitch_50
    const p0, -0x2d261f

    goto :goto_4f

    .line 93
    :sswitch_54
    const p0, -0x51483f

    goto :goto_4f

    .line 94
    :sswitch_58
    const/4 p0, -0x1

    goto :goto_4f

    .line 97
    :sswitch_5a
    const p0, -0xb5a99e

    goto :goto_4f

    .line 106
    :cond_5e
    if-lt v7, v0, :cond_77

    shl-int/lit8 v0, v1, 0x18

    mul-int/lit8 v1, v2, 0x3c

    div-int/lit8 v1, v1, 0x64

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    mul-int/lit8 v1, v3, 0x3c

    div-int/lit8 v1, v1, 0x64

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    mul-int/lit8 v1, v4, 0x3c

    div-int/lit8 v1, v1, 0x64

    or-int p0, v0, v1

    goto :goto_4f

    .line 107
    :cond_77
    if-lt v1, v11, :cond_4f

    .line 108
    const/16 v0, 0x1e

    if-ge v7, v0, :cond_85

    shl-int/lit8 v0, v1, 0x18

    const v1, 0xfdfefe

    or-int p0, v0, v1

    goto :goto_4f

    .line 109
    :cond_85
    if-ge v7, v12, :cond_8f

    shl-int/lit8 v0, v1, 0x18

    const v1, 0xeef1f5

    or-int p0, v0, v1

    goto :goto_4f

    .line 110
    :cond_8f
    shl-int/lit8 v0, v1, 0x18

    const v1, 0xd5dce3

    or-int p0, v0, v1

    goto :goto_4f

    .line 112
    :cond_97
    const/16 v6, 0x78

    if-ge v5, v6, :cond_c1

    if-lt v1, v11, :cond_c1

    .line 113
    if-ge v5, v12, :cond_be

    const/16 v0, 0x5f

    .line 114
    :goto_a1
    rsub-int v5, v2, 0xff

    mul-int/2addr v5, v0

    div-int/lit8 v5, v5, 0x64

    add-int/2addr v2, v5

    .line 115
    rsub-int v5, v3, 0xff

    mul-int/2addr v5, v0

    div-int/lit8 v5, v5, 0x64

    add-int/2addr v3, v5

    .line 116
    rsub-int v5, v4, 0xff

    mul-int/2addr v0, v5

    div-int/lit8 v0, v0, 0x64

    add-int/2addr v0, v4

    .line 117
    shl-int/lit8 v1, v1, 0x18

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v1, v2

    shl-int/lit8 v2, v3, 0x8

    or-int/2addr v1, v2

    or-int p0, v1, v0

    goto :goto_4f

    .line 113
    :cond_be
    const/16 v0, 0x48

    goto :goto_a1

    .line 120
    :cond_c1
    const v5, 0x3f333333    # 0.7f

    cmpl-float v5, v8, v5

    if-lez v5, :cond_e9

    const/16 v0, 0x37

    .line 121
    :cond_ca
    :goto_ca
    mul-int/2addr v2, v0

    div-int/lit8 v2, v2, 0x64

    .line 122
    mul-int/2addr v3, v0

    div-int/lit8 v3, v3, 0x64

    .line 123
    mul-int/2addr v0, v4

    div-int/lit8 v4, v0, 0x64

    .line 124
    if-ge v1, v11, :cond_f3

    const/16 v0, 0xff

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 125
    :goto_dd
    shl-int/lit8 v0, v0, 0x18

    shl-int/lit8 v1, v2, 0x10

    or-int/2addr v0, v1

    shl-int/lit8 v1, v3, 0x8

    or-int/2addr v0, v1

    or-int p0, v0, v4

    goto/16 :goto_4f

    .line 120
    :cond_e9
    const v5, 0x3ecccccd    # 0.4f

    cmpl-float v5, v8, v5

    if-lez v5, :cond_ca

    const/16 v0, 0x3a

    goto :goto_ca

    :cond_f3
    move v0, v1

    goto :goto_dd

    .line 91
    nop

    :sswitch_data_f6
    .sparse-switch
        -0xf5f2ef -> :sswitch_58
        -0xe5ded7 -> :sswitch_50
        -0xcb2c66 -> :sswitch_4f
        -0xc74207 -> :sswitch_4f
        -0xc5bbb0 -> :sswitch_54
        -0x9f5a05 -> :sswitch_4f
        -0x587405 -> :sswitch_4f
        -0x362e27 -> :sswitch_5a
        -0x178606 -> :sswitch_4f
        -0x78e8e -> :sswitch_4f
        -0x46dc3 -> :sswitch_4f
    .end sparse-switch
.end method

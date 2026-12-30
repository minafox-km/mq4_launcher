.class public final Lkm/mq4/side/Theme;
.super Ljava/lang/Object;
.source "Theme.java"


# static fields
.field private static final LINES:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAP:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final NIGHT:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final OUT:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final PANEL:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final TRACKS:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static volatile day:Z


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .prologue
    const v6, -0xe95cb6

    const v5, -0xe9e3dd

    const/4 v0, 0x0

    const v4, -0xb0907

    const v3, -0x20202

    .line 30
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lkm/mq4/side/Theme;->MAP:Ljava/util/HashMap;

    .line 31
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Lkm/mq4/side/Theme;->OUT:Ljava/util/HashSet;

    .line 33
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lkm/mq4/side/Theme;->NIGHT:Ljava/util/HashMap;

    .line 42
    const v1, -0xf5f2ef

    const v2, -0x120f0c

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 43
    const v1, -0xf5f1ed

    const v2, -0x120f0c

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 44
    const v1, -0xfaf8f6

    const v2, -0x1b1713

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 46
    const v1, -0xf1ede9

    invoke-static {v1, v3}, Lkm/mq4/side/Theme;->m(II)V

    .line 47
    const v1, -0xefeae4

    invoke-static {v1, v3}, Lkm/mq4/side/Theme;->m(II)V

    .line 48
    const v1, -0xeeeae6

    invoke-static {v1, v3}, Lkm/mq4/side/Theme;->m(II)V

    .line 49
    const v1, -0xede8e3

    invoke-static {v1, v3}, Lkm/mq4/side/Theme;->m(II)V

    .line 50
    const v1, -0xece6e0

    invoke-static {v1, v3}, Lkm/mq4/side/Theme;->m(II)V

    .line 51
    const v1, -0xebe5df

    invoke-static {v1, v3}, Lkm/mq4/side/Theme;->m(II)V

    .line 52
    const v1, -0xebe5de

    invoke-static {v1, v3}, Lkm/mq4/side/Theme;->m(II)V

    .line 53
    const v1, -0xe9e4df

    invoke-static {v1, v3}, Lkm/mq4/side/Theme;->m(II)V

    .line 54
    const v1, -0xe1dad3

    invoke-static {v1, v3}, Lkm/mq4/side/Theme;->m(II)V

    .line 55
    const v1, -0xe7dfd6

    invoke-static {v1, v4}, Lkm/mq4/side/Theme;->m(II)V

    .line 56
    const v1, -0xe5dfd9

    invoke-static {v1, v4}, Lkm/mq4/side/Theme;->m(II)V

    .line 57
    const v1, -0xe5ded6

    invoke-static {v1, v4}, Lkm/mq4/side/Theme;->m(II)V

    .line 58
    const v1, -0xe4ded8

    invoke-static {v1, v4}, Lkm/mq4/side/Theme;->m(II)V

    .line 59
    const v1, -0xe2d7cd

    invoke-static {v1, v4}, Lkm/mq4/side/Theme;->m(II)V

    .line 61
    const v1, -0xe5ded7

    const v2, -0x231d18

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 62
    const v1, -0xe5ddd5

    const v2, -0x231d18

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 64
    const v1, -0xdcd5ce

    const v2, -0x1c1713

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 65
    const v1, -0xdcd4cc

    const v2, -0x1c1713

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 66
    const v1, -0xdbcfc3

    const v2, -0x221c16

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 67
    const v1, -0xd7cdc3

    const v2, -0x221c16

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 68
    const v1, -0xd5ccc3

    const v2, -0x29221c

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 69
    const v1, -0xd4cac0

    const v2, -0x29221c

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 70
    const v1, -0xd1c5b9

    const v2, -0x2f2720

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 72
    const v1, -0xc5bbb0

    const v2, -0x463d34

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 73
    const v1, -0xb8ada1

    const v2, -0x564c42

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 74
    const v1, -0xb5aa9d

    const v2, -0x564c42

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 76
    const v1, -0x918579

    const v2, -0xada296

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 77
    const v1, -0x827569

    const v2, -0xada296

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 78
    const v1, -0x75695d

    const v2, -0xa99d91

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 80
    const v1, -0x3b322a

    const v2, -0xc5bbb0

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 81
    const v1, -0x2f2720

    const v2, -0xcdc4bb

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 82
    const v1, -0x271f18

    const v2, -0xd5cdc4

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 83
    const v1, -0x17120e

    const v2, -0xe1dad3

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 84
    const v1, -0xd0a08

    invoke-static {v1, v5}, Lkm/mq4/side/Theme;->m(II)V

    .line 85
    const/4 v1, -0x1

    invoke-static {v1, v5}, Lkm/mq4/side/Theme;->m(II)V

    .line 87
    const v1, -0x94d5d0

    const v2, -0xc3a38

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 88
    const v1, -0xc5e2de

    const v2, -0x92624

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 89
    const v1, -0xebcfd3

    const v2, -0x321116

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 90
    const v1, -0xe6cfd4

    const v2, -0x2c1118

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 91
    const v1, -0xd1dbe7

    const v2, -0xb1b2e

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 93
    const v1, 0x14ffffff

    const/high16 v2, 0x14000000

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 95
    const v1, -0x1ab7c1

    const v2, -0x1ab7c1

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 96
    invoke-static {v6, v6}, Lkm/mq4/side/Theme;->m(II)V

    .line 97
    const v1, -0x23d9da

    const v2, -0x23d9da

    invoke-static {v1, v2}, Lkm/mq4/side/Theme;->m(II)V

    .line 98
    sget-object v1, Lkm/mq4/side/Theme;->NIGHT:Ljava/util/HashMap;

    const v2, -0x918579

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, -0x786b5f

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Lkm/mq4/side/Theme;->PANEL:Ljava/util/HashSet;

    .line 122
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Lkm/mq4/side/Theme;->LINES:Ljava/util/HashSet;

    .line 123
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    sput-object v1, Lkm/mq4/side/Theme;->TRACKS:Ljava/util/HashSet;

    .line 125
    const/4 v1, 0x3

    new-array v2, v1, [I

    fill-array-data v2, :array_200

    array-length v3, v2

    move v1, v0

    :goto_1c0
    if-ge v1, v3, :cond_1d0

    aget v4, v2, v1

    sget-object v5, Lkm/mq4/side/Theme;->PANEL:Ljava/util/HashSet;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1c0

    .line 126
    :cond_1d0
    const/4 v1, 0x6

    new-array v2, v1, [I

    fill-array-data v2, :array_20a

    array-length v3, v2

    move v1, v0

    :goto_1d8
    if-ge v1, v3, :cond_1e8

    aget v4, v2, v1

    sget-object v5, Lkm/mq4/side/Theme;->LINES:Ljava/util/HashSet;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1d8

    .line 127
    :cond_1e8
    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_21a

    array-length v2, v1

    :goto_1ef
    if-ge v0, v2, :cond_1ff

    aget v3, v1, v0

    sget-object v4, Lkm/mq4/side/Theme;->TRACKS:Ljava/util/HashSet;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_1ef

    .line 128
    :cond_1ff
    return-void

    .line 125
    :array_200
    .array-data 4
        -0xf5f2ef
        -0xf5f1ed
        -0xfaf8f6
    .end array-data

    .line 126
    :array_20a
    .array-data 4
        -0xdcd5ce
        -0xdbcfc3
        -0xd7cdc3
        -0xd5ccc3
        -0xd4cac0
        -0xd1c5b9
    .end array-data

    .line 127
    :array_21a
    .array-data 4
        -0xe5ded7
        -0xe5ddd5
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static base(I)I
    .registers 11

    .prologue
    const/16 v9, 0xf0

    const/16 v1, 0x64

    .line 154
    sget-boolean v0, Lkm/mq4/side/Theme;->day:Z

    if-nez v0, :cond_1b

    .line 155
    sget-object v0, Lkm/mq4/side/Theme;->NIGHT:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 156
    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 185
    :cond_1a
    :goto_1a
    return p0

    .line 158
    :cond_1b
    sget-object v0, Lkm/mq4/side/Theme;->MAP:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 159
    if-eqz v0, :cond_2e

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_1a

    .line 160
    :cond_2e
    sget-object v0, Lkm/mq4/side/Theme;->OUT:Ljava/util/HashSet;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 161
    ushr-int/lit8 v2, p0, 0x18

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v3, v0, 0xff

    shr-int/lit8 v0, p0, 0x8

    and-int/lit16 v4, v0, 0xff

    and-int/lit16 v5, p0, 0xff

    .line 162
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 163
    add-int v7, v3, v4

    add-int/2addr v7, v5

    div-int/lit8 v7, v7, 0x3

    .line 164
    sub-int v6, v0, v6

    const/16 v8, 0x1c

    if-ge v6, v8, :cond_9d

    .line 165
    const/16 v0, 0xc8

    if-lt v7, v0, :cond_6d

    shl-int/lit8 v0, v2, 0x18

    const v1, 0x161c23

    or-int p0, v0, v1

    goto :goto_1a

    .line 166
    :cond_6d
    if-lt v7, v1, :cond_86

    shl-int/lit8 v0, v2, 0x18

    mul-int/lit8 v1, v3, 0x3e

    div-int/lit8 v1, v1, 0x64

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    mul-int/lit8 v1, v4, 0x3e

    div-int/lit8 v1, v1, 0x64

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    mul-int/lit8 v1, v5, 0x3e

    div-int/lit8 v1, v1, 0x64

    or-int p0, v0, v1

    goto :goto_1a

    .line 167
    :cond_86
    if-lt v2, v9, :cond_1a

    .line 168
    const/16 v0, 0x16

    if-ge v7, v0, :cond_90

    const p0, -0x120f0c

    goto :goto_1a

    .line 169
    :cond_90
    const/16 v0, 0x30

    if-ge v7, v0, :cond_98

    const p0, -0xb0907

    goto :goto_1a

    .line 170
    :cond_98
    const p0, -0x362f28

    goto/16 :goto_1a

    .line 172
    :cond_9d
    if-lt v2, v9, :cond_c4

    const/16 v6, 0x46

    if-ge v0, v6, :cond_c4

    .line 173
    rsub-int v0, v3, 0xff

    mul-int/lit8 v0, v0, 0x52

    div-int/lit8 v0, v0, 0x64

    add-int/2addr v0, v3

    .line 174
    rsub-int v1, v4, 0xff

    mul-int/lit8 v1, v1, 0x52

    div-int/lit8 v1, v1, 0x64

    add-int/2addr v1, v4

    .line 175
    rsub-int v2, v5, 0xff

    mul-int/lit8 v2, v2, 0x52

    div-int/lit8 v2, v2, 0x64

    add-int/2addr v2, v5

    .line 176
    const/high16 v3, -0x1000000

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr v0, v3

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    or-int p0, v0, v2

    goto/16 :goto_1a

    .line 179
    :cond_c4
    const v0, 0x3e59b3d0    # 0.2126f

    int-to-float v6, v3

    mul-float/2addr v0, v6

    const v6, 0x3f371759    # 0.7152f

    int-to-float v7, v4

    mul-float/2addr v6, v7

    add-float/2addr v0, v6

    const v6, 0x3d93dd98    # 0.0722f

    int-to-float v7, v5

    mul-float/2addr v6, v7

    add-float/2addr v0, v6

    const/high16 v6, 0x437f0000    # 255.0f

    div-float/2addr v0, v6

    .line 180
    const v6, 0x3f333333    # 0.7f

    cmpl-float v6, v0, v6

    if-lez v6, :cond_104

    const/16 v0, 0x37

    .line 181
    :goto_e1
    mul-int v1, v3, v0

    div-int/lit8 v1, v1, 0x64

    .line 182
    mul-int v3, v4, v0

    div-int/lit8 v3, v3, 0x64

    .line 183
    mul-int/2addr v0, v5

    div-int/lit8 v4, v0, 0x64

    .line 184
    const/16 v0, 0x80

    if-ge v2, v0, :cond_110

    const/16 v0, 0xff

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 185
    :goto_f8
    shl-int/lit8 v0, v0, 0x18

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    shl-int/lit8 v1, v3, 0x8

    or-int/2addr v0, v1

    or-int p0, v0, v4

    goto/16 :goto_1a

    .line 180
    :cond_104
    const v6, 0x3ecccccd    # 0.4f

    cmpl-float v0, v0, v6

    if-lez v0, :cond_10e

    const/16 v0, 0x3a

    goto :goto_e1

    :cond_10e
    move v0, v1

    goto :goto_e1

    :cond_110
    move v0, v2

    goto :goto_f8
.end method

.method public static bg(Landroid/view/View;I)V
    .registers 3

    .prologue
    .line 198
    invoke-static {p1}, Lkm/mq4/side/Theme;->c(I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 199
    return-void
.end method

.method public static c(I)I
    .registers 6

    .prologue
    .line 133
    ushr-int/lit8 v0, p0, 0x18

    .line 134
    sget-object v1, Lkm/mq4/side/Theme;->PANEL:Ljava/util/HashSet;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    const/4 v0, 0x0

    .line 150
    :goto_f
    return v0

    .line 135
    :cond_10
    const v1, -0xebe5de

    if-ne p0, v1, :cond_21

    sget-boolean v0, Lkm/mq4/side/Theme;->day:Z

    if-eqz v0, :cond_1d

    const v0, -0x8000001

    goto :goto_f

    :cond_1d
    const v0, -0xdebdbda

    goto :goto_f

    .line 136
    :cond_21
    sget-object v1, Lkm/mq4/side/Theme;->TRACKS:Ljava/util/HashSet;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_39

    sget-boolean v0, Lkm/mq4/side/Theme;->day:Z

    if-eqz v0, :cond_35

    const v0, 0x1a0f172a

    goto :goto_f

    :cond_35
    const v0, 0x1cffffff

    goto :goto_f

    .line 137
    :cond_39
    sget-object v1, Lkm/mq4/side/Theme;->LINES:Ljava/util/HashSet;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_51

    sget-boolean v0, Lkm/mq4/side/Theme;->day:Z

    if-eqz v0, :cond_4d

    const v0, 0x240f172a

    goto :goto_f

    :cond_4d
    const v0, 0x2bffffff

    goto :goto_f

    .line 138
    :cond_51
    const v1, -0xcb2c66

    if-eq p0, v1, :cond_5b

    const v1, -0xc74207

    if-ne p0, v1, :cond_5d

    :cond_5b
    move v0, p0

    goto :goto_f

    .line 139
    :cond_5d
    const v1, -0x17120e

    if-ne p0, v1, :cond_6e

    sget-boolean v0, Lkm/mq4/side/Theme;->day:Z

    if-eqz v0, :cond_6a

    const v0, -0xe1dad3

    goto :goto_f

    :cond_6a
    const v0, -0x1d1710

    goto :goto_f

    .line 140
    :cond_6e
    const v1, -0xd02c3c

    if-ne p0, v1, :cond_76

    const p0, -0xcb2c67

    .line 141
    :cond_76
    const v1, -0xebcfd3

    if-eq p0, v1, :cond_8f

    const v1, -0xe6cfd4

    if-eq p0, v1, :cond_8f

    const v1, -0xc5e2de

    if-eq p0, v1, :cond_8f

    const v1, -0x94d5d0

    if-eq p0, v1, :cond_8f

    const v1, -0xd1dbe7

    if-ne p0, v1, :cond_a3

    .line 142
    :cond_8f
    invoke-static {p0}, Lkm/mq4/side/Theme;->base(I)I

    move-result v1

    .line 143
    sget-boolean v0, Lkm/mq4/side/Theme;->day:Z

    if-eqz v0, :cond_a0

    const/high16 v0, -0x34000000    # -3.3554432E7f

    :goto_99
    const v2, 0xffffff

    and-int/2addr v1, v2

    or-int/2addr v0, v1

    goto/16 :goto_f

    :cond_a0
    const/high16 v0, -0x67000000

    goto :goto_99

    .line 145
    :cond_a3
    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 v3, p0, 0xff

    .line 146
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 147
    const/16 v2, 0xff

    if-ne v0, v2, :cond_d9

    const/16 v0, 0x3c

    if-ge v4, v0, :cond_d9

    sub-int v0, v4, v1

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_d9

    .line 148
    sget-boolean v0, Lkm/mq4/side/Theme;->day:Z

    if-eqz v0, :cond_d4

    const v0, 0xe0f172a

    goto/16 :goto_f

    :cond_d4
    const v0, 0x13ffffff

    goto/16 :goto_f

    .line 150
    :cond_d9
    invoke-static {p0}, Lkm/mq4/side/Theme;->base(I)I

    move-result v0

    goto/16 :goto_f
.end method

.method public static gdColor(Landroid/graphics/drawable/GradientDrawable;I)V
    .registers 3

    .prologue
    .line 202
    invoke-static {p1}, Lkm/mq4/side/Theme;->c(I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 203
    return-void
.end method

.method public static gdStroke(Landroid/graphics/drawable/GradientDrawable;II)V
    .registers 4

    .prologue
    .line 206
    invoke-static {p2}, Lkm/mq4/side/Theme;->c(I)I

    move-result v0

    invoke-virtual {p0, p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 207
    return-void
.end method

.method public static isDay()Z
    .registers 1

    .prologue
    .line 117
    sget-boolean v0, Lkm/mq4/side/Theme;->day:Z

    return v0
.end method

.method private static m(II)V
    .registers 5

    .prologue
    .line 36
    sget-object v0, Lkm/mq4/side/Theme;->MAP:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    sget-object v0, Lkm/mq4/side/Theme;->OUT:Ljava/util/HashSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 38
    return-void
.end method

.method public static paint(Landroid/graphics/Paint;I)V
    .registers 3

    .prologue
    .line 190
    invoke-static {p1}, Lkm/mq4/side/Theme;->c(I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 191
    return-void
.end method

.method public static text(Landroid/widget/TextView;I)V
    .registers 3

    .prologue
    .line 194
    invoke-static {p1}, Lkm/mq4/side/Theme;->c(I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 195
    return-void
.end method

.method public static update(Landroid/content/Context;)Z
    .registers 5

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 105
    sget-boolean v0, Lkm/mq4/side/Theme;->day:Z

    .line 107
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v0, v3, Landroid/content/res/Configuration;->uiMode:I
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_e} :catch_20

    and-int/lit8 v0, v0, 0x30

    .line 108
    const/16 v3, 0x10

    if-ne v0, v3, :cond_1c

    move v0, v1

    .line 111
    :goto_15
    sget-boolean v3, Lkm/mq4/side/Theme;->day:Z

    if-eq v0, v3, :cond_1e

    .line 112
    :goto_19
    sput-boolean v0, Lkm/mq4/side/Theme;->day:Z

    .line 113
    return v1

    :cond_1c
    move v0, v2

    .line 108
    goto :goto_15

    :cond_1e
    move v1, v2

    .line 111
    goto :goto_19

    .line 109
    :catch_20
    move-exception v3

    goto :goto_15
.end method

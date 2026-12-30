.class final Lcom/gen5w/launcher/EngineRemote$Panel;
.super Landroid/widget/FrameLayout;
.source "EngineRemote.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/EngineRemote;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Panel"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/EngineRemote$Panel$IntSetter;
    }
.end annotation


# instance fields
.field private final accent:I

.field private bass:Landroid/widget/SeekBar;

.field private bovBody:Landroid/widget/LinearLayout;

.field private bovOn:Z

.field private bovSeg:[Landroid/widget/TextView;

.field private bovSw:Landroid/widget/TextView;

.field private bovVol:Landroid/widget/SeekBar;

.field private carSeg:[Landroid/widget/TextView;

.field private final ctx:Landroid/content/Context;

.field private final onClose:Ljava/lang/Runnable;

.field private popBody:Landroid/widget/LinearLayout;

.field private popFreq:Landroid/widget/SeekBar;

.field private popOn:Z

.field private popSeg:[Landroid/widget/TextView;

.field private popSw:Landroid/widget/TextView;

.field private popVol:Landroid/widget/SeekBar;

.field private vol:Landroid/widget/SeekBar;


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/lang/Runnable;)V
    .registers 19

    move-object v6, p0

    .line 104
    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    .line 99
    iput-boolean v7, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->bovOn:Z

    iput-boolean v7, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->popOn:Z

    move-object/from16 v0, p1

    .line 105
    iput-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->ctx:Landroid/content/Context;

    move-object/from16 v0, p3

    .line 106
    iput-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->onClose:Ljava/lang/Runnable;

    const/high16 v0, -0x1000000

    or-int v0, p2, v0

    .line 107
    iput v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->accent:I

    const/high16 v0, -0x34000000    # -3.3554432E7f

    .line 108
    invoke-virtual {v6, v0}, Lcom/gen5w/launcher/EngineRemote$Panel;->setBackgroundColor(I)V

    .line 109
    invoke-virtual {v6, v7}, Lcom/gen5w/launcher/EngineRemote$Panel;->setClickable(Z)V

    .line 110
    new-instance v0, Lcom/gen5w/launcher/EngineRemote$Panel$1;

    invoke-direct {v0, v6}, Lcom/gen5w/launcher/EngineRemote$Panel$1;-><init>(Lcom/gen5w/launcher/EngineRemote$Panel;)V

    invoke-virtual {v6, v0}, Lcom/gen5w/launcher/EngineRemote$Panel;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->ctx:Landroid/content/Context;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 118
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x18

    const/16 v1, 0x24

    .line 119
    invoke-virtual {v8, v1, v0, v1, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 120
    iget v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->accent:I

    const/4 v2, 0x2

    const v3, -0xfefece8

    const/high16 v4, 0x41e00000    # 28.0f

    invoke-static {v3, v0, v4, v2}, Lcom/gen5w/launcher/EngineRemote$Panel;->round(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 121
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 122
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v9, -0x2

    const/16 v3, 0x618

    invoke-direct {v0, v3, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x11

    .line 123
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 124
    invoke-virtual {v6, v8, v0}, Lcom/gen5w/launcher/EngineRemote$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v4, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    .line 127
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v4, "\uc5d4\uc9c4 \uc0ac\uc6b4\ub4dc \uc124\uc815"

    const/4 v5, -0x1

    const/16 v10, 0x22

    .line 128
    invoke-direct {v6, v4, v10, v5, v7}, Lcom/gen5w/launcher/EngineRemote$Panel;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v11, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "\u00d7"

    const v10, -0x17120e

    .line 130
    invoke-direct {v6, v4, v1, v10, v11}, Lcom/gen5w/launcher/EngineRemote$Panel;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 131
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    const v3, -0xe1dcd4

    const v4, -0xc6beb2

    const/high16 v10, 0x41800000    # 16.0f

    .line 132
    invoke-static {v3, v4, v10, v2}, Lcom/gen5w/launcher/EngineRemote$Panel;->round(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string v2, "\ub2eb\uae30"

    .line 133
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 134
    new-instance v2, Lcom/gen5w/launcher/EngineRemote$Panel$2;

    invoke-direct {v2, v6}, Lcom/gen5w/launcher/EngineRemote$Panel$2;-><init>(Lcom/gen5w/launcher/EngineRemote$Panel;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x44

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->ctx:Landroid/content/Context;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 144
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v12, 0x12

    .line 146
    iput v12, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 147
    invoke-virtual {v8, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    invoke-direct {v6, v10, v11}, Lcom/gen5w/launcher/EngineRemote$Panel;->column(Landroid/widget/LinearLayout;Z)Landroid/widget/LinearLayout;

    move-result-object v13

    const-string v0, "\uc5d4\uc9c4\uc74c"

    const/4 v14, 0x0

    .line 151
    invoke-direct {v6, v0, v14}, Lcom/gen5w/launcher/EngineRemote$Panel;->head(Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "car"

    .line 152
    invoke-direct {v6, v13, v0}, Lcom/gen5w/launcher/EngineRemote$Panel;->seg(Landroid/widget/LinearLayout;Ljava/lang/String;)[Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->carSeg:[Landroid/widget/TextView;

    const-string v2, "\uc804\uccb4 \ubcfc\ub968"

    const-string v4, "%"

    const-string v5, "vol"

    const/16 v3, 0x12c

    move-object v0, v6

    move-object v1, v13

    .line 153
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/EngineRemote$Panel;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Landroid/widget/SeekBar;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->vol:Landroid/widget/SeekBar;

    const-string v2, "\uc911\uc800\uc74c"

    const-string v4, " dB"

    const-string v5, "bass"

    const/16 v3, 0xc

    move-object v0, v6

    .line 154
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/EngineRemote$Panel;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Landroid/widget/SeekBar;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->bass:Landroid/widget/SeekBar;

    .line 157
    invoke-direct {v6, v10, v7}, Lcom/gen5w/launcher/EngineRemote$Panel;->column(Landroid/widget/LinearLayout;Z)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 158
    invoke-direct {v6}, Lcom/gen5w/launcher/EngineRemote$Panel;->sw()Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->bovSw:Landroid/widget/TextView;

    const-string v1, "\ube14\ub85c\uc6b0\uc624\ud504 (BOV)"

    .line 159
    iget-object v2, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->bovSw:Landroid/widget/TextView;

    invoke-direct {v6, v1, v2}, Lcom/gen5w/launcher/EngineRemote$Panel;->head(Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 160
    invoke-direct {v6, v0}, Lcom/gen5w/launcher/EngineRemote$Panel;->body(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->bovBody:Landroid/widget/LinearLayout;

    .line 161
    iget-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->bovBody:Landroid/widget/LinearLayout;

    const-string v1, "bov_src"

    invoke-direct {v6, v0, v1}, Lcom/gen5w/launcher/EngineRemote$Panel;->seg(Landroid/widget/LinearLayout;Ljava/lang/String;)[Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->bovSeg:[Landroid/widget/TextView;

    .line 162
    iget-object v1, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->bovBody:Landroid/widget/LinearLayout;

    const-string v2, "\ubcfc\ub968"

    const-string v4, "%"

    const-string v5, "bov_vol"

    const/16 v3, 0xc8

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/EngineRemote$Panel;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Landroid/widget/SeekBar;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->bovVol:Landroid/widget/SeekBar;

    .line 163
    iget-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->bovSw:Landroid/widget/TextView;

    new-instance v1, Lcom/gen5w/launcher/EngineRemote$Panel$3;

    invoke-direct {v1, v6}, Lcom/gen5w/launcher/EngineRemote$Panel$3;-><init>(Lcom/gen5w/launcher/EngineRemote$Panel;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 173
    invoke-direct {v6, v10, v7}, Lcom/gen5w/launcher/EngineRemote$Panel;->column(Landroid/widget/LinearLayout;Z)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 174
    invoke-direct {v6}, Lcom/gen5w/launcher/EngineRemote$Panel;->sw()Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->popSw:Landroid/widget/TextView;

    const-string v1, "\ud31d\ucf58 \u00b7 \ud06c\ub798\ud074"

    .line 175
    iget-object v2, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->popSw:Landroid/widget/TextView;

    invoke-direct {v6, v1, v2}, Lcom/gen5w/launcher/EngineRemote$Panel;->head(Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    invoke-direct {v6, v0}, Lcom/gen5w/launcher/EngineRemote$Panel;->body(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->popBody:Landroid/widget/LinearLayout;

    .line 177
    iget-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->popBody:Landroid/widget/LinearLayout;

    const-string v1, "pop_src"

    invoke-direct {v6, v0, v1}, Lcom/gen5w/launcher/EngineRemote$Panel;->seg(Landroid/widget/LinearLayout;Ljava/lang/String;)[Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->popSeg:[Landroid/widget/TextView;

    .line 178
    iget-object v1, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->popBody:Landroid/widget/LinearLayout;

    const-string v2, "\ubcfc\ub968"

    const-string v4, "%"

    const-string v5, "pop_vol"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/EngineRemote$Panel;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Landroid/widget/SeekBar;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->popVol:Landroid/widget/SeekBar;

    .line 179
    iget-object v1, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->popBody:Landroid/widget/LinearLayout;

    const-string v2, "\ube48\ub3c4"

    const-string v4, "%"

    const-string v5, "pop_freq"

    const/16 v3, 0x64

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/EngineRemote$Panel;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Landroid/widget/SeekBar;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->popFreq:Landroid/widget/SeekBar;

    .line 180
    iget-object v0, v6, Lcom/gen5w/launcher/EngineRemote$Panel;->popSw:Landroid/widget/TextView;

    new-instance v1, Lcom/gen5w/launcher/EngineRemote$Panel$4;

    invoke-direct {v1, v6}, Lcom/gen5w/launcher/EngineRemote$Panel$4;-><init>(Lcom/gen5w/launcher/EngineRemote$Panel;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v0, "\ucf1c\uae30/\ub044\uae30\ub294 \uac00\uc6b4\ub370 \uc18d\ub3c4\uacc4\ub97c \ub204\ub974\uc138\uc694. \uc124\uc815\uc740 \uc0ac\uc774\ub4dc \ub7f0\ucc98\uc640 \uac19\uc774 \uc4f0\uc5ec\uc694."

    const/16 v1, 0x14

    const v2, -0x655b4e

    .line 189
    invoke-direct {v6, v0, v1, v2, v11}, Lcom/gen5w/launcher/EngineRemote$Panel;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 190
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 192
    iput v12, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 193
    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    invoke-virtual {v6, v14}, Lcom/gen5w/launcher/EngineRemote$Panel;->apply(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/EngineRemote$Panel;)V
    .registers 1

    .line 87
    invoke-direct {p0}, Lcom/gen5w/launcher/EngineRemote$Panel;->close()V

    return-void
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/EngineRemote$Panel;)Z
    .registers 1

    .line 87
    iget-boolean p0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->bovOn:Z

    return p0
.end method

.method static synthetic access$102(Lcom/gen5w/launcher/EngineRemote$Panel;Z)Z
    .registers 2

    .line 87
    iput-boolean p1, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->bovOn:Z

    return p1
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/EngineRemote$Panel;)Landroid/widget/TextView;
    .registers 1

    .line 87
    iget-object p0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->bovSw:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/EngineRemote$Panel;)Landroid/widget/LinearLayout;
    .registers 1

    .line 87
    iget-object p0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->bovBody:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/EngineRemote$Panel;Landroid/widget/TextView;Landroid/widget/LinearLayout;Z)V
    .registers 4

    .line 87
    invoke-direct {p0, p1, p2, p3}, Lcom/gen5w/launcher/EngineRemote$Panel;->paintSw(Landroid/widget/TextView;Landroid/widget/LinearLayout;Z)V

    return-void
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/EngineRemote$Panel;)Landroid/content/Context;
    .registers 1

    .line 87
    iget-object p0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$600(Lcom/gen5w/launcher/EngineRemote$Panel;)Z
    .registers 1

    .line 87
    iget-boolean p0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->popOn:Z

    return p0
.end method

.method static synthetic access$602(Lcom/gen5w/launcher/EngineRemote$Panel;Z)Z
    .registers 2

    .line 87
    iput-boolean p1, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->popOn:Z

    return p1
.end method

.method static synthetic access$700(Lcom/gen5w/launcher/EngineRemote$Panel;)Landroid/widget/TextView;
    .registers 1

    .line 87
    iget-object p0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->popSw:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/gen5w/launcher/EngineRemote$Panel;)Landroid/widget/LinearLayout;
    .registers 1

    .line 87
    iget-object p0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->popBody:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$900(Lcom/gen5w/launcher/EngineRemote$Panel;[Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 3

    .line 87
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/EngineRemote$Panel;->paintSeg([Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method private body(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .registers 4

    .line 243
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 244
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 245
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private close()V
    .registers 2

    const/16 v0, 0x8

    .line 200
    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/EngineRemote$Panel;->setVisibility(I)V

    .line 201
    iget-object v0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->onClose:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private column(Landroid/widget/LinearLayout;Z)Landroid/widget/LinearLayout;
    .registers 9

    .line 232
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 233
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x12

    const/16 v2, 0x16

    const/16 v3, 0x10

    .line 234
    invoke-virtual {v0, v2, v3, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v2, -0xe9e4dd

    const v3, -0xd5cec4

    const/high16 v4, 0x41a00000    # 20.0f

    const/4 v5, 0x2

    .line 235
    invoke-static {v2, v3, v4, v5}, Lcom/gen5w/launcher/EngineRemote$Panel;->round(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 236
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-eqz p2, :cond_31

    .line 237
    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 238
    :cond_31
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private head(Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;
    .registers 8

    .line 250
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    .line 251
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v1, 0x38

    .line 252
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/16 v1, 0x1a

    const/4 v2, -0x1

    const/4 v3, 0x1

    .line 253
    invoke-direct {p0, p1, v1, v2, v3}, Lcom/gen5w/launcher/EngineRemote$Panel;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p2, :cond_33

    .line 255
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x64

    const/16 v2, 0x32

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_33
    return-object v0
.end method

.method private paintSeg([Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 10

    .line 312
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_37

    aget-object v2, p1, v1

    .line 313
    invoke-virtual {v2}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    const v4, -0xf4f2ee

    goto :goto_17

    :cond_14
    const v4, -0x1a1610

    .line 314
    :goto_17
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v3, :cond_1f

    .line 315
    iget v4, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->accent:I

    goto :goto_22

    :cond_1f
    const v4, -0xe1dcd4

    :goto_22
    if-eqz v3, :cond_27

    iget v3, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->accent:I

    goto :goto_2a

    :cond_27
    const v3, -0xc6beb2

    :goto_2a
    const/high16 v5, 0x41800000    # 16.0f

    const/4 v6, 0x2

    invoke-static {v4, v3, v5, v6}, Lcom/gen5w/launcher/EngineRemote$Panel;->round(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_37
    return-void
.end method

.method private paintSw(Landroid/widget/TextView;Landroid/widget/LinearLayout;Z)V
    .registers 7

    if-eqz p3, :cond_5

    const-string v0, "\ucf1c\uc9d0"

    goto :goto_7

    :cond_5
    const-string v0, "\uaebc\uc9d0"

    .line 267
    :goto_7
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_10

    const v0, -0xf4f2ee

    goto :goto_13

    :cond_10
    const v0, -0x3b322a

    .line 268
    :goto_13
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p3, :cond_1b

    .line 269
    iget v0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->accent:I

    goto :goto_1e

    :cond_1b
    const v0, -0xd5ccc3

    :goto_1e
    const/high16 v1, 0x41c80000    # 25.0f

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, v2}, Lcom/gen5w/launcher/EngineRemote$Panel;->round(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz p3, :cond_2d

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_30

    :cond_2d
    const p1, 0x3ecccccd    # 0.4f

    .line 270
    :goto_30
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 271
    invoke-static {p2, p3}, Lcom/gen5w/launcher/EngineRemote$Panel;->setEnabledDeep(Landroid/view/View;Z)V

    return-void
.end method

.method private static round(IIFI)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 362
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 363
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 364
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-lez p3, :cond_10

    .line 365
    invoke-virtual {v0, p3, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_10
    return-object v0
.end method

.method private seg(Landroid/widget/LinearLayout;Ljava/lang/String;)[Landroid/widget/TextView;
    .registers 16

    const-string v0, "amggt"

    const-string v1, "m3"

    .line 283
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "AMG GT"

    const-string v2, "BMW M3"

    .line 284
    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 285
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x2

    .line 286
    new-array v4, v3, [Landroid/widget/TextView;

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_1c
    const/16 v7, 0x40

    if-ge v6, v3, :cond_56

    .line 288
    aget-object v8, v0, v6

    .line 289
    aget-object v9, v1, v6

    const/16 v10, 0x16

    const v11, -0x1a1610

    const/4 v12, 0x1

    invoke-direct {p0, v9, v10, v11, v12}, Lcom/gen5w/launcher/EngineRemote$Panel;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v9

    const/16 v10, 0x11

    .line 290
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 291
    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 292
    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setSoundEffectsEnabled(Z)V

    .line 293
    new-instance v10, Lcom/gen5w/launcher/EngineRemote$Panel$5;

    invoke-direct {v10, p0, v4, v8, p2}, Lcom/gen5w/launcher/EngineRemote$Panel$5;-><init>(Lcom/gen5w/launcher/EngineRemote$Panel;[Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 300
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v5, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v6, :cond_4e

    const/16 v7, 0xa

    .line 301
    iput v7, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 302
    :cond_4e
    invoke-virtual {v2, v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 303
    aput-object v9, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1c

    .line 305
    :cond_56
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xc

    .line 306
    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 307
    invoke-virtual {p1, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v4
.end method

.method private static setEnabledDeep(Landroid/view/View;Z)V
    .registers 4

    .line 275
    invoke-virtual {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 276
    instance-of v0, p0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1a

    .line 277
    check-cast p0, Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    .line 278
    :goto_a
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1a

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/gen5w/launcher/EngineRemote$Panel;->setEnabledDeep(Landroid/view/View;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_1a
    return-void
.end method

.method private static setProgress(Landroid/widget/SeekBar;Landroid/os/Bundle;Ljava/lang/String;I)V
    .registers 5

    .line 226
    invoke-virtual {p0}, Landroid/widget/SeekBar;->isPressed()Z

    move-result v0

    if-nez v0, :cond_10

    if-nez p1, :cond_9

    goto :goto_d

    :cond_9
    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p3

    :goto_d
    invoke-virtual {p0, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_10
    return-void
.end method

.method private slider(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Landroid/widget/SeekBar;
    .registers 13

    .line 320
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    .line 321
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v1, 0x15

    const/4 v2, 0x0

    const v3, -0x3b322a

    .line 322
    invoke-direct {p0, p2, v1, v3, v2}, Lcom/gen5w/launcher/EngineRemote$Panel;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/16 v5, 0x76

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 323
    new-instance p2, Landroid/widget/SeekBar;

    iget-object v3, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->ctx:Landroid/content/Context;

    invoke-direct {p2, v3}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 324
    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setMax(I)V

    const/16 p3, 0x16

    .line 325
    invoke-virtual {p2, p3, v2, p3, v2}, Landroid/widget/SeekBar;->setPadding(IIII)V

    .line 326
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x38

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, ""

    const/4 v3, -0x1

    const/4 v5, 0x1

    .line 327
    invoke-direct {p0, v2, p3, v3, v5}, Lcom/gen5w/launcher/EngineRemote$Panel;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p3

    .line 328
    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 329
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x58

    invoke-direct {v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 330
    new-instance v1, Lcom/gen5w/launcher/EngineRemote$Panel$6;

    invoke-direct {v1, p0, p3, p4, p5}, Lcom/gen5w/launcher/EngineRemote$Panel$6;-><init>(Lcom/gen5w/launcher/EngineRemote$Panel;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 345
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p4, 0x40

    invoke-direct {p3, v3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 p4, 0xa

    .line 346
    iput p4, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 347
    invoke-virtual {p1, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object p2
.end method

.method private static str(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_8

    .line 221
    :cond_4
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_8
    if-nez p0, :cond_b

    move-object p0, p2

    :cond_b
    return-object p0
.end method

.method private sw()Landroid/widget/TextView;
    .registers 5

    const-string v0, ""

    const/16 v1, 0x14

    const/4 v2, -0x1

    const/4 v3, 0x1

    .line 260
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/EngineRemote$Panel;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    .line 261
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x0

    .line 262
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSoundEffectsEnabled(Z)V

    return-object v0
.end method

.method private text(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .registers 7

    .line 352
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 353
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    const/4 p2, 0x0

    .line 354
    invoke-virtual {v0, p2, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 355
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_19

    .line 356
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_19
    const/4 p1, 0x1

    .line 357
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    return-object v0
.end method


# virtual methods
.method apply(Landroid/os/Bundle;)V
    .registers 7

    .line 206
    iget-object v0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->carSeg:[Landroid/widget/TextView;

    const-string v1, "car"

    const-string v2, "m3"

    invoke-static {p1, v1, v2}, Lcom/gen5w/launcher/EngineRemote$Panel;->str(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/gen5w/launcher/EngineRemote$Panel;->paintSeg([Landroid/widget/TextView;Ljava/lang/String;)V

    .line 207
    iget-object v0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->vol:Landroid/widget/SeekBar;

    const-string v1, "vol"

    const/16 v2, 0x5a

    invoke-static {v0, p1, v1, v2}, Lcom/gen5w/launcher/EngineRemote$Panel;->setProgress(Landroid/widget/SeekBar;Landroid/os/Bundle;Ljava/lang/String;I)V

    .line 208
    iget-object v0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->bass:Landroid/widget/SeekBar;

    const-string v1, "bass"

    const/4 v2, 0x5

    invoke-static {v0, p1, v1, v2}, Lcom/gen5w/launcher/EngineRemote$Panel;->setProgress(Landroid/widget/SeekBar;Landroid/os/Bundle;Ljava/lang/String;I)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_2d

    const-string v2, "bov_on"

    .line 209
    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2b

    goto :goto_2d

    :cond_2b
    const/4 v2, 0x0

    goto :goto_2e

    :cond_2d
    :goto_2d
    const/4 v2, 0x1

    :goto_2e
    iput-boolean v2, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->bovOn:Z

    .line 210
    iget-object v2, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->bovSw:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->bovBody:Landroid/widget/LinearLayout;

    iget-boolean v4, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->bovOn:Z

    invoke-direct {p0, v2, v3, v4}, Lcom/gen5w/launcher/EngineRemote$Panel;->paintSw(Landroid/widget/TextView;Landroid/widget/LinearLayout;Z)V

    .line 211
    iget-object v2, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->bovSeg:[Landroid/widget/TextView;

    const-string v3, "bov_src"

    const-string v4, "m3"

    invoke-static {p1, v3, v4}, Lcom/gen5w/launcher/EngineRemote$Panel;->str(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/gen5w/launcher/EngineRemote$Panel;->paintSeg([Landroid/widget/TextView;Ljava/lang/String;)V

    .line 212
    iget-object v2, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->bovVol:Landroid/widget/SeekBar;

    const-string v3, "bov_vol"

    const/16 v4, 0x82

    invoke-static {v2, p1, v3, v4}, Lcom/gen5w/launcher/EngineRemote$Panel;->setProgress(Landroid/widget/SeekBar;Landroid/os/Bundle;Ljava/lang/String;I)V

    if-eqz p1, :cond_59

    const-string v2, "pop_on"

    .line 213
    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_5a

    :cond_59
    const/4 v0, 0x1

    :cond_5a
    iput-boolean v0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->popOn:Z

    .line 214
    iget-object v0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->popSw:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->popBody:Landroid/widget/LinearLayout;

    iget-boolean v2, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->popOn:Z

    invoke-direct {p0, v0, v1, v2}, Lcom/gen5w/launcher/EngineRemote$Panel;->paintSw(Landroid/widget/TextView;Landroid/widget/LinearLayout;Z)V

    .line 215
    iget-object v0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->popSeg:[Landroid/widget/TextView;

    const-string v1, "pop_src"

    const-string v2, "m3"

    invoke-static {p1, v1, v2}, Lcom/gen5w/launcher/EngineRemote$Panel;->str(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/gen5w/launcher/EngineRemote$Panel;->paintSeg([Landroid/widget/TextView;Ljava/lang/String;)V

    .line 216
    iget-object v0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->popVol:Landroid/widget/SeekBar;

    const-string v1, "pop_vol"

    const/16 v2, 0x64

    invoke-static {v0, p1, v1, v2}, Lcom/gen5w/launcher/EngineRemote$Panel;->setProgress(Landroid/widget/SeekBar;Landroid/os/Bundle;Ljava/lang/String;I)V

    .line 217
    iget-object v0, p0, Lcom/gen5w/launcher/EngineRemote$Panel;->popFreq:Landroid/widget/SeekBar;

    const-string v1, "pop_freq"

    const/16 v2, 0x32

    invoke-static {v0, p1, v1, v2}, Lcom/gen5w/launcher/EngineRemote$Panel;->setProgress(Landroid/widget/SeekBar;Landroid/os/Bundle;Ljava/lang/String;I)V

    return-void
.end method

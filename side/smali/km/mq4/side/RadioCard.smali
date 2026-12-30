.class final Lkm/mq4/side/RadioCard;
.super Landroid/view/View;
.source "RadioCard.java"


# static fields
.field private static final ART:F = 344.0f

.field private static final H:F = 436.0f

.field private static final LOGOS:Ljava/lang/String; = "01=KBS \ud55c\ubbfc\uc871 \uc81c1\ubc29\uc1a1|Global Korean Network 1;02=KBS \ud55c\ubbfc\uc871 \uc81c2\ubc29\uc1a1|Global Korean Network 2;03=AFN Thunder AM;04=KBS \uc81c1\ub77c\ub514\uc624|KBS 1 Radio;05=KBS \uc81c2\ub77c\ub514\uc624 (Happy FM)|KBS 2 Radio (Happy FM);06=KBS \uc81c3\ub77c\ub514\uc624|KBS 3 Radio;07=KBS 1FM (Classic FM)|KBS 1 FM (Classic FM);08=KBS 2FM (Cool FM)|KBS 2 FM (Cool FM);09=MBC \ud45c\uc900FM|MBC FM;0a=MBC FM4U;0b=EBS FM;0c=SBS \ub7ec\ube0cFM|SBS LOVE FM;0d=SBS \ud30c\uc6ccFM|SBS POWER FM;0e=G1 \ud504\ub808\uc26cFM|G1 FRESH FM;0f=TJB \ud30c\uc6ccFM|TJB POWER FM;10=CJB \uc870\uc774FM|CJB JOY FM;11=KNN \ud30c\uc6ccFM|KNN POWER FM;12=KNN \ub7ec\ube0cFM|KNN LOVE FM;13=ubc \uadf8\ub9b0FM|ubc GREEN FM;14=TBC \ub4dc\ub9bcFM|TBC DREAM FM;15=kbc MyFM|kbc MY FM;16=JTV \ub9e4\uc9c1FM|JTV MAGIC FM;17=JIBS \ub274\ud30c\uc6ccFM|JIBS NEW POWER FM;18=CBS \ud45c\uc900FM|CBS FM;19=CBS \uc74c\uc545FM|CBS Music FM;1a=febc \uadf9\ub3d9\ubc29\uc1a1|febc FarEast;1b=BBS \ubd88\uad50\ubc29\uc1a1|BBS Buddhist;1c=cpbc \ud3c9\ud654\ubc29\uc1a1|cpbc Pyeonghwa;1d=WBS \uc6d0\uc74c\ubc29\uc1a1|WBS Wonum;1e=TBN \uad50\ud1b5\ubc29\uc1a1|TBN Traffic;1f=\uad6d\uc545\ubc29\uc1a1|Gugak FM;20=\uad6d\ubc29FM|Gukbang FM;21=AFN Eagle FM;22=YTN \ub77c\ub514\uc624|YTN Radio;23=TBS FM;24=TBS eFM;25=\uc548\uc0b0\uacf5\ub3d9\uccb4\ub77c\ub514\uc624|Ansan FM;26=\uacbd\uc778\ubc29\uc1a1|Gyeongin FM;27=\uc131\ub0a8FM|Seongnam FM;28=\uc11c\ub300\ubb38\ub9c8\uc744\uacf5\ub3d9\uccb4\ub77c\ub514\uc624|Seodaemun FM;29=\uc218\uc6d0FM|Suwon FM;2d=\uad00\uc545FM|Gwanak FM;2e=\ub9c8\ud3ecFM|Mapo FM;30=\uc601\uc6d4FM|Yeongwol FM;33=\uc138\uc885FM|Sejong FM;34=\uae08\uac15FM|KumKang FM;36=\ubd80\uc0b0\uc601\uc5b4\ubc29\uc1a1|BeFM;37=\uc5f0\uc81c\uacf5\ub3d9\uccb4\ub77c\ub514\uc624|Yeonje FM;38=\ub0a8\ud574FM|Namhae FM;39=SCN \uc131\uc11c\uacf5\ub3d9\uccb4FM|Sungseo Community FM;3a=\uc131\uc8fcFM|Seongju FM;3c=\uc601\uc8fcFM|Yeongju FM;3d=\uae00\ub85c\ubc8c\uad11\uc8fc\ubc29\uc1a1|GGN;3e=\uad11\uc8fcFM|Gwangju FM;3f=GBS\uace0\ub824\ubc29\uc1a1|GBS FM;41=\uc804\uc8fc\uacf5\ub3d9\uccb4\ub77c\ub514\uc624|Jeonju FM;42=Arirang Radio;45=OBS \ub77c\ub514\uc624|OBS Radio;"

.field private static final PKG:Ljava/lang/String; = "com.hkmc.av.app.radioge"

.field private static final RAD:F = 34.0f

.field private static final TAG:Ljava/lang/String; = "RadioCard"

.field private static final TOP:F = 18.0f

.field private static final W:F = 534.0f

.field private static names:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final accent:I

.field private bmp:Landroid/graphics/Bitmap;

.field private digits:Z

.field private frq:F

.field private held:Z

.field private needle:F

.field private final p:Landroid/graphics/Paint;

.field private final pic:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private shownKey:Ljava/lang/String;

.field private final txt:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 7

    .prologue
    const/4 v3, 0x1

    const/high16 v2, 0x7fc00000    # Float.NaN

    .line 145
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 134
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/RadioCard;->pic:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    .line 135
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    .line 136
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lkm/mq4/side/RadioCard;->r:Landroid/graphics/RectF;

    .line 138
    const-string v0, ""

    iput-object v0, p0, Lkm/mq4/side/RadioCard;->shownKey:Ljava/lang/String;

    .line 139
    iput v2, p0, Lkm/mq4/side/RadioCard;->frq:F

    iput v2, p0, Lkm/mq4/side/RadioCard;->needle:F

    .line 146
    const/high16 v0, -0x1000000

    or-int/2addr v0, p2

    iput v0, p0, Lkm/mq4/side/RadioCard;->accent:I

    .line 147
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 148
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 149
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lkm/mq4/side/RadioCard;->setVisibility(I)V

    .line 150
    return-void
.end method

.method private static key(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 112
    const-string v0, " "

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private logo(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 188
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    move-object v2, v0

    .line 189
    :goto_8
    if-nez v2, :cond_11

    .line 198
    :cond_a
    :goto_a
    return-object v0

    .line 188
    :cond_b
    invoke-static {p1}, Lkm/mq4/side/RadioCard;->logoOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    goto :goto_8

    .line 191
    :cond_11
    :try_start_11
    invoke-virtual {p0}, Lkm/mq4/side/RadioCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v3, "com.hkmc.av.app.radioge"

    invoke-virtual {v1, v3}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v1

    .line 192
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "img_radio_logo_0x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "drawable"

    const-string v5, "com.hkmc.av.app.radioge"

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 193
    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 194
    const/4 v5, 0x0

    iput-boolean v5, v4, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 195
    if-eqz v3, :cond_a

    invoke-static {v1, v3, v4}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_47
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_47} :catch_49

    move-result-object v0

    goto :goto_a

    .line 196
    :catch_49
    move-exception v1

    .line 197
    const-string v3, "RadioCard"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "logo "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ": "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a
.end method

.method static logoOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 14

    .prologue
    const/4 v12, 0x4

    const/4 v1, 0x0

    .line 94
    sget-object v0, Lkm/mq4/side/RadioCard;->names:Ljava/util/Map;

    if-nez v0, :cond_47

    .line 95
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 96
    const-string v0, "01=KBS \ud55c\ubbfc\uc871 \uc81c1\ubc29\uc1a1|Global Korean Network 1;02=KBS \ud55c\ubbfc\uc871 \uc81c2\ubc29\uc1a1|Global Korean Network 2;03=AFN Thunder AM;04=KBS \uc81c1\ub77c\ub514\uc624|KBS 1 Radio;05=KBS \uc81c2\ub77c\ub514\uc624 (Happy FM)|KBS 2 Radio (Happy FM);06=KBS \uc81c3\ub77c\ub514\uc624|KBS 3 Radio;07=KBS 1FM (Classic FM)|KBS 1 FM (Classic FM);08=KBS 2FM (Cool FM)|KBS 2 FM (Cool FM);09=MBC \ud45c\uc900FM|MBC FM;0a=MBC FM4U;0b=EBS FM;0c=SBS \ub7ec\ube0cFM|SBS LOVE FM;0d=SBS \ud30c\uc6ccFM|SBS POWER FM;0e=G1 \ud504\ub808\uc26cFM|G1 FRESH FM;0f=TJB \ud30c\uc6ccFM|TJB POWER FM;10=CJB \uc870\uc774FM|CJB JOY FM;11=KNN \ud30c\uc6ccFM|KNN POWER FM;12=KNN \ub7ec\ube0cFM|KNN LOVE FM;13=ubc \uadf8\ub9b0FM|ubc GREEN FM;14=TBC \ub4dc\ub9bcFM|TBC DREAM FM;15=kbc MyFM|kbc MY FM;16=JTV \ub9e4\uc9c1FM|JTV MAGIC FM;17=JIBS \ub274\ud30c\uc6ccFM|JIBS NEW POWER FM;18=CBS \ud45c\uc900FM|CBS FM;19=CBS \uc74c\uc545FM|CBS Music FM;1a=febc \uadf9\ub3d9\ubc29\uc1a1|febc FarEast;1b=BBS \ubd88\uad50\ubc29\uc1a1|BBS Buddhist;1c=cpbc \ud3c9\ud654\ubc29\uc1a1|cpbc Pyeonghwa;1d=WBS \uc6d0\uc74c\ubc29\uc1a1|WBS Wonum;1e=TBN \uad50\ud1b5\ubc29\uc1a1|TBN Traffic;1f=\uad6d\uc545\ubc29\uc1a1|Gugak FM;20=\uad6d\ubc29FM|Gukbang FM;21=AFN Eagle FM;22=YTN \ub77c\ub514\uc624|YTN Radio;23=TBS FM;24=TBS eFM;25=\uc548\uc0b0\uacf5\ub3d9\uccb4\ub77c\ub514\uc624|Ansan FM;26=\uacbd\uc778\ubc29\uc1a1|Gyeongin FM;27=\uc131\ub0a8FM|Seongnam FM;28=\uc11c\ub300\ubb38\ub9c8\uc744\uacf5\ub3d9\uccb4\ub77c\ub514\uc624|Seodaemun FM;29=\uc218\uc6d0FM|Suwon FM;2d=\uad00\uc545FM|Gwanak FM;2e=\ub9c8\ud3ecFM|Mapo FM;30=\uc601\uc6d4FM|Yeongwol FM;33=\uc138\uc885FM|Sejong FM;34=\uae08\uac15FM|KumKang FM;36=\ubd80\uc0b0\uc601\uc5b4\ubc29\uc1a1|BeFM;37=\uc5f0\uc81c\uacf5\ub3d9\uccb4\ub77c\ub514\uc624|Yeonje FM;38=\ub0a8\ud574FM|Namhae FM;39=SCN \uc131\uc11c\uacf5\ub3d9\uccb4FM|Sungseo Community FM;3a=\uc131\uc8fcFM|Seongju FM;3c=\uc601\uc8fcFM|Yeongju FM;3d=\uae00\ub85c\ubc8c\uad11\uc8fc\ubc29\uc1a1|GGN;3e=\uad11\uc8fcFM|Gwangju FM;3f=GBS\uace0\ub824\ubc29\uc1a1|GBS FM;41=\uc804\uc8fc\uacf5\ub3d9\uccb4\ub77c\ub514\uc624|Jeonju FM;42=Arirang Radio;45=OBS \ub77c\ub514\uc624|OBS Radio;"

    const-string v2, ";"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v2, v1

    :goto_15
    if-ge v2, v5, :cond_45

    aget-object v6, v4, v2

    .line 97
    const/16 v0, 0x3d

    invoke-virtual {v6, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 98
    if-lez v7, :cond_41

    add-int/lit8 v0, v7, 0x1

    invoke-virtual {v6, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v8, "\\|"

    invoke-virtual {v0, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    array-length v9, v8

    move v0, v1

    :goto_2f
    if-ge v0, v9, :cond_41

    aget-object v10, v8, v0

    invoke-static {v10}, Lkm/mq4/side/RadioCard;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v1, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v3, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    .line 96
    :cond_41
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_15

    .line 100
    :cond_45
    sput-object v3, Lkm/mq4/side/RadioCard;->names:Ljava/util/Map;

    .line 102
    :cond_47
    invoke-static {p0}, Lkm/mq4/side/RadioCard;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v0, Lkm/mq4/side/RadioCard;->names:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 103
    if-nez v0, :cond_5b

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v1, v12, :cond_5c

    .line 108
    :cond_5b
    :goto_5b
    return-object v0

    .line 104
    :cond_5c
    sget-object v0, Lkm/mq4/side/RadioCard;->names:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_66
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_91

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 105
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 106
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_8a

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v4, v12, :cond_66

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_66

    :cond_8a
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_5b

    .line 108
    :cond_91
    const/4 v0, 0x0

    goto :goto_5b
.end method

.method private number(Landroid/graphics/Canvas;ZF)V
    .registers 16

    .prologue
    .line 252
    iget v0, p0, Lkm/mq4/side/RadioCard;->frq:F

    const/high16 v1, 0x43480000    # 200.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_d1

    const/4 v0, 0x1

    move v8, v0

    .line 253
    :goto_a
    const/high16 v0, 0x432c0000    # 172.0f

    add-float v9, p3, v0

    const/high16 v10, 0x433e0000    # 190.0f

    .line 254
    iget-object v11, p0, Lkm/mq4/side/RadioCard;->pic:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/high16 v1, 0x42c20000    # 97.0f

    sub-float v1, v9, v1

    const/high16 v2, 0x434f0000    # 207.0f

    sub-float v2, v10, v2

    const/high16 v3, 0x42c20000    # 97.0f

    add-float/2addr v3, v9

    const/high16 v4, 0x434f0000    # 207.0f

    add-float/2addr v4, v10

    .line 255
    if-eqz p2, :cond_d5

    const/4 v5, 0x3

    new-array v5, v5, [I

    fill-array-data v5, :array_fa

    :goto_2a
    const/4 v6, 0x3

    new-array v6, v6, [F

    fill-array-data v6, :array_104

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 254
    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 257
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x42080000    # 34.0f

    const/high16 v2, 0x42080000    # 34.0f

    iget-object v3, p0, Lkm/mq4/side/RadioCard;->pic:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 258
    if-eqz v8, :cond_dd

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.1f"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget v4, p0, Lkm/mq4/side/RadioCard;->frq:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 259
    :goto_59
    iget-object v1, p0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    const/high16 v2, 0x42fc0000    # 126.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 260
    iget-object v1, p0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 261
    const/high16 v2, 0x43960000    # 300.0f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_76

    iget-object v2, p0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    const v3, 0x4713a800    # 37800.0f

    div-float v1, v3, v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 262
    :cond_76
    iget-object v2, p0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    if-eqz p2, :cond_e9

    const v1, -0xe1dad3

    :goto_7d
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 263
    iget-object v1, p0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getTextSize()F

    move-result v1

    const v2, 0x3eb6c8b4    # 0.357f

    mul-float/2addr v1, v2

    add-float/2addr v1, v10

    iget-object v2, p0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v9, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 264
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 265
    iget-object v1, p0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    if-eqz p2, :cond_ed

    iget v0, p0, Lkm/mq4/side/RadioCard;->accent:I

    shr-int/lit8 v0, v0, 0x8

    and-int/lit16 v0, v0, 0xff

    const/16 v2, 0x60

    if-le v0, v2, :cond_ed

    iget v0, p0, Lkm/mq4/side/RadioCard;->accent:I

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0}, Lkm/mq4/side/DayTheme;->map(I)I

    move-result v0

    :goto_ad
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 266
    if-eqz v8, :cond_f0

    const-string v0, "FM"

    :goto_b4
    const/high16 v1, 0x42c80000    # 100.0f

    iget-object v2, p0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v9, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 267
    iget-object v1, p0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    if-eqz p2, :cond_f3

    const v0, -0xb5a99e

    :goto_c2
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 268
    if-eqz v8, :cond_f7

    const-string v0, "MHz"

    :goto_c9
    const/high16 v1, 0x43970000    # 302.0f

    iget-object v2, p0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v9, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 269
    return-void

    .line 252
    :cond_d1
    const/4 v0, 0x0

    move v8, v0

    goto/16 :goto_a

    .line 255
    :cond_d5
    const/4 v5, 0x3

    new-array v5, v5, [I

    fill-array-data v5, :array_10e

    goto/16 :goto_2a

    .line 258
    :cond_dd
    iget v0, p0, Lkm/mq4/side/RadioCard;->frq:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_59

    .line 262
    :cond_e9
    const v1, -0x70504

    goto :goto_7d

    .line 265
    :cond_ed
    iget v0, p0, Lkm/mq4/side/RadioCard;->accent:I

    goto :goto_ad

    .line 266
    :cond_f0
    const-string v0, "AM"

    goto :goto_b4

    .line 267
    :cond_f3
    const v0, -0x362e27

    goto :goto_c2

    .line 268
    :cond_f7
    const-string v0, "kHz"

    goto :goto_c9

    .line 255
    :array_fa
    .array-data 4
        -0x1
        -0x1c1611
        -0x2c241d
    .end array-data

    :array_104
    .array-data 4
        0x0
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data

    :array_10e
    .array-data 4
        -0xc6bdb3
        -0xe5dfd8
        -0xeee9e4
    .end array-data
.end method

.method private own()Landroid/graphics/Bitmap;
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 203
    .line 205
    :try_start_1
    invoke-virtual {p0}, Lkm/mq4/side/RadioCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "km/radio_none.png"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_e} :catch_19
    .catchall {:try_start_1 .. :try_end_e} :catchall_23

    move-result-object v1

    .line 206
    :try_start_f
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_12} :catch_34
    .catchall {:try_start_f .. :try_end_12} :catchall_30

    move-result-object v0

    .line 210
    if-eqz v1, :cond_18

    :try_start_15
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_18} :catch_2c

    .line 208
    :cond_18
    :goto_18
    return-object v0

    .line 207
    :catch_19
    move-exception v1

    move-object v1, v0

    .line 210
    :goto_1b
    if-eqz v1, :cond_18

    :try_start_1d
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_20} :catch_21

    goto :goto_18

    :catch_21
    move-exception v1

    goto :goto_18

    :catchall_23
    move-exception v1

    move-object v2, v1

    move-object v3, v0

    :goto_26
    if-eqz v3, :cond_2b

    :try_start_28
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_28 .. :try_end_2b} :catch_2e

    .line 211
    :cond_2b
    :goto_2b
    throw v2

    .line 210
    :catch_2c
    move-exception v1

    goto :goto_18

    :catch_2e
    move-exception v0

    goto :goto_2b

    :catchall_30
    move-exception v0

    move-object v2, v0

    move-object v3, v1

    goto :goto_26

    .line 207
    :catch_34
    move-exception v2

    goto :goto_1b
.end method

.method private scale(Landroid/graphics/Canvas;Z)V
    .registers 20

    .prologue
    .line 272
    move-object/from16 v0, p0

    iget v1, v0, Lkm/mq4/side/RadioCard;->frq:F

    move-object/from16 v0, p0

    iget v2, v0, Lkm/mq4/side/RadioCard;->needle:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    move-object/from16 v0, p0

    iget v1, v0, Lkm/mq4/side/RadioCard;->needle:F

    const/high16 v3, 0x43480000    # 200.0f

    cmpg-float v1, v1, v3

    if-gez v1, :cond_e5

    const v1, 0x3cf5c28f    # 0.03f

    :goto_1a
    cmpl-float v1, v2, v1

    if-lez v1, :cond_e9

    .line 273
    move-object/from16 v0, p0

    iget v1, v0, Lkm/mq4/side/RadioCard;->needle:F

    move-object/from16 v0, p0

    iget v2, v0, Lkm/mq4/side/RadioCard;->frq:F

    move-object/from16 v0, p0

    iget v3, v0, Lkm/mq4/side/RadioCard;->needle:F

    sub-float/2addr v2, v3

    const v3, 0x3e6147ae    # 0.22f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    move-object/from16 v0, p0

    iput v1, v0, Lkm/mq4/side/RadioCard;->needle:F

    .line 274
    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/RadioCard;->postInvalidateOnAnimation()V

    .line 276
    :goto_37
    move-object/from16 v0, p0

    iget v1, v0, Lkm/mq4/side/RadioCard;->needle:F

    const/high16 v2, 0x43480000    # 200.0f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_f3

    const/4 v1, 0x1

    move v15, v1

    .line 277
    :goto_43
    if-eqz v15, :cond_f7

    const/high16 v1, 0x42af0000    # 87.5f

    move v14, v1

    :goto_48
    if-eqz v15, :cond_fc

    const/high16 v1, 0x42d80000    # 108.0f

    move v13, v1

    :goto_4d
    const/high16 v1, 0x43ff0000    # 510.0f

    sub-float v2, v13, v14

    div-float v16, v1, v2

    const v3, 0x43c68000    # 397.0f

    .line 278
    if-eqz p2, :cond_102

    const v1, 0x1e252d

    move v12, v1

    :goto_5c
    if-eqz p2, :cond_108

    const v1, 0xdc2626

    move v10, v1

    .line 279
    :goto_62
    move-object/from16 v0, p0

    iget-object v1, v0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 280
    if-eqz v15, :cond_10e

    const/16 v2, 0xaf

    :goto_6f
    if-eqz v15, :cond_112

    const/16 v1, 0xd8

    move v7, v1

    :goto_74
    move v11, v2

    .line 281
    :goto_75
    if-gt v11, v7, :cond_150

    .line 282
    if-eqz v15, :cond_117

    int-to-float v1, v11

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    move v9, v1

    :goto_7e
    const/high16 v1, 0x41400000    # 12.0f

    sub-float v2, v9, v14

    mul-float v2, v2, v16

    add-float/2addr v2, v1

    .line 283
    if-eqz v15, :cond_122

    rem-int/lit8 v1, v11, 0x4

    if-nez v1, :cond_11e

    const/4 v1, 0x1

    move v8, v1

    :goto_8d
    rem-int/lit8 v1, v11, 0x2

    if-nez v1, :cond_12e

    const/4 v1, 0x1

    .line 284
    :goto_92
    move-object/from16 v0, p0

    iget-object v5, v0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    if-eqz v8, :cond_131

    const/high16 v4, 0x40000000    # 2.0f

    :goto_9a
    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 285
    move-object/from16 v0, p0

    iget-object v5, v0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    if-eqz v8, :cond_136

    const/16 v4, 0xd7

    :goto_a5
    shl-int/lit8 v4, v4, 0x18

    or-int/2addr v4, v12

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 286
    if-eqz v8, :cond_140

    const/high16 v1, 0x41880000    # 17.0f

    :goto_af
    add-float v5, v3, v1

    move-object/from16 v0, p0

    iget-object v6, v0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v4, v2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 287
    if-eqz v8, :cond_e1

    if-eqz v15, :cond_14a

    rem-int/lit8 v1, v11, 0x8

    if-nez v1, :cond_e1

    .line 288
    :goto_c3
    move-object/from16 v0, p0

    iget-object v1, v0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    const/high16 v4, -0x5b000000

    or-int/2addr v4, v12

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 289
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/high16 v4, 0x42140000    # 37.0f

    add-float/2addr v4, v3

    move-object/from16 v0, p0

    iget-object v5, v0, Lkm/mq4/side/RadioCard;->txt:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 281
    :cond_e1
    add-int/lit8 v1, v11, 0x1

    move v11, v1

    goto :goto_75

    .line 272
    :cond_e5
    const/high16 v1, 0x40000000    # 2.0f

    goto/16 :goto_1a

    .line 275
    :cond_e9
    move-object/from16 v0, p0

    iget v1, v0, Lkm/mq4/side/RadioCard;->frq:F

    move-object/from16 v0, p0

    iput v1, v0, Lkm/mq4/side/RadioCard;->needle:F

    goto/16 :goto_37

    .line 276
    :cond_f3
    const/4 v1, 0x0

    move v15, v1

    goto/16 :goto_43

    .line 277
    :cond_f7
    const/high16 v1, 0x43fa0000    # 500.0f

    move v14, v1

    goto/16 :goto_48

    :cond_fc
    const v1, 0x44ce4000    # 1650.0f

    move v13, v1

    goto/16 :goto_4d

    .line 278
    :cond_102
    const v1, 0xf8fafc

    move v12, v1

    goto/16 :goto_5c

    :cond_108
    const v1, 0xff5a4e

    move v10, v1

    goto/16 :goto_62

    .line 280
    :cond_10e
    const/16 v2, 0xa

    goto/16 :goto_6f

    :cond_112
    const/16 v1, 0x21

    move v7, v1

    goto/16 :goto_74

    .line 282
    :cond_117
    int-to-float v1, v11

    const/high16 v2, 0x42480000    # 50.0f

    mul-float/2addr v1, v2

    move v9, v1

    goto/16 :goto_7e

    .line 283
    :cond_11e
    const/4 v1, 0x0

    move v8, v1

    goto/16 :goto_8d

    :cond_122
    rem-int/lit8 v1, v11, 0x4

    if-nez v1, :cond_12a

    const/4 v1, 0x1

    move v8, v1

    goto/16 :goto_8d

    :cond_12a
    const/4 v1, 0x0

    move v8, v1

    goto/16 :goto_8d

    :cond_12e
    const/4 v1, 0x0

    goto/16 :goto_92

    .line 284
    :cond_131
    const v4, 0x3fa66666    # 1.3f

    goto/16 :goto_9a

    .line 285
    :cond_136
    if-eqz v1, :cond_13c

    const/16 v4, 0x6e

    goto/16 :goto_a5

    :cond_13c
    const/16 v4, 0x3e

    goto/16 :goto_a5

    .line 286
    :cond_140
    if-eqz v1, :cond_146

    const/high16 v1, 0x41300000    # 11.0f

    goto/16 :goto_af

    :cond_146
    const/high16 v1, 0x40c00000    # 6.0f

    goto/16 :goto_af

    .line 287
    :cond_14a
    rem-int/lit8 v1, v11, 0x8

    if-nez v1, :cond_e1

    goto/16 :goto_c3

    .line 292
    :cond_150
    const/high16 v1, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    iget v2, v0, Lkm/mq4/side/RadioCard;->needle:F

    invoke-static {v13, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v14, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sub-float/2addr v2, v14

    mul-float v2, v2, v16

    add-float v5, v1, v2

    .line 293
    move-object/from16 v0, p0

    iget-object v1, v0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 294
    const/4 v1, 0x4

    :goto_16d
    const/4 v2, 0x1

    if-lt v1, v2, :cond_19f

    .line 295
    move-object/from16 v0, p0

    iget-object v2, v0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    const v4, 0x40666666    # 3.6f

    int-to-float v6, v1

    const v7, 0x4059999a    # 3.4f

    mul-float/2addr v6, v7

    add-float/2addr v4, v6

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 296
    move-object/from16 v0, p0

    iget-object v2, v0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x18000000

    or-int/2addr v4, v10

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 297
    const/high16 v2, 0x40400000    # 3.0f

    sub-float v6, v3, v2

    const/high16 v2, 0x41900000    # 18.0f

    add-float v8, v3, v2

    move-object/from16 v0, p0

    iget-object v9, v0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    move v7, v5

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 294
    add-int/lit8 v1, v1, -0x1

    goto :goto_16d

    .line 299
    :cond_19f
    move-object/from16 v0, p0

    iget-object v1, v0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    const v2, 0x40666666    # 3.6f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 300
    move-object/from16 v0, p0

    iget-object v1, v0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    or-int/2addr v2, v10

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 301
    const/high16 v1, 0x40600000    # 3.5f

    sub-float v6, v3, v1

    const/high16 v1, 0x41940000    # 18.5f

    add-float v8, v3, v1

    move-object/from16 v0, p0

    iget-object v9, v0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    move v7, v5

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 302
    move-object/from16 v0, p0

    iget-object v1, v0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 303
    return-void
.end method

.method static tune(Ljava/lang/String;)F
    .registers 5

    .prologue
    const/high16 v1, 0x7fc00000    # Float.NaN

    .line 119
    :try_start_2
    const-string v0, "[^0-9.]"

    const-string v2, ""

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_d} :catch_38

    move-result v0

    .line 123
    const v2, 0x47947000    # 76000.0f

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_3b

    const v2, 0x47d4e400    # 109000.0f

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_3b

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v0, v2

    .line 126
    :cond_1f
    :goto_1f
    const/high16 v2, 0x42980000    # 76.0f

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_2b

    const/high16 v2, 0x42da0000    # 109.0f

    cmpg-float v2, v0, v2

    if-lez v2, :cond_37

    :cond_2b
    const/high16 v2, 0x43fa0000    # 500.0f

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_75

    const/high16 v2, 0x44e10000    # 1800.0f

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_75

    :cond_37
    :goto_37
    return v0

    .line 120
    :catch_38
    move-exception v0

    move v0, v1

    .line 121
    goto :goto_37

    .line 124
    :cond_3b
    const v2, 0x45ed8000    # 7600.0f

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_4d

    const v2, 0x462a5000    # 10900.0f

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_4d

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v0, v2

    goto :goto_1f

    .line 125
    :cond_4d
    const/high16 v2, 0x443e0000    # 760.0f

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_1f

    const v2, 0x44884000    # 1090.0f

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_1f

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "AM"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1f

    const/high16 v2, 0x41100000    # 9.0f

    rem-float v2, v0, v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_1f

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v0, v2

    goto :goto_1f

    :cond_75
    move v0, v1

    .line 126
    goto :goto_37
.end method

.method static tuneText(F)Ljava/lang/String;
    .registers 6

    .prologue
    .line 130
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, ""

    .line 131
    :goto_8
    return-object v0

    :cond_9
    const/high16 v0, 0x43480000    # 200.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_22

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.1fMHz"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_22
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "kHz"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 16

    .prologue
    const/high16 v13, 0x40000000    # 2.0f

    const/high16 v12, 0x3f400000    # 0.75f

    const/high16 v11, 0x43ac0000    # 344.0f

    const/high16 v10, 0x42080000    # 34.0f

    const v9, 0x400ccccd    # 2.2f

    .line 215
    invoke-virtual {p0}, Lkm/mq4/side/RadioCard;->getWidth()I

    move-result v0

    if-gtz v0, :cond_12

    .line 248
    :goto_11
    return-void

    .line 216
    :cond_12
    invoke-static {}, Lkm/mq4/side/DayTheme;->isDay()Z

    move-result v2

    .line 217
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 218
    invoke-virtual {p0}, Lkm/mq4/side/RadioCard;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x44058000    # 534.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lkm/mq4/side/RadioCard;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x43da0000    # 436.0f

    div-float/2addr v1, v3

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 219
    const/high16 v3, 0x42be0000    # 95.0f

    .line 220
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 221
    const/4 v0, 0x1

    move v1, v0

    :goto_38
    const/16 v0, 0x8

    if-gt v1, v0, :cond_83

    .line 222
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    const v4, 0x40266666    # 2.6f

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 223
    iget-object v4, p0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    if-eqz v2, :cond_7e

    mul-int/lit8 v0, v1, 0x3

    rsub-int/lit8 v0, v0, 0x1a

    :goto_4c
    shl-int/lit8 v0, v0, 0x18

    const/high16 v5, -0x1000000

    and-int/2addr v0, v5

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 224
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->r:Landroid/graphics/RectF;

    int-to-float v4, v1

    mul-float/2addr v4, v9

    sub-float v4, v3, v4

    const/high16 v5, 0x41b80000    # 23.0f

    int-to-float v6, v1

    mul-float/2addr v6, v9

    sub-float/2addr v5, v6

    add-float v6, v3, v11

    int-to-float v7, v1

    mul-float/2addr v7, v9

    add-float/2addr v6, v7

    const v7, 0x43b78000    # 367.0f

    int-to-float v8, v1

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 225
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->r:Landroid/graphics/RectF;

    int-to-float v4, v1

    mul-float/2addr v4, v9

    add-float/2addr v4, v10

    int-to-float v5, v1

    mul-float/2addr v5, v9

    add-float/2addr v5, v10

    iget-object v6, p0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 221
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_38

    .line 223
    :cond_7e
    mul-int/lit8 v0, v1, 0x6

    rsub-int/lit8 v0, v0, 0x34

    goto :goto_4c

    .line 227
    :cond_83
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x41900000    # 18.0f

    add-float v4, v3, v11

    const/high16 v5, 0x43b50000    # 362.0f

    invoke-virtual {v0, v3, v1, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 228
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->bmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_130

    .line 229
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 230
    iget-object v1, p0, Lkm/mq4/side/RadioCard;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v11, v1

    iget-object v4, p0, Lkm/mq4/side/RadioCard;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v11, v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 231
    invoke-virtual {v0, v1, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 232
    iget-object v4, p0, Lkm/mq4/side/RadioCard;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v1

    sub-float v4, v11, v4

    div-float/2addr v4, v13

    add-float/2addr v3, v4

    const/high16 v4, 0x41900000    # 18.0f

    iget-object v5, p0, Lkm/mq4/side/RadioCard;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v1, v5

    sub-float v1, v11, v1

    div-float/2addr v1, v13

    add-float/2addr v1, v4

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 233
    iget-object v1, p0, Lkm/mq4/side/RadioCard;->pic:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getShader()Landroid/graphics/Shader;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 234
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lkm/mq4/side/RadioCard;->pic:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v10, v10, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 236
    :cond_dd
    :goto_dd
    iget-boolean v0, p0, Lkm/mq4/side/RadioCard;->held:Z

    if-eqz v0, :cond_fd

    .line 237
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 238
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x33000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 239
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v10, v10, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 240
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 242
    :cond_fd
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v0, v12, v12}, Landroid/graphics/RectF;->inset(FF)V

    .line 243
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 244
    iget-object v1, p0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    if-eqz v2, :cond_138

    const v0, 0x26203040

    :goto_110
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 245
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->r:Landroid/graphics/RectF;

    const v1, 0x42053333    # 33.3f

    const v3, 0x42053333    # 33.3f

    iget-object v4, p0, Lkm/mq4/side/RadioCard;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 246
    iget v0, p0, Lkm/mq4/side/RadioCard;->needle:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_12b

    invoke-direct {p0, p1, v2}, Lkm/mq4/side/RadioCard;->scale(Landroid/graphics/Canvas;Z)V

    .line 247
    :cond_12b
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_11

    .line 235
    :cond_130
    iget-boolean v0, p0, Lkm/mq4/side/RadioCard;->digits:Z

    if-eqz v0, :cond_dd

    invoke-direct {p0, p1, v2, v3}, Lkm/mq4/side/RadioCard;->number(Landroid/graphics/Canvas;ZF)V

    goto :goto_dd

    .line 244
    :cond_138
    const v0, 0x24ffffff

    goto :goto_110
.end method

.method press(Z)V
    .registers 3

    .prologue
    .line 153
    iget-boolean v0, p0, Lkm/mq4/side/RadioCard;->held:Z

    if-ne p1, v0, :cond_5

    .line 156
    :goto_4
    return-void

    .line 154
    :cond_5
    iput-boolean p1, p0, Lkm/mq4/side/RadioCard;->held:Z

    .line 155
    invoke-virtual {p0}, Lkm/mq4/side/RadioCard;->invalidate()V

    goto :goto_4
.end method

.method set(Ljava/lang/String;FLjava/lang/String;)V
    .registers 10

    .prologue
    const/high16 v5, 0x43480000    # 200.0f

    const/4 v3, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 159
    iget v0, p0, Lkm/mq4/side/RadioCard;->frq:F

    cmpl-float v0, p2, v0

    if-eqz v0, :cond_3f

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_19

    iget v0, p0, Lkm/mq4/side/RadioCard;->frq:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_3f

    .line 160
    :cond_19
    iget v0, p0, Lkm/mq4/side/RadioCard;->needle:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_35

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_35

    cmpg-float v0, p2, v5

    if-gez v0, :cond_62

    move v0, v1

    :goto_2c
    iget v4, p0, Lkm/mq4/side/RadioCard;->needle:F

    cmpg-float v4, v4, v5

    if-gez v4, :cond_64

    move v4, v1

    :goto_33
    if-eq v0, v4, :cond_66

    :cond_35
    move v0, v1

    .line 161
    :goto_36
    iput p2, p0, Lkm/mq4/side/RadioCard;->frq:F

    .line 162
    if-eqz v0, :cond_3c

    iput p2, p0, Lkm/mq4/side/RadioCard;->needle:F

    .line 163
    :cond_3c
    invoke-virtual {p0}, Lkm/mq4/side/RadioCard;->invalidate()V

    .line 165
    :cond_3f
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_68

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_68

    .line 166
    :goto_4b
    iget-boolean v0, p0, Lkm/mq4/side/RadioCard;->digits:Z

    if-eq v1, v0, :cond_54

    .line 167
    iput-boolean v1, p0, Lkm/mq4/side/RadioCard;->digits:Z

    .line 168
    invoke-virtual {p0}, Lkm/mq4/side/RadioCard;->invalidate()V

    .line 170
    :cond_54
    if-eqz v1, :cond_6a

    .line 171
    const-string v0, ""

    iput-object v0, p0, Lkm/mq4/side/RadioCard;->shownKey:Ljava/lang/String;

    .line 172
    iput-object v3, p0, Lkm/mq4/side/RadioCard;->bmp:Landroid/graphics/Bitmap;

    .line 173
    iget-object v0, p0, Lkm/mq4/side/RadioCard;->pic:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 185
    :cond_61
    :goto_61
    return-void

    :cond_62
    move v0, v2

    .line 160
    goto :goto_2c

    :cond_64
    move v4, v2

    goto :goto_33

    :cond_66
    move v0, v2

    goto :goto_36

    :cond_68
    move v1, v2

    .line 165
    goto :goto_4b

    .line 176
    :cond_6a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 177
    iget-object v1, p0, Lkm/mq4/side/RadioCard;->shownKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_61

    .line 178
    iput-object v0, p0, Lkm/mq4/side/RadioCard;->shownKey:Ljava/lang/String;

    .line 179
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_af

    invoke-static {p3}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 180
    :goto_95
    if-nez v0, :cond_9b

    invoke-direct {p0, p1}, Lkm/mq4/side/RadioCard;->logo(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 181
    :cond_9b
    if-nez v0, :cond_a1

    invoke-direct {p0}, Lkm/mq4/side/RadioCard;->own()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 182
    :cond_a1
    iput-object v0, p0, Lkm/mq4/side/RadioCard;->bmp:Landroid/graphics/Bitmap;

    .line 183
    iget-object v2, p0, Lkm/mq4/side/RadioCard;->pic:Landroid/graphics/Paint;

    if-nez v0, :cond_b1

    move-object v0, v3

    :goto_a8
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 184
    invoke-virtual {p0}, Lkm/mq4/side/RadioCard;->invalidate()V

    goto :goto_61

    :cond_af
    move-object v0, v3

    .line 179
    goto :goto_95

    .line 183
    :cond_b1
    new-instance v1, Landroid/graphics/BitmapShader;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v1, v0, v3, v4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    move-object v0, v1

    goto :goto_a8
.end method

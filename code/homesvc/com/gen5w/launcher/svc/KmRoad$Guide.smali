.class final Lcom/gen5w/launcher/svc/KmRoad$Guide;
.super Ljava/lang/Object;
.source "KmRoad.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmRoad;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Guide"
.end annotation


# static fields
.field static final AGAIN:I = 0xfa0

.field static final LEFT_U:I = 0x3e8

.field private static final NAMES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field static final NONE:Ljava/lang/String; = "G|"

.field private static final OF:Ljava/lang/String; = "com.hkmc.micom.protocol.Navigation$"

.field static final RIGHT_U:I = 0x3e9

.field static final ROUND:I = 0x7d0


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 722
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmRoad$Guide;->NAMES:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 724
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 725
    return-void
.end method

.method static angle(ILjava/lang/String;I)I
    .registers 12

    .prologue
    const/16 v5, 0x1e

    const/4 v4, 0x0

    const/4 v0, -0x1

    const/16 v1, 0x3e9

    const/16 v2, 0x3e8

    .line 752
    sparse-switch p0, :sswitch_data_e2

    .line 792
    const/16 v3, 0x60

    if-lt p0, v3, :cond_49

    const/16 v3, 0x6f

    if-gt p0, v3, :cond_49

    .line 793
    const/16 p2, 0x7d0

    .line 811
    :cond_15
    :goto_15
    return p2

    .line 754
    :sswitch_16
    const/16 p2, 0xfa0

    goto :goto_15

    .line 757
    :sswitch_19
    if-gez p2, :cond_15

    move p2, v0

    goto :goto_15

    .line 759
    :sswitch_1d
    if-gtz p2, :cond_15

    const/16 p2, 0x2d

    goto :goto_15

    .line 761
    :sswitch_22
    if-gtz p2, :cond_15

    const/16 p2, 0x13b

    goto :goto_15

    .line 763
    :sswitch_27
    if-lez p2, :cond_30

    const/16 v0, 0xb4

    if-ge p2, v0, :cond_30

    move v0, v1

    :goto_2e
    move p2, v0

    goto :goto_15

    :cond_30
    move v0, v2

    goto :goto_2e

    :sswitch_32
    move p2, v4

    .line 768
    goto :goto_15

    :sswitch_34
    move p2, v5

    .line 773
    goto :goto_15

    .line 775
    :sswitch_36
    const/16 p2, 0x5a

    goto :goto_15

    .line 777
    :sswitch_39
    const/16 p2, 0x87

    goto :goto_15

    .line 779
    :sswitch_3c
    const/16 p2, 0xe1

    goto :goto_15

    .line 781
    :sswitch_3f
    const/16 p2, 0x10e

    goto :goto_15

    .line 786
    :sswitch_42
    const/16 p2, 0x14a

    goto :goto_15

    :sswitch_45
    move p2, v2

    .line 788
    goto :goto_15

    :sswitch_47
    move p2, v1

    .line 790
    goto :goto_15

    .line 795
    :cond_49
    if-nez p1, :cond_65

    const-string v3, ""

    .line 796
    :goto_4d
    const-string v6, "LEFT"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    .line 797
    const-string v7, "RIGHT"

    invoke-virtual {v3, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    .line 798
    const-string v8, "UTURN"

    invoke-virtual {v3, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_76

    .line 799
    if-eqz v7, :cond_74

    :goto_63
    move p2, v1

    goto :goto_15

    .line 795
    :cond_65
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "[ _-]"

    const-string v7, ""

    invoke-virtual {v3, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_4d

    :cond_74
    move v1, v2

    .line 799
    goto :goto_63

    .line 801
    :cond_76
    const-string v1, "ROUND"

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_86

    const-string v1, "ROTARY"

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_89

    .line 802
    :cond_86
    const/16 p2, 0x7d0

    goto :goto_15

    .line 804
    :cond_89
    if-eq v6, v7, :cond_ca

    .line 805
    const-string v0, "SHARP"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9a

    const/16 v0, 0x87

    .line 806
    :goto_95
    if-eqz v7, :cond_c7

    :goto_97
    move p2, v0

    goto/16 :goto_15

    .line 805
    :cond_9a
    const-string v0, "SLIGHT"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c2

    const-string v0, "FORK"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c2

    const-string v0, "RAMP"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c2

    const-string v0, "EXIT"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c2

    const-string v0, "KEEP"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c4

    :cond_c2
    move v0, v5

    goto :goto_95

    :cond_c4
    const/16 v0, 0x5a

    goto :goto_95

    .line 806
    :cond_c7
    rsub-int v0, v0, 0x168

    goto :goto_97

    .line 808
    :cond_ca
    const-string v1, "STRAIGHT"

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_da

    const-string v1, "AHEAD"

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_dd

    :cond_da
    move p2, v4

    .line 809
    goto/16 :goto_15

    .line 811
    :cond_dd
    if-gtz p2, :cond_15

    move p2, v0

    goto/16 :goto_15

    .line 752
    :sswitch_data_e2
    .sparse-switch
        0xa -> :sswitch_16
        0xd -> :sswitch_19
        0x11 -> :sswitch_1d
        0x12 -> :sswitch_22
        0x19 -> :sswitch_19
        0x1f -> :sswitch_27
        0x40 -> :sswitch_32
        0x41 -> :sswitch_32
        0x42 -> :sswitch_34
        0x43 -> :sswitch_36
        0x44 -> :sswitch_39
        0x45 -> :sswitch_3c
        0x46 -> :sswitch_3f
        0x47 -> :sswitch_42
        0x48 -> :sswitch_45
        0x49 -> :sswitch_47
        0xa0 -> :sswitch_32
        0xa1 -> :sswitch_34
        0xa2 -> :sswitch_42
        0xa3 -> :sswitch_32
        0xa4 -> :sswitch_34
        0xa5 -> :sswitch_42
        0xad -> :sswitch_34
        0xae -> :sswitch_42
    .end sparse-switch
.end method

.method private static degrees(Ljava/lang/String;)I
    .registers 3

    .prologue
    const/4 v0, -0x1

    .line 816
    if-nez p0, :cond_4

    .line 818
    :goto_3
    return v0

    .line 816
    :cond_4
    :try_start_4
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    rem-int/lit16 v1, v1, 0x168

    add-int/lit16 v1, v1, 0x168

    rem-int/lit16 v0, v1, 0x168
    :try_end_12
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_12} :catch_13

    goto :goto_3

    .line 817
    :catch_13
    move-exception v1

    goto :goto_3
.end method

.method private static find(Ljava/lang/String;)Ljava/lang/Class;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class",
            "<*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 894
    :try_start_1
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_4
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_4} :catch_6

    move-result-object v0

    .line 900
    :goto_5
    return-object v0

    .line 895
    :catch_6
    move-exception v2

    .line 896
    new-instance v0, Ljava/io/File;

    const-string v3, "/system/framework"

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    .line 897
    if-nez v0, :cond_16

    new-array v0, v1, [Ljava/lang/String;

    :cond_16
    array-length v3, v0

    :goto_17
    if-ge v1, v3, :cond_6a

    aget-object v4, v0, v1

    .line 898
    const-string v5, ".jar"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_67

    const-string v5, "hkmc"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_43

    const-string v5, "micom"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_43

    const-string v5, "automotive"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_43

    const-string v5, "daudio"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_67

    .line 900
    :cond_43
    :try_start_43
    new-instance v5, Ldalvik/system/PathClassLoader;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "/system/framework/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-class v6, Lcom/gen5w/launcher/svc/KmRoad;

    invoke-virtual {v6}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    invoke-direct {v5, v4, v6}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    invoke-virtual {v5, p0}, Ldalvik/system/PathClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_64
    .catch Ljava/lang/Throwable; {:try_start_43 .. :try_end_64} :catch_66

    move-result-object v0

    goto :goto_5

    .line 901
    :catch_66
    move-exception v4

    .line 897
    :cond_67
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    .line 905
    :cond_6a
    throw v2
.end method

.method static metres(Ljava/lang/String;Ljava/lang/String;)I
    .registers 10

    .prologue
    const/4 v0, 0x0

    const/high16 v3, 0x447a0000    # 1000.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/4 v1, -0x1

    .line 823
    if-nez p0, :cond_a

    .line 853
    :cond_9
    :goto_9
    return v1

    .line 826
    :cond_a
    const/16 v4, 0x20

    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 829
    if-gez v5, :cond_28

    move-object v4, p0

    :goto_13
    :try_start_13
    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    .line 833
    cmpl-float v6, v4, v7

    if-lez v6, :cond_22

    const v6, 0x47c35000    # 100000.0f

    cmpl-float v6, v4, v6

    if-lez v6, :cond_30

    .line 834
    :cond_22
    cmpl-float v2, v4, v7

    if-nez v2, :cond_2e

    :goto_26
    move v1, v0

    goto :goto_9

    .line 829
    :cond_28
    const/4 v4, 0x0

    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    :try_end_2c
    .catch Ljava/lang/NumberFormatException; {:try_start_13 .. :try_end_2c} :catch_97

    move-result-object v4

    goto :goto_13

    :cond_2e
    move v0, v1

    .line 834
    goto :goto_26

    .line 836
    :cond_30
    if-gez v5, :cond_52

    const-string v0, ""

    .line 837
    :goto_34
    invoke-static {p1, v0}, Lcom/gen5w/launcher/svc/KmRoad$Guide;->number(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 838
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 840
    if-ltz v5, :cond_5d

    const/4 v6, 0x4

    if-gt v5, v6, :cond_5d

    .line 841
    const/4 v0, 0x5

    new-array v0, v0, [F

    fill-array-data v0, :array_9a

    aget v2, v0, v5

    .line 853
    :cond_4b
    :goto_4b
    mul-float v0, v4, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v1

    goto :goto_9

    .line 836
    :cond_52
    add-int/lit8 v0, v5, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_34

    .line 842
    :cond_5d
    const/4 v6, 0x4

    if-gt v5, v6, :cond_9

    .line 844
    const-string v1, "mile"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6c

    .line 845
    const v2, 0x44c92000    # 1609.0f

    goto :goto_4b

    .line 846
    :cond_6c
    const-string v1, "km"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7c

    const-string v1, "kilo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7e

    :cond_7c
    move v2, v3

    .line 847
    goto :goto_4b

    .line 848
    :cond_7e
    const-string v1, "m"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4b

    .line 851
    float-to-int v0, v4

    int-to-float v0, v0

    cmpl-float v0, v4, v0

    if-nez v0, :cond_95

    const/high16 v0, 0x41f00000    # 30.0f

    cmpl-float v0, v4, v0

    if-ltz v0, :cond_95

    move v0, v2

    :goto_93
    move v2, v0

    goto :goto_4b

    :cond_95
    move v0, v3

    goto :goto_93

    .line 830
    :catch_97
    move-exception v0

    goto/16 :goto_9

    .line 841
    :array_9a
    .array-data 4
        0x3f800000    # 1.0f
        0x447a0000    # 1000.0f
        0x44c92000    # 1609.0f
        0x3e9c0ebf    # 0.3048f
        0x3f6a161e    # 0.9144f
    .end array-data
.end method

.method static number(Ljava/lang/String;Ljava/lang/String;)I
    .registers 7

    .prologue
    const/4 v4, 0x1

    const/4 v1, -0x1

    .line 858
    if-nez p1, :cond_5

    .line 874
    :goto_4
    return v1

    .line 862
    :cond_5
    sget-object v2, Lcom/gen5w/launcher/svc/KmRoad$Guide;->NAMES:Ljava/util/Map;

    monitor-enter v2

    .line 863
    :try_start_8
    sget-object v0, Lcom/gen5w/launcher/svc/KmRoad$Guide;->NAMES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 864
    if-nez v0, :cond_1b

    .line 865
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmRoad$Guide;->table(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 866
    sget-object v3, Lcom/gen5w/launcher/svc/KmRoad$Guide;->NAMES:Ljava/util/Map;

    invoke-interface {v3, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 868
    :cond_1b
    monitor-exit v2
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_29

    .line 869
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 870
    if-eqz v0, :cond_2c

    .line 871
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_4

    .line 868
    :catchall_29
    move-exception v0

    :try_start_2a
    monitor-exit v2
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_29

    throw v0

    .line 873
    :cond_2c
    const-string v0, "(?:0x([0-9a-fA-F]{1,2})|(?<![0-9.])([0-9]{1,3}))\\)?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 874
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-nez v2, :cond_3f

    move v0, v1

    :goto_3d
    move v1, v0

    goto :goto_4

    :cond_3f
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_50

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x10

    invoke-static {v0, v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_3d

    :cond_50
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    goto :goto_3d
.end method

.method static of(Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    .prologue
    const/16 v11, 0x8

    const/4 v4, 0x0

    const/4 v2, -0x1

    .line 728
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 729
    const-string v0, ""

    .line 730
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    move v3, v4

    :goto_13
    if-ge v3, v7, :cond_7c

    aget-object v8, v6, v3

    .line 731
    const/16 v1, 0x3d

    invoke-virtual {v8, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 732
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 733
    if-gez v9, :cond_47

    const-string v10, ":"

    invoke-virtual {v1, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_47

    .line 734
    const-string v0, "TBT Info:"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    const-string v0, "turn."

    .line 730
    :cond_35
    :goto_35
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_13

    .line 734
    :cond_39
    const-string v0, "TBT SubInfo:"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    const-string v0, "trip."

    goto :goto_35

    :cond_44
    const-string v0, "other."

    goto :goto_35

    .line 735
    :cond_47
    if-lez v9, :cond_35

    .line 736
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "    "

    invoke-virtual {v8, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_79

    move-object v1, v0

    :goto_57
    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v8, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_35

    :cond_79
    const-string v1, ""

    goto :goto_57

    .line 739
    :cond_7c
    const-string v0, "trip.distance"

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "DistanceUnit"

    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/KmRoad$Guide;->metres(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 740
    if-gtz v4, :cond_8f

    .line 741
    const-string v0, "G|"

    .line 747
    :goto_8e
    return-object v0

    .line 743
    :cond_8f
    const-string v0, "turn.Display Type"

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 744
    const-string v1, "DisplayType"

    invoke-static {v1, v0}, Lcom/gen5w/launcher/svc/KmRoad$Guide;->number(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 745
    const-string v1, "turn.Distance"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v3, "Scale"

    invoke-static {v1, v3}, Lcom/gen5w/launcher/svc/KmRoad$Guide;->metres(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 746
    if-eq v6, v11, :cond_af

    if-nez v6, :cond_f6

    :cond_af
    move v0, v2

    .line 747
    :goto_b0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "G|"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eq v6, v11, :cond_cd

    if-eqz v6, :cond_cd

    add-int/lit16 v1, v4, 0x7d0

    if-le v3, v1, :cond_107

    :cond_cd
    :goto_cd
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v0, "CrossName"

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmRoad$Guide;->words(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8e

    .line 746
    :cond_f6
    const-string v1, "turn.Direction"

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmRoad$Guide;->degrees(Ljava/lang/String;)I

    move-result v1

    invoke-static {v6, v0, v1}, Lcom/gen5w/launcher/svc/KmRoad$Guide;->angle(ILjava/lang/String;I)I

    move-result v0

    goto :goto_b0

    :cond_107
    move v2, v3

    .line 747
    goto :goto_cd
.end method

.method private static table(Ljava/lang/String;)Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 878
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 880
    :try_start_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "com.hkmc.micom.protocol.Navigation$"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmRoad$Guide;->find(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v3, "toString"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 881
    :goto_2b
    const/16 v0, 0x100

    if-ge v1, v0, :cond_56

    .line 882
    const/4 v0, 0x0

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    int-to-byte v6, v1

    invoke-static {v6}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 883
    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_54

    const/4 v0, -0x1

    :goto_4a
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 881
    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    :cond_54
    move v0, v1

    .line 883
    goto :goto_4a

    .line 885
    :cond_56
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[road] "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ": "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " names"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_82
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_82} :catch_83

    .line 889
    :goto_82
    return-object v2

    .line 886
    :catch_83
    move-exception v0

    .line 887
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[road] "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_82
.end method

.method static words(Ljava/lang/String;)Ljava/lang/String;
    .registers 14

    .prologue
    const/16 v12, 0x20

    const/4 v11, 0x2

    const/4 v4, 0x1

    const/4 v1, 0x0

    .line 911
    if-nez p0, :cond_a

    .line 912
    const-string v0, ""

    .line 939
    :goto_9
    return-object v0

    .line 914
    :cond_a
    const-string v0, "0x|[^0-9a-fA-F]"

    const-string v2, ""

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 915
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v9, v0, [B

    move v0, v1

    .line 916
    :goto_1b
    array-length v3, v9

    if-ge v0, v3, :cond_34

    .line 917
    mul-int/lit8 v3, v0, 0x2

    mul-int/lit8 v5, v0, 0x2

    add-int/lit8 v5, v5, 0x2

    invoke-virtual {v2, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x10

    invoke-static {v3, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v9, v0

    .line 916
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    :cond_34
    move v2, v1

    .line 919
    :goto_35
    const/4 v0, 0x3

    if-ge v2, v0, :cond_b2

    move v8, v1

    .line 920
    :goto_39
    if-ge v8, v11, :cond_af

    .line 921
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move v0, v2

    move v3, v4

    move v5, v1

    .line 924
    :goto_43
    add-int/lit8 v6, v0, 0x1

    array-length v7, v9

    if-ge v6, v7, :cond_5c

    if-eqz v3, :cond_5c

    .line 925
    if-ne v8, v4, :cond_77

    aget-byte v6, v9, v0

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    add-int/lit8 v7, v0, 0x1

    aget-byte v7, v9, v7

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v6, v7

    move v7, v6

    .line 926
    :goto_5a
    if-nez v7, :cond_86

    .line 934
    :cond_5c
    if-eqz v3, :cond_ab

    if-lt v5, v11, :cond_ab

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/16 v3, 0x28

    if-gt v0, v3, :cond_ab

    .line 935
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x7c

    invoke-virtual {v0, v1, v12}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    .line 925
    :cond_77
    add-int/lit8 v6, v0, 0x1

    aget-byte v6, v9, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    aget-byte v7, v9, v0

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v6, v7

    move v7, v6

    goto :goto_5a

    .line 929
    :cond_86
    const v3, 0xac00

    if-lt v7, v3, :cond_a5

    const v3, 0xd7a3

    if-gt v7, v3, :cond_a5

    move v6, v4

    .line 930
    :goto_91
    if-eqz v6, :cond_a7

    move v3, v4

    :goto_94
    add-int/2addr v5, v3

    .line 931
    if-nez v6, :cond_9d

    if-lt v7, v12, :cond_a9

    const/16 v3, 0x7f

    if-ge v7, v3, :cond_a9

    :cond_9d
    move v3, v4

    .line 932
    :goto_9e
    int-to-char v6, v7

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 924
    add-int/lit8 v0, v0, 0x2

    goto :goto_43

    :cond_a5
    move v6, v1

    .line 929
    goto :goto_91

    :cond_a7
    move v3, v1

    .line 930
    goto :goto_94

    :cond_a9
    move v3, v1

    .line 931
    goto :goto_9e

    .line 920
    :cond_ab
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_39

    .line 919
    :cond_af
    add-int/lit8 v2, v2, 0x1

    goto :goto_35

    .line 939
    :cond_b2
    const-string v0, ""

    goto/16 :goto_9
.end method

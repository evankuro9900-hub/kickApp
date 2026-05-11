.class public final Lcom/dpan/kickmultiviewer/core/MockChannelDataKt;
.super Ljava/lang/Object;
.source "MockChannelData.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMockChannelData.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MockChannelData.kt\ncom/dpan/kickmultiviewer/core/MockChannelDataKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,66:1\n1#2:67\n1137#3,3:68\n*S KotlinDebug\n*F\n+ 1 MockChannelData.kt\ncom/dpan/kickmultiviewer/core/MockChannelDataKt\n*L\n47#1:68,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\u001a\u000e\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0002\u001a\u000e\u0010\n\u001a\u00020\u00022\u0006\u0010\u000b\u001a\u00020\u000c\"\u001a\u0010\u0000\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000\"\u0014\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "KNOWN",
        "",
        "",
        "Lcom/dpan/kickmultiviewer/core/KnownChannel;",
        "PALETTE",
        "",
        "Landroidx/compose/ui/graphics/Color;",
        "channelInfo",
        "Lcom/dpan/kickmultiviewer/core/ChannelInfo;",
        "rawSlug",
        "formatViewers",
        "v",
        "",
        "app"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final KNOWN:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/dpan/kickmultiviewer/core/KnownChannel;",
            ">;"
        }
    .end annotation
.end field

.field private static final PALETTE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/compose/ui/graphics/Color;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 28
    nop

    .line 29
    const/16 v0, 0x8

    new-array v0, v0, [Lkotlin/Pair;

    new-instance v1, Lcom/dpan/kickmultiviewer/core/KnownChannel;

    const/16 v6, 0x8

    const/4 v7, 0x0

    const-string v2, "adinross"

    const-string v3, "Just Chatting"

    const v4, 0x266f8

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v7}, Lcom/dpan/kickmultiviewer/core/KnownChannel;-><init>(Ljava/lang/String;Ljava/lang/String;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v2, "adinross"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 30
    new-instance v3, Lcom/dpan/kickmultiviewer/core/KnownChannel;

    const/16 v8, 0x8

    const/4 v9, 0x0

    const-string v4, "xqc"

    const-string v5, "Just Chatting"

    const v6, 0x15c85

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v9}, Lcom/dpan/kickmultiviewer/core/KnownChannel;-><init>(Ljava/lang/String;Ljava/lang/String;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v1, "xqc"

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    .line 29
    nop

    .line 31
    new-instance v4, Lcom/dpan/kickmultiviewer/core/KnownChannel;

    const/16 v9, 0x8

    const/4 v10, 0x0

    const-string v5, "westcol"

    const-string v6, "Just Chatting"

    const/16 v7, 0x6448

    const/4 v8, 0x0

    invoke-direct/range {v4 .. v10}, Lcom/dpan/kickmultiviewer/core/KnownChannel;-><init>(Ljava/lang/String;Ljava/lang/String;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v1, "westcol"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v0, v4

    .line 29
    nop

    .line 32
    new-instance v5, Lcom/dpan/kickmultiviewer/core/KnownChannel;

    const/16 v10, 0x8

    const/4 v11, 0x0

    const-string v6, "classybeef"

    const-string v7, "Grand Theft Auto V"

    const/16 v8, 0x308f

    const/4 v9, 0x0

    invoke-direct/range {v5 .. v11}, Lcom/dpan/kickmultiviewer/core/KnownChannel;-><init>(Ljava/lang/String;Ljava/lang/String;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v1, "classybeef"

    invoke-static {v1, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v5, 0x3

    aput-object v1, v0, v5

    .line 29
    nop

    .line 33
    new-instance v6, Lcom/dpan/kickmultiviewer/core/KnownChannel;

    const/16 v11, 0x8

    const/4 v12, 0x0

    const-string v7, "trainwreckstv"

    const-string v8, "Slots"

    const/16 v9, 0x49d9

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v12}, Lcom/dpan/kickmultiviewer/core/KnownChannel;-><init>(Ljava/lang/String;Ljava/lang/String;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v1, "trainwreckstv"

    invoke-static {v1, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v6, 0x4

    aput-object v1, v0, v6

    .line 29
    nop

    .line 34
    new-instance v7, Lcom/dpan/kickmultiviewer/core/KnownChannel;

    const/16 v12, 0x8

    const/4 v13, 0x0

    const-string v8, "kaicenat"

    const-string v9, "Just Chatting"

    const v10, 0x22d8a    # 2.00007E-40f

    const/4 v11, 0x0

    invoke-direct/range {v7 .. v13}, Lcom/dpan/kickmultiviewer/core/KnownChannel;-><init>(Ljava/lang/String;Ljava/lang/String;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v1, "kaicenat"

    invoke-static {v1, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v7, 0x5

    aput-object v1, v0, v7

    .line 29
    nop

    .line 35
    new-instance v8, Lcom/dpan/kickmultiviewer/core/KnownChannel;

    const/16 v13, 0x8

    const/4 v14, 0x0

    const-string v9, "nickmercs"

    const-string v10, "Call of Duty: Warzone"

    const/16 v11, 0x7eb8

    const/4 v12, 0x0

    invoke-direct/range {v8 .. v14}, Lcom/dpan/kickmultiviewer/core/KnownChannel;-><init>(Ljava/lang/String;Ljava/lang/String;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v1, "nickmercs"

    invoke-static {v1, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v8, 0x6

    aput-object v1, v0, v8

    .line 29
    nop

    .line 36
    new-instance v9, Lcom/dpan/kickmultiviewer/core/KnownChannel;

    const/16 v14, 0x8

    const/4 v15, 0x0

    const-string v10, "roshtein"

    const-string v11, "Slots"

    const/16 v12, 0x2418

    const/4 v13, 0x0

    invoke-direct/range {v9 .. v15}, Lcom/dpan/kickmultiviewer/core/KnownChannel;-><init>(Ljava/lang/String;Ljava/lang/String;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v1, "roshtein"

    invoke-static {v1, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v9, 0x7

    aput-object v1, v0, v9

    .line 29
    nop

    .line 28
    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/dpan/kickmultiviewer/core/MockChannelDataKt;->KNOWN:Ljava/util/Map;

    .line 39
    nop

    .line 40
    new-array v0, v8, [Landroidx/compose/ui/graphics/Color;

    const-wide v8, 0xff3b0014L

    invoke-static {v8, v9}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v8

    invoke-static {v8, v9}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v1

    aput-object v1, v0, v2

    const-wide v1, 0xff0f3a1aL

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v1

    aput-object v1, v0, v3

    const-wide v1, 0xff1b2d5aL

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v1

    aput-object v1, v0, v4

    .line 41
    const-wide v1, 0xff003049L

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v1

    aput-object v1, v0, v5

    .line 40
    nop

    .line 41
    const-wide v1, 0xff4a1d1fL

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v1

    aput-object v1, v0, v6

    .line 40
    nop

    .line 41
    const-wide v1, 0xff2d1f4aL

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v1

    aput-object v1, v0, v7

    .line 40
    nop

    .line 39
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/dpan/kickmultiviewer/core/MockChannelDataKt;->PALETTE:Ljava/util/List;

    return-void
.end method

.method public static final channelInfo(Ljava/lang/String;)Lcom/dpan/kickmultiviewer/core/ChannelInfo;
    .locals 13
    .param p0, "rawSlug"    # Ljava/lang/String;

    const-string v0, "rawSlug"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 67
    const/4 v0, 0x0

    .line 45
    .local v0, "$i$a$-ifBlank-MockChannelDataKt$channelInfo$slug$1\\1\\45\\0":I
    nop

    .end local v0    # "$i$a$-ifBlank-MockChannelDataKt$channelInfo$slug$1\\1\\45\\0":I
    const-string v0, "channel"

    :cond_0
    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    .line 46
    .local v2, "slug":Ljava/lang/String;
    sget-object v0, Lcom/dpan/kickmultiviewer/core/MockChannelDataKt;->KNOWN:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dpan/kickmultiviewer/core/KnownChannel;

    .line 47
    .local v0, "known":Lcom/dpan/kickmultiviewer/core/KnownChannel;
    move-object v1, v2

    check-cast v1, Ljava/lang/CharSequence;

    .local v1, "$this$fold\\2":Ljava/lang/CharSequence;
    const/4 v3, 0x0

    .local v3, "initial\\2":I
    const/4 v4, 0x0

    .line 68
    .local v4, "$i$f$fold\\2\\47":I
    move v5, v3

    .line 69
    .local v5, "accumulator\\2":I
    const/4 v6, 0x0

    move v7, v6

    :goto_0
    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-ge v7, v8, :cond_1

    invoke-interface {v1, v7}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v8

    .local v8, "element\\2":C
    move v9, v5

    .local v9, "acc\\3":I
    move v10, v8

    .local v10, "c\\3":C
    const/4 v11, 0x0

    .line 47
    .local v11, "$i$a$-fold-MockChannelDataKt$channelInfo$hash$1\\3\\69\\0":I
    mul-int/lit8 v12, v9, 0x1f

    add-int/2addr v12, v10

    .line 69
    .end local v9    # "acc\\3":I
    .end local v10    # "c\\3":C
    .end local v11    # "$i$a$-fold-MockChannelDataKt$channelInfo$hash$1\\3\\69\\0":I
    move v5, v12

    .end local v8    # "element\\2":C
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 70
    :cond_1
    nop

    .line 47
    .end local v1    # "$this$fold\\2":Ljava/lang/CharSequence;
    .end local v3    # "initial\\2":I
    .end local v4    # "$i$f$fold\\2\\47":I
    .end local v5    # "accumulator\\2":I
    nop

    .line 67
    .local v5, "it\\4":I
    const/4 v1, 0x0

    .line 47
    .local v1, "$i$a$-let-MockChannelDataKt$channelInfo$hash$2\\4\\47\\0":I
    if-gez v5, :cond_2

    neg-int v3, v5

    move v5, v3

    .end local v1    # "$i$a$-let-MockChannelDataKt$channelInfo$hash$2\\4\\47\\0":I
    .end local v5    # "it\\4":I
    :cond_2
    move v12, v5

    .line 48
    .local v12, "hash":I
    nop

    .line 49
    nop

    .line 50
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/core/KnownChannel;->getDisplay()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    move-object v3, v1

    goto :goto_2

    :cond_4
    :goto_1
    move-object v3, v2

    .line 51
    :goto_2
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/core/KnownChannel;->getCategory()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_6

    :cond_5
    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/String;

    const-string v4, "Just Chatting"

    aput-object v4, v1, v6

    const-string v4, "Slots"

    const/4 v5, 0x1

    aput-object v4, v1, v5

    const/4 v4, 0x2

    const-string v5, "GTA V"

    aput-object v5, v1, v4

    const/4 v4, 0x3

    const-string v5, "Music"

    aput-object v5, v1, v4

    const/4 v4, 0x4

    const-string v5, "League of Legends"

    aput-object v5, v1, v4

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    rem-int/lit8 v4, v12, 0x5

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    :cond_6
    move-object v4, v1

    .line 52
    const-string v1, " on Kick"

    const-string v5, "LIVE \u2014 "

    if-eqz v0, :cond_7

    .line 67
    move-object v7, v0

    .local v7, "it\\5":Lcom/dpan/kickmultiviewer/core/KnownChannel;
    const/4 v8, 0x0

    .line 52
    .local v8, "$i$a$-let-MockChannelDataKt$channelInfo$1\\5\\52\\0":I
    invoke-virtual {v7}, Lcom/dpan/kickmultiviewer/core/KnownChannel;->getDisplay()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .end local v7    # "it\\5":Lcom/dpan/kickmultiviewer/core/KnownChannel;
    .end local v8    # "$i$a$-let-MockChannelDataKt$channelInfo$1\\5\\52\\0":I
    if-nez v7, :cond_8

    :cond_7
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :cond_8
    move-object v5, v7

    .line 53
    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/core/KnownChannel;->getViewers()I

    move-result v1

    goto :goto_3

    :cond_9
    const v1, 0xc350

    rem-int v1, v12, v1

    add-int/lit16 v1, v1, 0x5dc

    .line 54
    :goto_3
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/core/KnownChannel;->getVerified()Z

    move-result v6

    :cond_a
    move v7, v6

    .line 55
    nop

    .line 56
    sget-object v6, Lcom/dpan/kickmultiviewer/core/MockChannelDataKt;->PALETTE:Ljava/util/List;

    sget-object v8, Lcom/dpan/kickmultiviewer/core/MockChannelDataKt;->PALETTE:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    rem-int v8, v12, v8

    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/compose/ui/graphics/Color;

    invoke-virtual {v6}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v9

    .line 48
    move v6, v1

    new-instance v1, Lcom/dpan/kickmultiviewer/core/ChannelInfo;

    const/4 v8, 0x1

    const/4 v11, 0x0

    invoke-direct/range {v1 .. v11}, Lcom/dpan/kickmultiviewer/core/ChannelInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZZJLkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1
.end method

.method public static final formatViewers(I)Ljava/lang/String;
    .locals 7
    .param p0, "v"    # I

    .line 60
    nop

    .line 61
    const v0, 0xf4240

    const-string v1, "format(...)"

    const/4 v2, 0x1

    if-lt p0, v0, :cond_0

    int-to-double v3, p0

    const-wide v5, 0x412e848000000000L    # 1000000.0

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    const-string v2, "%.1fM"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 62
    :cond_0
    const/16 v0, 0x2710

    const-wide v3, 0x408f400000000000L    # 1000.0

    if-lt p0, v0, :cond_1

    int-to-double v5, p0

    div-double/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    const-string v2, "%.1fK"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 63
    :cond_1
    const/16 v0, 0x3e8

    if-lt p0, v0, :cond_2

    int-to-double v5, p0

    div-double/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    const-string v2, "%.2fK"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 64
    :cond_2
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 65
    :goto_0
    return-object v0
.end method

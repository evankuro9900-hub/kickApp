.class public abstract Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;
.super Ljava/lang/Object;
.source "CacheWindowLogic.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCacheWindowLogic.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CacheWindowLogic.kt\nandroidx/compose/foundation/lazy/layout/CacheWindowLogic\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 CacheWindowLogic.kt\nandroidx/compose/foundation/lazy/layout/CacheWindowLogicKt\n+ 4 IntObjectMap.kt\nandroidx/collection/MutableIntObjectMap\n+ 5 IntObjectMap.kt\nandroidx/collection/IntObjectMap\n+ 6 ScatterMap.kt\nandroidx/collection/ScatterMapKt\n+ 7 ListUtils.kt\nandroidx/compose/ui/util/ListUtilsKt\n+ 8 IntIntMap.kt\nandroidx/collection/IntIntMap\n+ 9 IntSet.kt\nandroidx/collection/IntSet\n*L\n1#1,470:1\n1#2:471\n1#2:473\n464#3:472\n465#3:474\n747#4:475\n749#4:489\n750#4,3:495\n753#4:504\n354#5,6:476\n364#5,3:483\n367#5,2:487\n370#5,6:498\n390#5,3:520\n354#5,6:523\n364#5,3:530\n367#5,9:534\n393#5:543\n1399#6:482\n1270#6:486\n1399#6:529\n1270#6:533\n1399#6:553\n1270#6:557\n1399#6:579\n1270#6:583\n35#7,5:490\n35#7,5:505\n35#7,5:510\n35#7,5:515\n35#7,5:586\n395#8,3:544\n359#8,6:547\n369#8,3:554\n372#8,9:558\n398#8:567\n255#9,4:568\n225#9,7:572\n236#9,3:580\n239#9,2:584\n242#9,6:591\n259#9:597\n*S KotlinDebug\n*F\n+ 1 CacheWindowLogic.kt\nandroidx/compose/foundation/lazy/layout/CacheWindowLogic\n*L\n126#1:473\n126#1:472\n126#1:474\n212#1:475\n212#1:489\n212#1:495,3\n212#1:504\n212#1:476,6\n212#1:483,3\n212#1:487,2\n212#1:498,6\n393#1:520,3\n393#1:523,6\n393#1:530,3\n393#1:534,9\n393#1:543\n212#1:482\n212#1:486\n393#1:529\n393#1:533\n395#1:553\n395#1:557\n397#1:579\n397#1:583\n213#1:490,5\n348#1:505,5\n356#1:510,5\n387#1:515,5\n398#1:586,5\n395#1:544,3\n395#1:547,6\n395#1:554,3\n395#1:558,9\n395#1:567\n397#1:568,4\n397#1:572,7\n397#1:580,3\n397#1:584,2\n397#1:591,6\n397#1:597\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008 \u0008!\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0012\u0010\u001e\u001a\u00020\u001f*\u00020 2\u0006\u0010!\u001a\u00020\u000fJ\u0008\u0010\"\u001a\u00020\u001fH\u0002J\n\u0010#\u001a\u00020\u001f*\u00020 J\u0006\u0010$\u001a\u00020\u0013J\u0014\u0010%\u001a\u00020\u001f*\u00020 2\u0006\u0010!\u001a\u00020\u000fH\u0002J\u0014\u0010&\u001a\u00020\u001f*\u00020 2\u0006\u0010!\u001a\u00020\u000fH\u0002J\u0014\u0010\'\u001a\u00020\u001f*\u00020 2\u0006\u0010(\u001a\u00020\u0013H\u0002J\u0006\u0010)\u001a\u00020\u001fJD\u0010*\u001a\u00020\u001f*\u00020 2\u0006\u0010+\u001a\u00020\u00112\u0006\u0010,\u001a\u00020\u00112\u0006\u0010-\u001a\u00020\u00112\u0006\u0010.\u001a\u00020\u00112\u0006\u0010/\u001a\u00020\u00112\u0006\u00100\u001a\u00020\u000f2\u0006\u00101\u001a\u00020\u0013H\u0002J@\u00102\u001a\u00020\u001f2\u0006\u0010+\u001a\u00020\u00112\u0006\u0010,\u001a\u00020\u00112\u0006\u0010.\u001a\u00020\u00112\u0006\u0010/\u001a\u00020\u00112\u0006\u00103\u001a\u00020\u00112\u0006\u00100\u001a\u00020\u000f2\u0006\u0010\u001d\u001a\u00020\u0011H\u0002J\u001c\u00104\u001a\u00020\u0011*\u00020 2\u0006\u00105\u001a\u00020\u00112\u0006\u00106\u001a\u00020\u0013H\u0002J\u0018\u00107\u001a\u00020\u001f2\u0006\u00105\u001a\u00020\u00112\u0006\u00108\u001a\u00020\u0011H\u0002J\u0018\u00109\u001a\u00020\u001f2\u0006\u00105\u001a\u00020\u00112\u0006\u00108\u001a\u00020\u0011H\u0002J\u0018\u0010:\u001a\u00020\u001f2\u0006\u0010;\u001a\u00020\u00112\u0006\u0010<\u001a\u00020\u0011H\u0002J\u001c\u0010=\u001a\u00020\u001f*\u00020 2\u0006\u00105\u001a\u00020\u00112\u0006\u0010>\u001a\u00020\u0011H\u0002J\u000c\u0010?\u001a\u00020\u001f*\u00020 H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\t0\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0015\u001a\u00020\u00112\u0006\u0010\u0014\u001a\u00020\u0011@BX\u0080\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u001e\u0010\u0018\u001a\u00020\u00112\u0006\u0010\u0014\u001a\u00020\u0011@BX\u0080\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0017R\u000e\u0010\u001a\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006@"
    }
    d2 = {
        "Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;",
        "",
        "cacheWindow",
        "Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;",
        "<init>",
        "(Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;)V",
        "prefetchWindowHandles",
        "Landroidx/collection/MutableIntObjectMap;",
        "",
        "Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;",
        "indicesToRemove",
        "Landroidx/collection/MutableIntSet;",
        "windowCache",
        "Landroidx/collection/MutableIntIntMap;",
        "previousPassDelta",
        "",
        "previousPassItemCount",
        "",
        "hasUpdatedVisibleItemsOnce",
        "",
        "value",
        "prefetchWindowStartLine",
        "getPrefetchWindowStartLine$foundation_release",
        "()I",
        "prefetchWindowEndLine",
        "getPrefetchWindowEndLine$foundation_release",
        "prefetchWindowStartExtraSpace",
        "prefetchWindowEndExtraSpace",
        "shouldRefillWindow",
        "itemsCount",
        "onScroll",
        "",
        "Landroidx/compose/foundation/lazy/layout/CacheWindowScope;",
        "delta",
        "traceWindowInfo",
        "onVisibleItemsUpdated",
        "hasValidBounds",
        "fillCacheWindowBackward",
        "fillCacheWindowForward",
        "refillWindow",
        "refillForward",
        "resetStrategy",
        "onPrefetchForward",
        "visibleWindowStart",
        "visibleWindowEnd",
        "prefetchForwardWindow",
        "mainAxisExtraSpaceEnd",
        "mainAxisExtraSpaceStart",
        "scrollDelta",
        "applyForwardPrefetch",
        "onKeepAround",
        "keepAroundWindow",
        "getItemSizeOrPrefetch",
        "index",
        "isUrgent",
        "cachePrefetchedItem",
        "size",
        "cacheVisibleItemsInfo",
        "removeOutOfBoundsItems",
        "startLine",
        "endLine",
        "onItemPrefetched",
        "itemSize",
        "scheduleNextItemIfNeeded",
        "foundation_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# instance fields
.field private final cacheWindow:Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;

.field private hasUpdatedVisibleItemsOnce:Z

.field private final indicesToRemove:Landroidx/collection/MutableIntSet;

.field private itemsCount:I

.field private prefetchWindowEndExtraSpace:I

.field private prefetchWindowEndLine:I

.field private final prefetchWindowHandles:Landroidx/collection/MutableIntObjectMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/MutableIntObjectMap<",
            "Ljava/util/List<",
            "Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;",
            ">;>;"
        }
    .end annotation
.end field

.field private prefetchWindowStartExtraSpace:I

.field private prefetchWindowStartLine:I

.field private previousPassDelta:F

.field private previousPassItemCount:I

.field private shouldRefillWindow:Z

.field private final windowCache:Landroidx/collection/MutableIntIntMap;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;)V
    .locals 1
    .param p1, "cacheWindow"    # Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->cacheWindow:Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;

    .line 36
    invoke-static {}, Landroidx/collection/IntObjectMapKt;->mutableIntObjectMapOf()Landroidx/collection/MutableIntObjectMap;

    move-result-object v0

    iput-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowHandles:Landroidx/collection/MutableIntObjectMap;

    .line 38
    invoke-static {}, Landroidx/collection/IntSetKt;->mutableIntSetOf()Landroidx/collection/MutableIntSet;

    move-result-object v0

    iput-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->indicesToRemove:Landroidx/collection/MutableIntSet;

    .line 43
    invoke-static {}, Landroidx/collection/IntIntMapKt;->mutableIntIntMapOf()Landroidx/collection/MutableIntIntMap;

    move-result-object v0

    iput-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->windowCache:Landroidx/collection/MutableIntIntMap;

    .line 45
    const/4 v0, -0x1

    iput v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->previousPassItemCount:I

    .line 56
    const v0, 0x7fffffff

    iput v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    .line 59
    const/high16 v0, -0x80000000

    iput v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    .line 33
    return-void
.end method

.method private final cachePrefetchedItem(II)V
    .locals 1
    .param p1, "index"    # I
    .param p2, "size"    # I

    .line 363
    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->windowCache:Landroidx/collection/MutableIntIntMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/MutableIntIntMap;->set(II)V

    .line 364
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    if-le p1, v0, :cond_0

    .line 365
    iput p1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    .line 366
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndExtraSpace:I

    sub-int/2addr v0, p2

    iput v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndExtraSpace:I

    goto :goto_0

    .line 367
    :cond_0
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    if-ge p1, v0, :cond_1

    .line 368
    iput p1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    .line 369
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartExtraSpace:I

    sub-int/2addr v0, p2

    iput v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartExtraSpace:I

    .line 371
    :cond_1
    :goto_0
    return-void
.end method

.method private final cacheVisibleItemsInfo(II)V
    .locals 7
    .param p1, "index"    # I
    .param p2, "size"    # I

    .line 379
    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->windowCache:Landroidx/collection/MutableIntIntMap;

    invoke-virtual {v0, p1}, Landroidx/collection/MutableIntIntMap;->containsKey(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->windowCache:Landroidx/collection/MutableIntIntMap;

    invoke-virtual {v0, p1}, Landroidx/collection/MutableIntIntMap;->get(I)I

    move-result v0

    if-eq v0, p2, :cond_0

    .line 380
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->shouldRefillWindow:Z

    .line 383
    :cond_0
    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->windowCache:Landroidx/collection/MutableIntIntMap;

    invoke-virtual {v0, p1, p2}, Landroidx/collection/MutableIntIntMap;->set(II)V

    .line 385
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    .line 386
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    .line 387
    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowHandles:Landroidx/collection/MutableIntObjectMap;

    invoke-virtual {v0, p1}, Landroidx/collection/MutableIntObjectMap;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_2

    .local v0, "$this$fastForEach$iv":Ljava/util/List;
    const/4 v1, 0x0

    .line 515
    .local v1, "$i$f$fastForEach":I
    const/4 v2, 0x0

    .local v2, "index$iv":I
    move-object v3, v0

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3

    :goto_0
    if-ge v2, v3, :cond_1

    .line 516
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 517
    .local v4, "item$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;

    .local v5, "it":Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;
    const/4 v6, 0x0

    .line 387
    .local v6, "$i$a$-fastForEach-CacheWindowLogic$cacheVisibleItemsInfo$1":I
    invoke-interface {v5}, Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;->cancel()V

    .line 517
    .end local v5    # "it":Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;
    .end local v6    # "$i$a$-fastForEach-CacheWindowLogic$cacheVisibleItemsInfo$1":I
    nop

    .line 515
    .end local v4    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 519
    .end local v2    # "index$iv":I
    :cond_1
    nop

    .line 388
    .end local v0    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v1    # "$i$f$fastForEach":I
    :cond_2
    return-void
.end method

.method private final fillCacheWindowBackward(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;F)V
    .locals 12
    .param p1, "$this$fillCacheWindowBackward"    # Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    .param p2, "delta"    # F

    .line 145
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getHasVisibleItems()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 146
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getMainAxisViewportSize()I

    move-result v0

    .line 149
    .local v0, "viewport":I
    iget-object v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->cacheWindow:Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;

    .line 471
    .local v1, "$this$fillCacheWindowBackward_u24lambda_u242":Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;
    const/4 v2, 0x0

    .line 149
    .local v2, "$i$a$-with-CacheWindowLogic$fillCacheWindowBackward$keepAroundWindow$1":I
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getDensity()Landroidx/compose/ui/unit/Density;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-interface {v1, v3, v0}, Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;->calculateBehindWindow(Landroidx/compose/ui/unit/Density;I)I

    move-result v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 148
    .end local v1    # "$this$fillCacheWindowBackward_u24lambda_u242":Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;
    .end local v2    # "$i$a$-with-CacheWindowLogic$fillCacheWindowBackward$keepAroundWindow$1":I
    :goto_0
    move v9, v3

    .line 152
    .local v9, "keepAroundWindow":I
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getTotalItemsCount()I

    move-result v1

    iput v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->itemsCount:I

    .line 155
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getFirstVisibleLineIndex()I

    move-result v5

    .line 156
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getLastVisibleLineIndex()I

    move-result v6

    .line 159
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getTotalItemsCount()I

    move-result v11

    .line 160
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getMainAxisExtraSpaceStart()I

    move-result v8

    .line 161
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getMainAxisExtraSpaceEnd()I

    move-result v7

    .line 154
    nop

    .line 155
    nop

    .line 156
    nop

    .line 161
    nop

    .line 160
    nop

    .line 157
    nop

    .line 158
    nop

    .line 159
    nop

    .line 154
    move-object v4, p0

    move v10, p2

    .end local p2    # "delta":F
    .local v10, "delta":F
    invoke-direct/range {v4 .. v11}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->onKeepAround(IIIIIFI)V

    goto :goto_1

    .line 145
    .end local v0    # "viewport":I
    .end local v9    # "keepAroundWindow":I
    .end local v10    # "delta":F
    .restart local p2    # "delta":F
    :cond_1
    move v10, p2

    .line 164
    .end local p2    # "delta":F
    .restart local v10    # "delta":F
    :goto_1
    return-void
.end method

.method private final fillCacheWindowForward(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;F)V
    .locals 10
    .param p1, "$this$fillCacheWindowForward"    # Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    .param p2, "delta"    # F

    .line 167
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getHasVisibleItems()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 168
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getMainAxisViewportSize()I

    move-result v0

    .line 171
    .local v0, "viewport":I
    iget-object v2, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->cacheWindow:Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;

    .line 471
    .local v2, "$this$fillCacheWindowForward_u24lambda_u243":Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;
    const/4 v3, 0x0

    .line 171
    .local v3, "$i$a$-with-CacheWindowLogic$fillCacheWindowForward$prefetchForwardWindow$1":I
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getDensity()Landroidx/compose/ui/unit/Density;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    invoke-interface {v2, v4, v0}, Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;->calculateAheadWindow(Landroidx/compose/ui/unit/Density;I)I

    move-result v4

    goto :goto_0

    :cond_0
    move v4, v5

    .line 170
    .end local v2    # "$this$fillCacheWindowForward_u24lambda_u243":Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;
    .end local v3    # "$i$a$-with-CacheWindowLogic$fillCacheWindowForward$prefetchForwardWindow$1":I
    :goto_0
    nop

    .line 174
    .local v4, "prefetchForwardWindow":I
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getFirstVisibleLineIndex()I

    move-result v3

    .line 175
    move v2, v5

    move v5, v4

    .end local v4    # "prefetchForwardWindow":I
    .local v5, "prefetchForwardWindow":I
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getLastVisibleLineIndex()I

    move-result v4

    .line 178
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getMainAxisExtraSpaceStart()I

    move-result v7

    .line 179
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getMainAxisExtraSpaceEnd()I

    move-result v6

    .line 180
    const/4 v8, 0x0

    cmpg-float v8, p2, v8

    if-gtz v8, :cond_1

    const/4 v2, 0x1

    :cond_1
    move v9, v2

    .line 173
    nop

    .line 174
    nop

    .line 175
    nop

    .line 176
    nop

    .line 179
    nop

    .line 178
    nop

    .line 177
    nop

    .line 180
    nop

    .line 173
    move-object v1, p0

    move-object v2, p1

    move v8, p2

    invoke-direct/range {v1 .. v9}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->onPrefetchForward(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;IIIIIFZ)V

    .line 183
    .end local v0    # "viewport":I
    .end local v5    # "prefetchForwardWindow":I
    :cond_2
    return-void
.end method

.method private final getItemSizeOrPrefetch(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;IZ)I
    .locals 8
    .param p1, "$this$getItemSizeOrPrefetch"    # Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    .param p2, "index"    # I
    .param p3, "isUrgent"    # Z

    .line 344
    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->windowCache:Landroidx/collection/MutableIntIntMap;

    invoke-virtual {v0, p2}, Landroidx/collection/MutableIntIntMap;->containsKey(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 345
    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->windowCache:Landroidx/collection/MutableIntIntMap;

    invoke-virtual {v0, p2}, Landroidx/collection/MutableIntIntMap;->get(I)I

    move-result v0

    goto :goto_2

    .line 346
    :cond_0
    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowHandles:Landroidx/collection/MutableIntObjectMap;

    invoke-virtual {v0, p2}, Landroidx/collection/MutableIntObjectMap;->containsKey(I)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    .line 348
    if-eqz p3, :cond_2

    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowHandles:Landroidx/collection/MutableIntObjectMap;

    invoke-virtual {v0, p2}, Landroidx/collection/MutableIntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_2

    .local v0, "$this$fastForEach$iv":Ljava/util/List;
    const/4 v2, 0x0

    .line 505
    .local v2, "$i$f$fastForEach":I
    const/4 v3, 0x0

    .local v3, "index$iv":I
    move-object v4, v0

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v4

    :goto_0
    if-ge v3, v4, :cond_1

    .line 506
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 507
    .local v5, "item$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;

    .local v6, "it":Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;
    const/4 v7, 0x0

    .line 348
    .local v7, "$i$a$-fastForEach-CacheWindowLogic$getItemSizeOrPrefetch$1":I
    invoke-interface {v6}, Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;->markAsUrgent()V

    .line 507
    .end local v6    # "it":Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;
    .end local v7    # "$i$a$-fastForEach-CacheWindowLogic$getItemSizeOrPrefetch$1":I
    nop

    .line 505
    .end local v5    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 509
    .end local v3    # "index$iv":I
    :cond_1
    nop

    .line 349
    .end local v0    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v2    # "$i$f$fastForEach":I
    :cond_2
    move v0, v1

    goto :goto_2

    .line 352
    :cond_3
    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowHandles:Landroidx/collection/MutableIntObjectMap;

    .line 353
    new-instance v2, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;Landroidx/compose/foundation/lazy/layout/CacheWindowScope;)V

    invoke-interface {p1, p2, v2}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->schedulePrefetch(ILkotlin/jvm/functions/Function2;)Ljava/util/List;

    move-result-object v2

    .line 352
    invoke-virtual {v0, p2, v2}, Landroidx/collection/MutableIntObjectMap;->set(ILjava/lang/Object;)V

    .line 356
    if-eqz p3, :cond_5

    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowHandles:Landroidx/collection/MutableIntObjectMap;

    invoke-virtual {v0, p2}, Landroidx/collection/MutableIntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_5

    .restart local v0    # "$this$fastForEach$iv":Ljava/util/List;
    const/4 v2, 0x0

    .line 510
    .restart local v2    # "$i$f$fastForEach":I
    const/4 v3, 0x0

    .restart local v3    # "index$iv":I
    move-object v4, v0

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v4

    :goto_1
    if-ge v3, v4, :cond_4

    .line 511
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 512
    .restart local v5    # "item$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;

    .restart local v6    # "it":Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;
    const/4 v7, 0x0

    .line 356
    .local v7, "$i$a$-fastForEach-CacheWindowLogic$getItemSizeOrPrefetch$3":I
    invoke-interface {v6}, Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;->markAsUrgent()V

    .line 512
    .end local v6    # "it":Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;
    .end local v7    # "$i$a$-fastForEach-CacheWindowLogic$getItemSizeOrPrefetch$3":I
    nop

    .line 510
    .end local v5    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 514
    .end local v3    # "index$iv":I
    :cond_4
    nop

    .line 357
    .end local v0    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v2    # "$i$f$fastForEach":I
    :cond_5
    move v0, v1

    .line 344
    :goto_2
    return v0
.end method

.method static final getItemSizeOrPrefetch$lambda$8(Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;Landroidx/compose/foundation/lazy/layout/CacheWindowScope;II)Lkotlin/Unit;
    .locals 1
    .param p0, "this$0"    # Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;
    .param p1, "$this_getItemSizeOrPrefetch"    # Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    .param p2, "prefetchedIndex"    # I
    .param p3, "size"    # I

    .line 354
    invoke-direct {p0, p1, p2, p3}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->onItemPrefetched(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;II)V

    .line 355
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private final onItemPrefetched(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;II)V
    .locals 0
    .param p1, "$this$onItemPrefetched"    # Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    .param p2, "index"    # I
    .param p3, "itemSize"    # I

    .line 408
    invoke-direct {p0, p2, p3}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->cachePrefetchedItem(II)V

    .line 409
    invoke-direct {p0, p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->scheduleNextItemIfNeeded(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;)V

    .line 410
    invoke-direct {p0}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->traceWindowInfo()V

    .line 411
    return-void
.end method

.method private final onKeepAround(IIIIIFI)V
    .locals 2
    .param p1, "visibleWindowStart"    # I
    .param p2, "visibleWindowEnd"    # I
    .param p3, "mainAxisExtraSpaceEnd"    # I
    .param p4, "mainAxisExtraSpaceStart"    # I
    .param p5, "keepAroundWindow"    # I
    .param p6, "scrollDelta"    # F
    .param p7, "itemsCount"    # I

    .line 311
    const/4 v0, 0x0

    cmpg-float v0, p6, v0

    if-gtz v0, :cond_2

    .line 312
    sub-int v0, p5, p4

    iput v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartExtraSpace:I

    .line 313
    iput p1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    .line 314
    :goto_0
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartExtraSpace:I

    if-lez v0, :cond_1

    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    if-lez v0, :cond_1

    .line 316
    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->windowCache:Landroidx/collection/MutableIntIntMap;

    iget v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroidx/collection/MutableIntIntMap;->containsKey(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 317
    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->windowCache:Landroidx/collection/MutableIntIntMap;

    iget v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroidx/collection/MutableIntIntMap;->get(I)I

    move-result v0

    .line 316
    nop

    .line 315
    nop

    .line 322
    .local v0, "item":I
    iget v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    .line 323
    iget v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartExtraSpace:I

    sub-int/2addr v1, v0

    iput v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartExtraSpace:I

    .end local v0    # "item":I
    goto :goto_0

    .line 319
    :cond_0
    nop

    .line 325
    :cond_1
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->removeOutOfBoundsItems(II)V

    goto :goto_2

    .line 327
    :cond_2
    sub-int v0, p5, p3

    iput v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndExtraSpace:I

    .line 328
    iput p2, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    .line 329
    :goto_1
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndExtraSpace:I

    if-lez v0, :cond_4

    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    if-ge v0, p7, :cond_4

    .line 331
    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->windowCache:Landroidx/collection/MutableIntIntMap;

    iget v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/collection/MutableIntIntMap;->containsKey(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 332
    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->windowCache:Landroidx/collection/MutableIntIntMap;

    iget v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/collection/MutableIntIntMap;->get(I)I

    move-result v0

    .line 331
    nop

    .line 330
    nop

    .line 336
    .restart local v0    # "item":I
    iget v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    .line 337
    iget v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndExtraSpace:I

    sub-int/2addr v1, v0

    iput v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndExtraSpace:I

    .end local v0    # "item":I
    goto :goto_1

    .line 334
    :cond_3
    nop

    .line 339
    :cond_4
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, p7, -0x1

    invoke-direct {p0, v0, v1}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->removeOutOfBoundsItems(II)V

    .line 341
    :goto_2
    return-void
.end method

.method private final onPrefetchForward(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;IIIIIFZ)V
    .locals 7
    .param p1, "$this$onPrefetchForward"    # Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    .param p2, "visibleWindowStart"    # I
    .param p3, "visibleWindowEnd"    # I
    .param p4, "prefetchForwardWindow"    # I
    .param p5, "mainAxisExtraSpaceEnd"    # I
    .param p6, "mainAxisExtraSpaceStart"    # I
    .param p7, "scrollDelta"    # F
    .param p8, "applyForwardPrefetch"    # Z

    .line 233
    invoke-static {p7}, Ljava/lang/Math;->signum(F)F

    move-result v0

    iget v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->previousPassDelta:F

    invoke-static {v1}, Ljava/lang/Math;->signum(F)F

    move-result v1

    cmpg-float v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    xor-int/2addr v0, v2

    .line 235
    .local v0, "changedScrollDirection":Z
    const/4 v3, -0x1

    if-eqz p8, :cond_5

    .line 236
    if-nez v0, :cond_2

    iget-boolean v4, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->shouldRefillWindow:Z

    if-eqz v4, :cond_1

    goto :goto_1

    .line 240
    :cond_1
    iget v4, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndExtraSpace:I

    invoke-static {p7}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-static {v5}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v5

    add-int/2addr v4, v5

    iput v4, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndExtraSpace:I

    goto :goto_2

    .line 237
    :cond_2
    :goto_1
    sub-int v4, p4, p5

    iput v4, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndExtraSpace:I

    .line 238
    iput p3, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    .line 244
    :goto_2
    iget v4, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndExtraSpace:I

    if-lez v4, :cond_a

    .line 245
    iget v4, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    invoke-interface {p1, v4}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getLastIndexInLine(I)I

    move-result v4

    if-eq v4, v3, :cond_a

    .line 246
    iget v4, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    invoke-interface {p1, v4}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getLastIndexInLine(I)I

    move-result v4

    iget v5, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->itemsCount:I

    sub-int/2addr v5, v2

    if-ge v4, v5, :cond_a

    .line 251
    iget v4, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    add-int/2addr v4, v2

    add-int/lit8 v5, p3, 0x1

    if-ne v4, v5, :cond_4

    .line 252
    invoke-static {p7}, Ljava/lang/Math;->abs(F)F

    move-result v4

    int-to-float v5, p5

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_3

    move v4, v2

    goto :goto_3

    :cond_3
    move v4, v1

    goto :goto_3

    .line 254
    :cond_4
    move v4, v1

    .line 251
    :goto_3
    nop

    .line 250
    nop

    .line 259
    .local v4, "isUrgent":Z
    iget v5, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    add-int/2addr v5, v2

    invoke-direct {p0, p1, v5, v4}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->getItemSizeOrPrefetch(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;IZ)I

    move-result v5

    .line 258
    nop

    .line 261
    .local v5, "itemSize":I
    if-eq v5, v3, :cond_a

    .line 263
    iget v6, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    add-int/2addr v6, v2

    iput v6, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    .line 264
    iget v6, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndExtraSpace:I

    sub-int/2addr v6, v5

    iput v6, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndExtraSpace:I

    .end local v4    # "isUrgent":Z
    .end local v5    # "itemSize":I
    goto :goto_2

    .line 268
    :cond_5
    if-nez v0, :cond_7

    iget-boolean v4, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->shouldRefillWindow:Z

    if-eqz v4, :cond_6

    goto :goto_4

    .line 272
    :cond_6
    iget v4, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartExtraSpace:I

    invoke-static {p7}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-static {v5}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v5

    add-int/2addr v4, v5

    iput v4, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartExtraSpace:I

    goto :goto_5

    .line 269
    :cond_7
    :goto_4
    sub-int v4, p4, p6

    iput v4, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartExtraSpace:I

    .line 270
    iput p2, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    .line 275
    :goto_5
    iget v4, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartExtraSpace:I

    if-lez v4, :cond_a

    iget v4, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    if-lez v4, :cond_a

    .line 279
    iget v4, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    sub-int/2addr v4, v2

    add-int/lit8 v5, p2, -0x1

    if-ne v4, v5, :cond_9

    .line 280
    invoke-static {p7}, Ljava/lang/Math;->abs(F)F

    move-result v4

    int-to-float v5, p6

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_8

    move v4, v2

    goto :goto_6

    :cond_8
    move v4, v1

    goto :goto_6

    .line 282
    :cond_9
    move v4, v1

    .line 279
    :goto_6
    nop

    .line 278
    nop

    .line 286
    .restart local v4    # "isUrgent":Z
    iget v5, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    sub-int/2addr v5, v2

    invoke-direct {p0, p1, v5, v4}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->getItemSizeOrPrefetch(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;IZ)I

    move-result v5

    .line 285
    nop

    .line 287
    .restart local v5    # "itemSize":I
    if-eq v5, v3, :cond_a

    .line 288
    iget v6, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    add-int/2addr v6, v3

    iput v6, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    .line 289
    iget v6, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartExtraSpace:I

    sub-int/2addr v6, v5

    iput v6, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartExtraSpace:I

    .end local v4    # "isUrgent":Z
    .end local v5    # "itemSize":I
    goto :goto_5

    .line 292
    :cond_a
    return-void
.end method

.method private final refillWindow(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;Z)V
    .locals 13
    .param p1, "$this$refillWindow"    # Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    .param p2, "refillForward"    # Z

    .line 186
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getHasVisibleItems()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 187
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getMainAxisViewportSize()I

    move-result v0

    .line 190
    .local v0, "viewport":I
    iget-object v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->cacheWindow:Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;

    .line 471
    .local v1, "$this$refillWindow_u24lambda_u244":Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;
    const/4 v2, 0x0

    .line 190
    .local v2, "$i$a$-with-CacheWindowLogic$refillWindow$prefetchForwardWindow$1":I
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getDensity()Landroidx/compose/ui/unit/Density;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-interface {v1, v3, v0}, Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;->calculateAheadWindow(Landroidx/compose/ui/unit/Density;I)I

    move-result v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 189
    .end local v1    # "$this$refillWindow_u24lambda_u244":Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;
    .end local v2    # "$i$a$-with-CacheWindowLogic$refillWindow$prefetchForwardWindow$1":I
    :goto_0
    move v8, v3

    .line 193
    .local v8, "prefetchForwardWindow":I
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getFirstVisibleLineIndex()I

    move-result v6

    .line 194
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getLastVisibleLineIndex()I

    move-result v7

    .line 197
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getMainAxisExtraSpaceStart()I

    move-result v10

    .line 198
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getMainAxisExtraSpaceEnd()I

    move-result v9

    .line 192
    nop

    .line 193
    nop

    .line 194
    nop

    .line 195
    nop

    .line 198
    nop

    .line 197
    nop

    .line 196
    nop

    .line 199
    nop

    .line 192
    const/4 v11, 0x0

    move-object v4, p0

    move-object v5, p1

    move v12, p2

    .end local p1    # "$this$refillWindow":Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    .end local p2    # "refillForward":Z
    .local v5, "$this$refillWindow":Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    .local v12, "refillForward":Z
    invoke-direct/range {v4 .. v12}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->onPrefetchForward(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;IIIIIFZ)V

    goto :goto_1

    .line 186
    .end local v0    # "viewport":I
    .end local v5    # "$this$refillWindow":Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    .end local v8    # "prefetchForwardWindow":I
    .end local v12    # "refillForward":Z
    .restart local p1    # "$this$refillWindow":Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    .restart local p2    # "refillForward":Z
    :cond_1
    move-object v5, p1

    move v12, p2

    .line 202
    .end local p1    # "$this$refillWindow":Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    .end local p2    # "refillForward":Z
    .restart local v5    # "$this$refillWindow":Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    .restart local v12    # "refillForward":Z
    :goto_1
    return-void
.end method

.method private final removeOutOfBoundsItems(II)V
    .locals 35
    .param p1, "startLine"    # I
    .param p2, "endLine"    # I

    .line 392
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    iget-object v3, v0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->indicesToRemove:Landroidx/collection/MutableIntSet;

    invoke-virtual {v3}, Landroidx/collection/MutableIntSet;->clear()V

    .line 393
    iget-object v3, v0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowHandles:Landroidx/collection/MutableIntObjectMap;

    check-cast v3, Landroidx/collection/IntObjectMap;

    .local v3, "this_$iv":Landroidx/collection/IntObjectMap;
    const/4 v4, 0x0

    .line 520
    .local v4, "$i$f$forEachKey":I
    iget-object v5, v3, Landroidx/collection/IntObjectMap;->keys:[I

    .line 522
    .local v5, "k$iv":[I
    move-object v6, v3

    .local v6, "this_$iv$iv":Landroidx/collection/IntObjectMap;
    const/4 v7, 0x0

    .line 523
    .local v7, "$i$f$forEachIndexed":I
    iget-object v8, v6, Landroidx/collection/IntObjectMap;->metadata:[J

    .line 524
    .local v8, "m$iv$iv":[J
    array-length v9, v8

    add-int/lit8 v9, v9, -0x2

    .line 526
    .local v9, "lastIndex$iv$iv":I
    const/4 v10, 0x0

    .local v10, "i$iv$iv":I
    const-wide v16, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v18, 0x0

    const-wide/16 v19, 0x80

    const/16 v11, 0x8

    if-gt v10, v9, :cond_6

    .line 527
    :goto_0
    aget-wide v21, v8, v10

    .line 528
    .local v21, "slot$iv$iv":J
    move-wide/from16 v23, v21

    .local v23, "$this$maskEmptyOrDeleted$iv$iv$iv":J
    const/16 v25, 0x0

    .line 529
    .local v25, "$i$f$maskEmptyOrDeleted":I
    move-wide/from16 v12, v23

    const/16 v23, 0x7

    const-wide/16 v26, 0xff

    .end local v23    # "$this$maskEmptyOrDeleted$iv$iv$iv":J
    .local v12, "$this$maskEmptyOrDeleted$iv$iv$iv":J
    not-long v14, v12

    shl-long v14, v14, v23

    and-long/2addr v14, v12

    and-long v12, v14, v16

    .line 528
    .end local v12    # "$this$maskEmptyOrDeleted$iv$iv$iv":J
    .end local v25    # "$i$f$maskEmptyOrDeleted":I
    cmp-long v12, v12, v16

    if-eqz v12, :cond_5

    .line 530
    sub-int v12, v10, v9

    not-int v12, v12

    ushr-int/lit8 v12, v12, 0x1f

    rsub-int/lit8 v12, v12, 0x8

    .line 531
    .local v12, "bitCount$iv$iv":I
    const/4 v13, 0x0

    .local v13, "j$iv$iv":I
    :goto_1
    if-ge v13, v12, :cond_4

    .line 532
    and-long v14, v21, v26

    .local v14, "value$iv$iv$iv":J
    const/16 v25, 0x0

    .line 533
    .local v25, "$i$f$isFull":I
    cmp-long v28, v14, v19

    if-gez v28, :cond_0

    const/4 v14, 0x1

    goto :goto_2

    :cond_0
    move/from16 v14, v18

    .line 532
    .end local v14    # "value$iv$iv$iv":J
    .end local v25    # "$i$f$isFull":I
    :goto_2
    if-eqz v14, :cond_3

    .line 534
    shl-int/lit8 v14, v10, 0x3

    add-int/2addr v14, v13

    .line 535
    .local v14, "index$iv$iv":I
    move v15, v14

    .local v15, "index$iv":I
    const/16 v25, 0x0

    .line 522
    .local v25, "$i$a$-forEachIndexed-IntObjectMap$forEachKey$1$iv":I
    move/from16 v28, v11

    aget v11, v5, v15

    .local v11, "it":I
    const/16 v29, 0x0

    .line 393
    .local v29, "$i$a$-forEachKey-CacheWindowLogic$removeOutOfBoundsItems$1":I
    if-gt v1, v11, :cond_1

    if-gt v11, v2, :cond_1

    const/16 v30, 0x1

    goto :goto_3

    :cond_1
    move/from16 v30, v18

    :goto_3
    if-eqz v30, :cond_2

    move-object/from16 v30, v3

    .end local v3    # "this_$iv":Landroidx/collection/IntObjectMap;
    .local v30, "this_$iv":Landroidx/collection/IntObjectMap;
    iget-object v3, v0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->indicesToRemove:Landroidx/collection/MutableIntSet;

    invoke-virtual {v3, v11}, Landroidx/collection/MutableIntSet;->add(I)Z

    goto :goto_4

    .end local v30    # "this_$iv":Landroidx/collection/IntObjectMap;
    .restart local v3    # "this_$iv":Landroidx/collection/IntObjectMap;
    :cond_2
    move-object/from16 v30, v3

    .line 522
    .end local v3    # "this_$iv":Landroidx/collection/IntObjectMap;
    .end local v11    # "it":I
    .end local v29    # "$i$a$-forEachKey-CacheWindowLogic$removeOutOfBoundsItems$1":I
    .restart local v30    # "this_$iv":Landroidx/collection/IntObjectMap;
    :goto_4
    nop

    .line 535
    .end local v15    # "index$iv":I
    .end local v25    # "$i$a$-forEachIndexed-IntObjectMap$forEachKey$1$iv":I
    goto :goto_5

    .line 532
    .end local v14    # "index$iv$iv":I
    .end local v30    # "this_$iv":Landroidx/collection/IntObjectMap;
    .restart local v3    # "this_$iv":Landroidx/collection/IntObjectMap;
    :cond_3
    move-object/from16 v30, v3

    move/from16 v28, v11

    .line 537
    .end local v3    # "this_$iv":Landroidx/collection/IntObjectMap;
    .restart local v30    # "this_$iv":Landroidx/collection/IntObjectMap;
    :goto_5
    shr-long v21, v21, v28

    .line 531
    add-int/lit8 v13, v13, 0x1

    move/from16 v11, v28

    move-object/from16 v3, v30

    goto :goto_1

    .end local v30    # "this_$iv":Landroidx/collection/IntObjectMap;
    .restart local v3    # "this_$iv":Landroidx/collection/IntObjectMap;
    :cond_4
    move-object/from16 v30, v3

    move/from16 v28, v11

    .line 539
    .end local v3    # "this_$iv":Landroidx/collection/IntObjectMap;
    .end local v13    # "j$iv$iv":I
    .restart local v30    # "this_$iv":Landroidx/collection/IntObjectMap;
    move/from16 v3, v28

    if-ne v12, v3, :cond_8

    goto :goto_6

    .line 528
    .end local v12    # "bitCount$iv$iv":I
    .end local v30    # "this_$iv":Landroidx/collection/IntObjectMap;
    .restart local v3    # "this_$iv":Landroidx/collection/IntObjectMap;
    :cond_5
    move-object/from16 v30, v3

    .line 526
    .end local v3    # "this_$iv":Landroidx/collection/IntObjectMap;
    .end local v21    # "slot$iv$iv":J
    .restart local v30    # "this_$iv":Landroidx/collection/IntObjectMap;
    :goto_6
    if-eq v10, v9, :cond_7

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v3, v30

    const/16 v11, 0x8

    goto :goto_0

    .end local v30    # "this_$iv":Landroidx/collection/IntObjectMap;
    .restart local v3    # "this_$iv":Landroidx/collection/IntObjectMap;
    :cond_6
    move-object/from16 v30, v3

    const/16 v23, 0x7

    const-wide/16 v26, 0xff

    .line 542
    .end local v3    # "this_$iv":Landroidx/collection/IntObjectMap;
    .end local v10    # "i$iv$iv":I
    .restart local v30    # "this_$iv":Landroidx/collection/IntObjectMap;
    :cond_7
    nop

    .line 543
    .end local v6    # "this_$iv$iv":Landroidx/collection/IntObjectMap;
    .end local v7    # "$i$f$forEachIndexed":I
    .end local v8    # "m$iv$iv":[J
    .end local v9    # "lastIndex$iv$iv":I
    :cond_8
    nop

    .line 395
    .end local v4    # "$i$f$forEachKey":I
    .end local v5    # "k$iv":[I
    .end local v30    # "this_$iv":Landroidx/collection/IntObjectMap;
    iget-object v3, v0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->windowCache:Landroidx/collection/MutableIntIntMap;

    check-cast v3, Landroidx/collection/IntIntMap;

    .local v3, "this_$iv":Landroidx/collection/IntIntMap;
    const/4 v4, 0x0

    .line 544
    .restart local v4    # "$i$f$forEachKey":I
    iget-object v5, v3, Landroidx/collection/IntIntMap;->keys:[I

    .line 546
    .restart local v5    # "k$iv":[I
    move-object v6, v3

    .local v6, "this_$iv$iv":Landroidx/collection/IntIntMap;
    const/4 v7, 0x0

    .line 547
    .restart local v7    # "$i$f$forEachIndexed":I
    iget-object v8, v6, Landroidx/collection/IntIntMap;->metadata:[J

    .line 548
    .restart local v8    # "m$iv$iv":[J
    array-length v9, v8

    add-int/lit8 v9, v9, -0x2

    .line 550
    .restart local v9    # "lastIndex$iv$iv":I
    const/4 v10, 0x0

    .restart local v10    # "i$iv$iv":I
    if-gt v10, v9, :cond_f

    .line 551
    :goto_7
    aget-wide v11, v8, v10

    .line 552
    .local v11, "slot$iv$iv":J
    move-wide v13, v11

    .local v13, "$this$maskEmptyOrDeleted$iv$iv$iv":J
    const/4 v15, 0x0

    .line 553
    .local v15, "$i$f$maskEmptyOrDeleted":I
    move-object/from16 v21, v3

    move/from16 v22, v4

    .end local v3    # "this_$iv":Landroidx/collection/IntIntMap;
    .end local v4    # "$i$f$forEachKey":I
    .local v21, "this_$iv":Landroidx/collection/IntIntMap;
    .local v22, "$i$f$forEachKey":I
    not-long v3, v13

    shl-long v3, v3, v23

    and-long/2addr v3, v13

    and-long v3, v3, v16

    .line 552
    .end local v13    # "$this$maskEmptyOrDeleted$iv$iv$iv":J
    .end local v15    # "$i$f$maskEmptyOrDeleted":I
    cmp-long v3, v3, v16

    if-eqz v3, :cond_e

    .line 554
    sub-int v3, v10, v9

    not-int v3, v3

    ushr-int/lit8 v3, v3, 0x1f

    const/16 v28, 0x8

    rsub-int/lit8 v3, v3, 0x8

    .line 555
    .local v3, "bitCount$iv$iv":I
    const/4 v4, 0x0

    .local v4, "j$iv$iv":I
    :goto_8
    if-ge v4, v3, :cond_d

    .line 556
    and-long v13, v11, v26

    .local v13, "value$iv$iv$iv":J
    const/4 v15, 0x0

    .line 557
    .local v15, "$i$f$isFull":I
    cmp-long v25, v13, v19

    if-gez v25, :cond_9

    const/4 v13, 0x1

    goto :goto_9

    :cond_9
    move/from16 v13, v18

    .line 556
    .end local v13    # "value$iv$iv$iv":J
    .end local v15    # "$i$f$isFull":I
    :goto_9
    if-eqz v13, :cond_c

    .line 558
    shl-int/lit8 v13, v10, 0x3

    add-int/2addr v13, v4

    .line 559
    .local v13, "index$iv$iv":I
    move v14, v13

    .local v14, "index$iv":I
    const/4 v15, 0x0

    .line 546
    .local v15, "$i$a$-forEachIndexed-IntIntMap$forEachKey$1$iv":I
    move/from16 v25, v4

    .end local v4    # "j$iv$iv":I
    .local v25, "j$iv$iv":I
    aget v4, v5, v14

    .local v4, "it":I
    const/16 v29, 0x0

    .line 395
    .local v29, "$i$a$-forEachKey-CacheWindowLogic$removeOutOfBoundsItems$2":I
    if-gt v1, v4, :cond_a

    if-gt v4, v2, :cond_a

    const/16 v30, 0x1

    goto :goto_a

    :cond_a
    move/from16 v30, v18

    :goto_a
    if-eqz v30, :cond_b

    iget-object v1, v0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->indicesToRemove:Landroidx/collection/MutableIntSet;

    invoke-virtual {v1, v4}, Landroidx/collection/MutableIntSet;->add(I)Z

    .line 546
    .end local v4    # "it":I
    .end local v29    # "$i$a$-forEachKey-CacheWindowLogic$removeOutOfBoundsItems$2":I
    :cond_b
    nop

    .line 559
    .end local v14    # "index$iv":I
    .end local v15    # "$i$a$-forEachIndexed-IntIntMap$forEachKey$1$iv":I
    goto :goto_b

    .line 556
    .end local v13    # "index$iv$iv":I
    .end local v25    # "j$iv$iv":I
    .local v4, "j$iv$iv":I
    :cond_c
    move/from16 v25, v4

    .line 561
    .end local v4    # "j$iv$iv":I
    .restart local v25    # "j$iv$iv":I
    :goto_b
    const/16 v1, 0x8

    shr-long/2addr v11, v1

    .line 555
    add-int/lit8 v4, v25, 0x1

    move/from16 v1, p1

    .end local v25    # "j$iv$iv":I
    .restart local v4    # "j$iv$iv":I
    goto :goto_8

    :cond_d
    move/from16 v25, v4

    const/16 v1, 0x8

    .line 563
    .end local v4    # "j$iv$iv":I
    if-ne v3, v1, :cond_11

    .line 550
    .end local v3    # "bitCount$iv$iv":I
    .end local v11    # "slot$iv$iv":J
    :cond_e
    if-eq v10, v9, :cond_10

    add-int/lit8 v10, v10, 0x1

    move/from16 v1, p1

    move-object/from16 v3, v21

    move/from16 v4, v22

    goto :goto_7

    .end local v21    # "this_$iv":Landroidx/collection/IntIntMap;
    .end local v22    # "$i$f$forEachKey":I
    .local v3, "this_$iv":Landroidx/collection/IntIntMap;
    .local v4, "$i$f$forEachKey":I
    :cond_f
    move-object/from16 v21, v3

    move/from16 v22, v4

    .line 566
    .end local v3    # "this_$iv":Landroidx/collection/IntIntMap;
    .end local v4    # "$i$f$forEachKey":I
    .end local v10    # "i$iv$iv":I
    .restart local v21    # "this_$iv":Landroidx/collection/IntIntMap;
    .restart local v22    # "$i$f$forEachKey":I
    :cond_10
    nop

    .line 567
    .end local v6    # "this_$iv$iv":Landroidx/collection/IntIntMap;
    .end local v7    # "$i$f$forEachIndexed":I
    .end local v8    # "m$iv$iv":[J
    .end local v9    # "lastIndex$iv$iv":I
    :cond_11
    nop

    .line 397
    .end local v5    # "k$iv":[I
    .end local v21    # "this_$iv":Landroidx/collection/IntIntMap;
    .end local v22    # "$i$f$forEachKey":I
    iget-object v1, v0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->indicesToRemove:Landroidx/collection/MutableIntSet;

    check-cast v1, Landroidx/collection/IntSet;

    .local v1, "this_$iv":Landroidx/collection/IntSet;
    const/4 v3, 0x0

    .line 568
    .local v3, "$i$f$forEach":I
    nop

    .line 569
    iget-object v4, v1, Landroidx/collection/IntSet;->elements:[I

    .line 571
    .local v4, "k$iv":[I
    move-object v5, v1

    .local v5, "this_$iv$iv":Landroidx/collection/IntSet;
    const/4 v6, 0x0

    .line 572
    .local v6, "$i$f$forEachIndex":I
    nop

    .line 573
    iget-object v7, v5, Landroidx/collection/IntSet;->metadata:[J

    .line 574
    .local v7, "m$iv$iv":[J
    array-length v8, v7

    add-int/lit8 v8, v8, -0x2

    .line 576
    .local v8, "lastIndex$iv$iv":I
    const/4 v9, 0x0

    .local v9, "i$iv$iv":I
    if-gt v9, v8, :cond_18

    .line 577
    :goto_c
    aget-wide v10, v7, v9

    .line 578
    .local v10, "slot$iv$iv":J
    move-wide v12, v10

    .local v12, "$this$maskEmptyOrDeleted$iv$iv$iv":J
    const/4 v14, 0x0

    .line 579
    .local v14, "$i$f$maskEmptyOrDeleted":I
    move-object v15, v1

    .end local v1    # "this_$iv":Landroidx/collection/IntSet;
    .local v15, "this_$iv":Landroidx/collection/IntSet;
    not-long v1, v12

    shl-long v1, v1, v23

    and-long/2addr v1, v12

    and-long v1, v1, v16

    .line 578
    .end local v12    # "$this$maskEmptyOrDeleted$iv$iv$iv":J
    .end local v14    # "$i$f$maskEmptyOrDeleted":I
    cmp-long v1, v1, v16

    if-eqz v1, :cond_17

    .line 580
    sub-int v1, v9, v8

    not-int v1, v1

    ushr-int/lit8 v1, v1, 0x1f

    const/16 v28, 0x8

    rsub-int/lit8 v1, v1, 0x8

    .line 581
    .local v1, "bitCount$iv$iv":I
    const/4 v2, 0x0

    .local v2, "j$iv$iv":I
    :goto_d
    if-ge v2, v1, :cond_16

    .line 582
    and-long v12, v10, v26

    .local v12, "value$iv$iv$iv":J
    const/4 v14, 0x0

    .line 583
    .local v14, "$i$f$isFull":I
    cmp-long v21, v12, v19

    if-gez v21, :cond_12

    const/4 v12, 0x1

    goto :goto_e

    :cond_12
    move/from16 v12, v18

    .line 582
    .end local v12    # "value$iv$iv$iv":J
    .end local v14    # "$i$f$isFull":I
    :goto_e
    if-eqz v12, :cond_15

    .line 584
    shl-int/lit8 v12, v9, 0x3

    add-int/2addr v12, v2

    .line 585
    .local v12, "index$iv$iv":I
    move v13, v12

    .local v13, "index$iv":I
    const/4 v14, 0x0

    .line 571
    .local v14, "$i$a$-forEachIndex-IntSet$forEach$2$iv":I
    move/from16 v21, v2

    .end local v2    # "j$iv$iv":I
    .local v21, "j$iv$iv":I
    aget v2, v4, v13

    .local v2, "it":I
    const/16 v22, 0x0

    .line 398
    .local v22, "$i$a$-forEach-CacheWindowLogic$removeOutOfBoundsItems$3":I
    move/from16 v25, v3

    .end local v3    # "$i$f$forEach":I
    .local v25, "$i$f$forEach":I
    iget-object v3, v0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowHandles:Landroidx/collection/MutableIntObjectMap;

    invoke-virtual {v3, v2}, Landroidx/collection/MutableIntObjectMap;->remove(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_14

    .local v3, "$this$fastForEach$iv":Ljava/util/List;
    const/16 v29, 0x0

    .line 586
    .local v29, "$i$f$fastForEach":I
    const/16 v30, 0x0

    .local v30, "index$iv":I
    move-object/from16 v31, v3

    check-cast v31, Ljava/util/Collection;

    move-object/from16 v32, v4

    .end local v4    # "k$iv":[I
    .local v32, "k$iv":[I
    invoke-interface/range {v31 .. v31}, Ljava/util/Collection;->size()I

    move-result v4

    move-object/from16 v31, v5

    move/from16 v5, v30

    .end local v30    # "index$iv":I
    .local v5, "index$iv":I
    .local v31, "this_$iv$iv":Landroidx/collection/IntSet;
    :goto_f
    if-ge v5, v4, :cond_13

    .line 587
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v30

    .line 588
    .local v30, "item$iv":Ljava/lang/Object;
    move-object/from16 v33, v30

    check-cast v33, Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;

    .local v33, "it":Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;
    const/16 v34, 0x0

    .line 398
    .local v34, "$i$a$-fastForEach-CacheWindowLogic$removeOutOfBoundsItems$3$1":I
    invoke-interface/range {v33 .. v33}, Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;->cancel()V

    .line 588
    .end local v33    # "it":Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;
    .end local v34    # "$i$a$-fastForEach-CacheWindowLogic$removeOutOfBoundsItems$3$1":I
    nop

    .line 586
    .end local v30    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v5, v5, 0x1

    goto :goto_f

    .line 590
    .end local v5    # "index$iv":I
    :cond_13
    nop

    .end local v3    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v29    # "$i$f$fastForEach":I
    goto :goto_10

    .line 398
    .end local v31    # "this_$iv$iv":Landroidx/collection/IntSet;
    .end local v32    # "k$iv":[I
    .restart local v4    # "k$iv":[I
    .local v5, "this_$iv$iv":Landroidx/collection/IntSet;
    :cond_14
    move-object/from16 v32, v4

    move-object/from16 v31, v5

    .line 399
    .end local v4    # "k$iv":[I
    .end local v5    # "this_$iv$iv":Landroidx/collection/IntSet;
    .restart local v31    # "this_$iv$iv":Landroidx/collection/IntSet;
    .restart local v32    # "k$iv":[I
    :goto_10
    iget-object v3, v0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->windowCache:Landroidx/collection/MutableIntIntMap;

    invoke-virtual {v3, v2}, Landroidx/collection/MutableIntIntMap;->remove(I)V

    .line 400
    nop

    .line 571
    .end local v2    # "it":I
    .end local v22    # "$i$a$-forEach-CacheWindowLogic$removeOutOfBoundsItems$3":I
    nop

    .line 585
    .end local v13    # "index$iv":I
    .end local v14    # "$i$a$-forEachIndex-IntSet$forEach$2$iv":I
    goto :goto_11

    .line 582
    .end local v12    # "index$iv$iv":I
    .end local v21    # "j$iv$iv":I
    .end local v25    # "$i$f$forEach":I
    .end local v31    # "this_$iv$iv":Landroidx/collection/IntSet;
    .end local v32    # "k$iv":[I
    .local v2, "j$iv$iv":I
    .local v3, "$i$f$forEach":I
    .restart local v4    # "k$iv":[I
    .restart local v5    # "this_$iv$iv":Landroidx/collection/IntSet;
    :cond_15
    move/from16 v21, v2

    move/from16 v25, v3

    move-object/from16 v32, v4

    move-object/from16 v31, v5

    .line 591
    .end local v2    # "j$iv$iv":I
    .end local v3    # "$i$f$forEach":I
    .end local v4    # "k$iv":[I
    .end local v5    # "this_$iv$iv":Landroidx/collection/IntSet;
    .restart local v21    # "j$iv$iv":I
    .restart local v25    # "$i$f$forEach":I
    .restart local v31    # "this_$iv$iv":Landroidx/collection/IntSet;
    .restart local v32    # "k$iv":[I
    :goto_11
    const/16 v3, 0x8

    shr-long/2addr v10, v3

    .line 581
    add-int/lit8 v2, v21, 0x1

    move/from16 v3, v25

    move-object/from16 v5, v31

    move-object/from16 v4, v32

    .end local v21    # "j$iv$iv":I
    .restart local v2    # "j$iv$iv":I
    goto :goto_d

    .end local v25    # "$i$f$forEach":I
    .end local v31    # "this_$iv$iv":Landroidx/collection/IntSet;
    .end local v32    # "k$iv":[I
    .restart local v3    # "$i$f$forEach":I
    .restart local v4    # "k$iv":[I
    .restart local v5    # "this_$iv$iv":Landroidx/collection/IntSet;
    :cond_16
    move/from16 v21, v2

    move/from16 v25, v3

    move-object/from16 v32, v4

    move-object/from16 v31, v5

    const/16 v3, 0x8

    .line 593
    .end local v2    # "j$iv$iv":I
    .end local v3    # "$i$f$forEach":I
    .end local v4    # "k$iv":[I
    .end local v5    # "this_$iv$iv":Landroidx/collection/IntSet;
    .restart local v25    # "$i$f$forEach":I
    .restart local v31    # "this_$iv$iv":Landroidx/collection/IntSet;
    .restart local v32    # "k$iv":[I
    if-ne v1, v3, :cond_1a

    goto :goto_12

    .line 578
    .end local v1    # "bitCount$iv$iv":I
    .end local v25    # "$i$f$forEach":I
    .end local v31    # "this_$iv$iv":Landroidx/collection/IntSet;
    .end local v32    # "k$iv":[I
    .restart local v3    # "$i$f$forEach":I
    .restart local v4    # "k$iv":[I
    .restart local v5    # "this_$iv$iv":Landroidx/collection/IntSet;
    :cond_17
    move/from16 v25, v3

    move-object/from16 v32, v4

    move-object/from16 v31, v5

    const/16 v3, 0x8

    .line 576
    .end local v3    # "$i$f$forEach":I
    .end local v4    # "k$iv":[I
    .end local v5    # "this_$iv$iv":Landroidx/collection/IntSet;
    .end local v10    # "slot$iv$iv":J
    .restart local v25    # "$i$f$forEach":I
    .restart local v31    # "this_$iv$iv":Landroidx/collection/IntSet;
    .restart local v32    # "k$iv":[I
    :goto_12
    if-eq v9, v8, :cond_19

    add-int/lit8 v9, v9, 0x1

    move/from16 v2, p2

    move-object v1, v15

    move/from16 v3, v25

    move-object/from16 v5, v31

    move-object/from16 v4, v32

    goto/16 :goto_c

    .end local v15    # "this_$iv":Landroidx/collection/IntSet;
    .end local v25    # "$i$f$forEach":I
    .end local v31    # "this_$iv$iv":Landroidx/collection/IntSet;
    .end local v32    # "k$iv":[I
    .local v1, "this_$iv":Landroidx/collection/IntSet;
    .restart local v3    # "$i$f$forEach":I
    .restart local v4    # "k$iv":[I
    .restart local v5    # "this_$iv$iv":Landroidx/collection/IntSet;
    :cond_18
    move-object v15, v1

    move/from16 v25, v3

    move-object/from16 v32, v4

    move-object/from16 v31, v5

    .line 596
    .end local v1    # "this_$iv":Landroidx/collection/IntSet;
    .end local v3    # "$i$f$forEach":I
    .end local v4    # "k$iv":[I
    .end local v5    # "this_$iv$iv":Landroidx/collection/IntSet;
    .end local v9    # "i$iv$iv":I
    .restart local v15    # "this_$iv":Landroidx/collection/IntSet;
    .restart local v25    # "$i$f$forEach":I
    .restart local v31    # "this_$iv$iv":Landroidx/collection/IntSet;
    .restart local v32    # "k$iv":[I
    :cond_19
    nop

    .line 597
    .end local v6    # "$i$f$forEachIndex":I
    .end local v7    # "m$iv$iv":[J
    .end local v8    # "lastIndex$iv$iv":I
    .end local v31    # "this_$iv$iv":Landroidx/collection/IntSet;
    :cond_1a
    nop

    .line 401
    .end local v15    # "this_$iv":Landroidx/collection/IntSet;
    .end local v25    # "$i$f$forEach":I
    .end local v32    # "k$iv":[I
    return-void
.end method

.method private final scheduleNextItemIfNeeded(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;)V
    .locals 3
    .param p1, "$this$scheduleNextItemIfNeeded"    # Landroidx/compose/foundation/lazy/layout/CacheWindowScope;

    .line 414
    const/4 v0, -0x1

    .line 416
    .local v0, "nextPrefetchableLineIndex":I
    iget v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->previousPassDelta:F

    invoke-static {v1}, Ljava/lang/Math;->signum(F)F

    move-result v1

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_0

    .line 417
    iget v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndExtraSpace:I

    if-lez v1, :cond_1

    .line 418
    iget v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    add-int/lit8 v0, v1, 0x1

    goto :goto_0

    .line 419
    :cond_0
    iget v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->previousPassDelta:F

    invoke-static {v1}, Ljava/lang/Math;->signum(F)F

    move-result v1

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1

    .line 420
    iget v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartExtraSpace:I

    if-lez v1, :cond_1

    .line 421
    iget v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    add-int/lit8 v0, v1, -0x1

    .line 424
    :cond_1
    :goto_0
    nop

    .line 425
    if-lez v0, :cond_2

    .line 426
    invoke-interface {p1, v0}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getLastIndexInLine(I)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    .line 427
    invoke-interface {p1, v0}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getLastIndexInLine(I)I

    move-result v1

    iget v2, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->itemsCount:I

    if-ge v1, v2, :cond_2

    .line 429
    iget-object v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowHandles:Landroidx/collection/MutableIntObjectMap;

    .line 430
    new-instance v2, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic$$ExternalSyntheticLambda1;-><init>(Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;Landroidx/compose/foundation/lazy/layout/CacheWindowScope;)V

    invoke-interface {p1, v0, v2}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->schedulePrefetch(ILkotlin/jvm/functions/Function2;)Ljava/util/List;

    move-result-object v2

    .line 429
    invoke-virtual {v1, v0, v2}, Landroidx/collection/MutableIntObjectMap;->set(ILjava/lang/Object;)V

    .line 434
    :cond_2
    return-void
.end method

.method static final scheduleNextItemIfNeeded$lambda$15(Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;Landroidx/compose/foundation/lazy/layout/CacheWindowScope;II)Lkotlin/Unit;
    .locals 1
    .param p0, "this$0"    # Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;
    .param p1, "$this_scheduleNextItemIfNeeded"    # Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    .param p2, "index"    # I
    .param p3, "mainAxisSize"    # I

    .line 431
    invoke-direct {p0, p1, p2, p3}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->onItemPrefetched(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;II)V

    .line 432
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private final traceWindowInfo()V
    .locals 3

    .line 92
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartExtraSpace:I

    int-to-long v0, v0

    const-string/jumbo v2, "prefetchWindowStartExtraSpace"

    invoke-static {v2, v0, v1}, Landroidx/compose/ui/util/AndroidTrace_androidKt;->traceValue(Ljava/lang/String;J)V

    .line 93
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndExtraSpace:I

    int-to-long v0, v0

    const-string/jumbo v2, "prefetchWindowEndExtraSpace"

    invoke-static {v2, v0, v1}, Landroidx/compose/ui/util/AndroidTrace_androidKt;->traceValue(Ljava/lang/String;J)V

    .line 94
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    int-to-long v0, v0

    const-string/jumbo v2, "prefetchWindowStartIndex"

    invoke-static {v2, v0, v1}, Landroidx/compose/ui/util/AndroidTrace_androidKt;->traceValue(Ljava/lang/String;J)V

    .line 95
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    int-to-long v0, v0

    const-string/jumbo v2, "prefetchWindowEndIndex"

    invoke-static {v2, v0, v1}, Landroidx/compose/ui/util/AndroidTrace_androidKt;->traceValue(Ljava/lang/String;J)V

    .line 96
    return-void
.end method


# virtual methods
.method public final getPrefetchWindowEndLine$foundation_release()I
    .locals 1

    .line 59
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    return v0
.end method

.method public final getPrefetchWindowStartLine$foundation_release()I
    .locals 1

    .line 56
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    return v0
.end method

.method public final hasValidBounds()Z
    .locals 2

    .line 142
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    const v1, 0x7fffffff

    if-eq v0, v1, :cond_0

    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final onScroll(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;F)V
    .locals 0
    .param p1, "$this$onScroll"    # Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    .param p2, "delta"    # F

    .line 84
    invoke-direct {p0}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->traceWindowInfo()V

    .line 85
    invoke-direct {p0, p1, p2}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->fillCacheWindowBackward(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;F)V

    .line 86
    invoke-direct {p0, p1, p2}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->fillCacheWindowForward(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;F)V

    .line 87
    iput p2, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->previousPassDelta:F

    .line 88
    invoke-direct {p0}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->traceWindowInfo()V

    .line 89
    return-void
.end method

.method public final onVisibleItemsUpdated(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;)V
    .locals 11
    .param p1, "$this$onVisibleItemsUpdated"    # Landroidx/compose/foundation/lazy/layout/CacheWindowScope;

    .line 99
    iget-boolean v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->hasUpdatedVisibleItemsOnce:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_2

    .line 101
    iget-object v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->cacheWindow:Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;

    .line 471
    .local v0, "$this$onVisibleItemsUpdated_u24lambda_u240":Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;
    const/4 v3, 0x0

    .line 101
    .local v3, "$i$a$-with-CacheWindowLogic$onVisibleItemsUpdated$prefetchForwardWindow$1":I
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getDensity()Landroidx/compose/ui/unit/Density;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getMainAxisViewportSize()I

    move-result v5

    invoke-interface {v0, v4, v5}, Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;->calculateAheadWindow(Landroidx/compose/ui/unit/Density;I)I

    move-result v4

    goto :goto_0

    :cond_0
    move v4, v2

    .line 100
    .end local v0    # "$this$onVisibleItemsUpdated_u24lambda_u240":Landroidx/compose/foundation/lazy/layout/LazyLayoutCacheWindow;
    .end local v3    # "$i$a$-with-CacheWindowLogic$onVisibleItemsUpdated$prefetchForwardWindow$1":I
    :goto_0
    nop

    .line 103
    .local v4, "prefetchForwardWindow":I
    if-eqz v4, :cond_1

    iput-boolean v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->shouldRefillWindow:Z

    .line 104
    :cond_1
    iput-boolean v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->hasUpdatedVisibleItemsOnce:Z

    .line 111
    .end local v4    # "prefetchForwardWindow":I
    :cond_2
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->previousPassItemCount:I

    const/4 v3, -0x1

    if-eq v0, v3, :cond_3

    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->previousPassItemCount:I

    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getTotalItemsCount()I

    move-result v4

    if-eq v0, v4, :cond_3

    .line 112
    iput-boolean v1, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->shouldRefillWindow:Z

    .line 113
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    invoke-static {v0, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    iput v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    .line 114
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getLastLineIndex()I

    move-result v0

    .line 115
    .local v0, "lastLineIndex":I
    if-eq v0, v3, :cond_3

    .line 116
    iget v3, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    invoke-static {v3, v0}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v3

    iput v3, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    .line 120
    .end local v0    # "lastLineIndex":I
    :cond_3
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getTotalItemsCount()I

    move-result v0

    iput v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->itemsCount:I

    .line 125
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getHasVisibleItems()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 126
    move-object v0, p1

    .local v0, "$this$forEachVisibleItem$iv":Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    const/4 v3, 0x0

    .line 472
    .local v3, "$i$f$forEachVisibleItem":I
    invoke-interface {v0}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getVisibleLineCount()I

    move-result v4

    move v5, v2

    :goto_1
    if-ge v5, v4, :cond_4

    move v6, v5

    .line 473
    .local v6, "it$iv":I
    const/4 v7, 0x0

    .line 472
    .local v7, "$i$a$-repeat-CacheWindowLogicKt$forEachVisibleItem$1$iv":I
    invoke-interface {v0, v6}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getVisibleItemLine(I)I

    move-result v8

    .local v8, "index":I
    invoke-interface {v0, v6}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getVisibleItemSize(I)I

    move-result v9

    .local v9, "mainAxisSize":I
    const/4 v10, 0x0

    .line 126
    .local v10, "$i$a$-forEachVisibleItem-CacheWindowLogic$onVisibleItemsUpdated$1":I
    invoke-direct {p0, v8, v9}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->cacheVisibleItemsInfo(II)V

    .line 472
    .end local v8    # "index":I
    .end local v9    # "mainAxisSize":I
    .end local v10    # "$i$a$-forEachVisibleItem-CacheWindowLogic$onVisibleItemsUpdated$1":I
    nop

    .end local v6    # "it$iv":I
    .end local v7    # "$i$a$-repeat-CacheWindowLogicKt$forEachVisibleItem$1$iv":I
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 474
    :cond_4
    nop

    .line 127
    .end local v0    # "$this$forEachVisibleItem$iv":Landroidx/compose/foundation/lazy/layout/CacheWindowScope;
    .end local v3    # "$i$f$forEachVisibleItem":I
    iget-boolean v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->shouldRefillWindow:Z

    if-eqz v0, :cond_7

    .line 129
    iget v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->previousPassDelta:F

    const/4 v3, 0x0

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_5

    goto :goto_2

    :cond_5
    move v1, v2

    :goto_2
    invoke-direct {p0, p1, v1}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->refillWindow(Landroidx/compose/foundation/lazy/layout/CacheWindowScope;Z)V

    .line 130
    iput-boolean v2, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->shouldRefillWindow:Z

    goto :goto_3

    .line 135
    :cond_6
    invoke-virtual {p0}, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->resetStrategy()V

    .line 138
    :cond_7
    :goto_3
    invoke-interface {p1}, Landroidx/compose/foundation/lazy/layout/CacheWindowScope;->getTotalItemsCount()I

    move-result v0

    iput v0, p0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->previousPassItemCount:I

    .line 139
    return-void
.end method

.method public final resetStrategy()V
    .locals 25

    .line 205
    move-object/from16 v0, p0

    const v1, 0x7fffffff

    iput v1, v0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartLine:I

    .line 206
    const/high16 v1, -0x80000000

    iput v1, v0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndLine:I

    .line 207
    const/4 v1, 0x0

    iput v1, v0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowStartExtraSpace:I

    .line 208
    iput v1, v0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowEndExtraSpace:I

    .line 209
    iput-boolean v1, v0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->shouldRefillWindow:Z

    .line 211
    iget-object v2, v0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->windowCache:Landroidx/collection/MutableIntIntMap;

    invoke-virtual {v2}, Landroidx/collection/MutableIntIntMap;->clear()V

    .line 212
    iget-object v2, v0, Landroidx/compose/foundation/lazy/layout/CacheWindowLogic;->prefetchWindowHandles:Landroidx/collection/MutableIntObjectMap;

    .local v2, "this_$iv":Landroidx/collection/MutableIntObjectMap;
    const/4 v3, 0x0

    .line 475
    .local v3, "$i$f$removeIf":I
    move-object v4, v2

    check-cast v4, Landroidx/collection/IntObjectMap;

    .local v4, "this_$iv$iv":Landroidx/collection/IntObjectMap;
    const/4 v5, 0x0

    .line 476
    .local v5, "$i$f$forEachIndexed":I
    iget-object v6, v4, Landroidx/collection/IntObjectMap;->metadata:[J

    .line 477
    .local v6, "m$iv$iv":[J
    array-length v7, v6

    add-int/lit8 v7, v7, -0x2

    .line 479
    .local v7, "lastIndex$iv$iv":I
    const/4 v8, 0x0

    .local v8, "i$iv$iv":I
    if-gt v8, v7, :cond_5

    .line 480
    :goto_0
    aget-wide v9, v6, v8

    .line 481
    .local v9, "slot$iv$iv":J
    move-wide v11, v9

    .local v11, "$this$maskEmptyOrDeleted$iv$iv$iv":J
    const/4 v13, 0x0

    .line 482
    .local v13, "$i$f$maskEmptyOrDeleted":I
    not-long v14, v11

    const/16 v16, 0x7

    shl-long v14, v14, v16

    and-long/2addr v14, v11

    const-wide v16, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v11, v14, v16

    .line 481
    .end local v11    # "$this$maskEmptyOrDeleted$iv$iv$iv":J
    .end local v13    # "$i$f$maskEmptyOrDeleted":I
    cmp-long v11, v11, v16

    if-eqz v11, :cond_4

    .line 483
    sub-int v11, v8, v7

    not-int v11, v11

    ushr-int/lit8 v11, v11, 0x1f

    const/16 v12, 0x8

    rsub-int/lit8 v11, v11, 0x8

    .line 484
    .local v11, "bitCount$iv$iv":I
    const/4 v13, 0x0

    .local v13, "j$iv$iv":I
    :goto_1
    if-ge v13, v11, :cond_3

    .line 485
    const-wide/16 v14, 0xff

    and-long/2addr v14, v9

    .local v14, "value$iv$iv$iv":J
    const/16 v16, 0x0

    .line 486
    .local v16, "$i$f$isFull":I
    const-wide/16 v17, 0x80

    cmp-long v17, v14, v17

    if-gez v17, :cond_0

    const/16 v17, 0x1

    goto :goto_2

    :cond_0
    move/from16 v17, v1

    .line 485
    .end local v14    # "value$iv$iv$iv":J
    .end local v16    # "$i$f$isFull":I
    :goto_2
    if-eqz v17, :cond_2

    .line 487
    shl-int/lit8 v14, v8, 0x3

    add-int/2addr v14, v13

    .line 488
    .local v14, "index$iv$iv":I
    move v15, v14

    .local v15, "index$iv":I
    const/16 v16, 0x0

    .line 489
    .local v16, "$i$a$-forEachIndexed-MutableIntObjectMap$removeIf$1$iv":I
    iget-object v1, v2, Landroidx/collection/MutableIntObjectMap;->keys:[I

    aget v1, v1, v15

    iget-object v1, v2, Landroidx/collection/MutableIntObjectMap;->values:[Ljava/lang/Object;

    aget-object v1, v1, v15

    check-cast v1, Ljava/util/List;

    .local v1, "value":Ljava/util/List;
    const/16 v18, 0x0

    .line 213
    .local v18, "$i$a$-removeIf-CacheWindowLogic$resetStrategy$1":I
    move-object/from16 v19, v1

    .local v19, "$this$fastForEach$iv":Ljava/util/List;
    const/16 v20, 0x0

    .line 490
    .local v20, "$i$f$fastForEach":I
    const/16 v21, 0x0

    .local v21, "index$iv":I
    move-object/from16 v22, v19

    check-cast v22, Ljava/util/Collection;

    move/from16 v23, v12

    invoke-interface/range {v22 .. v22}, Ljava/util/Collection;->size()I

    move-result v12

    move/from16 v0, v21

    .end local v21    # "index$iv":I
    .local v0, "index$iv":I
    :goto_3
    if-ge v0, v12, :cond_1

    .line 491
    move-object/from16 v21, v1

    move-object/from16 v1, v19

    .end local v19    # "$this$fastForEach$iv":Ljava/util/List;
    .local v1, "$this$fastForEach$iv":Ljava/util/List;
    .local v21, "value":Ljava/util/List;
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    .line 492
    .local v19, "item$iv":Ljava/lang/Object;
    move-object/from16 v22, v19

    check-cast v22, Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;

    .local v22, "it":Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;
    const/16 v24, 0x0

    .line 213
    .local v24, "$i$a$-fastForEach-CacheWindowLogic$resetStrategy$1$1":I
    invoke-interface/range {v22 .. v22}, Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;->cancel()V

    .line 492
    .end local v22    # "it":Landroidx/compose/foundation/lazy/layout/LazyLayoutPrefetchState$PrefetchHandle;
    .end local v24    # "$i$a$-fastForEach-CacheWindowLogic$resetStrategy$1$1":I
    nop

    .line 490
    .end local v19    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v19, v1

    move-object/from16 v1, v21

    goto :goto_3

    .end local v21    # "value":Ljava/util/List;
    .local v1, "value":Ljava/util/List;
    .local v19, "$this$fastForEach$iv":Ljava/util/List;
    :cond_1
    move-object/from16 v21, v1

    move-object/from16 v1, v19

    .line 494
    .end local v0    # "index$iv":I
    .end local v19    # "$this$fastForEach$iv":Ljava/util/List;
    .local v1, "$this$fastForEach$iv":Ljava/util/List;
    .restart local v21    # "value":Ljava/util/List;
    nop

    .line 214
    .end local v1    # "$this$fastForEach$iv":Ljava/util/List;
    .end local v20    # "$i$f$fastForEach":I
    nop

    .line 489
    .end local v18    # "$i$a$-removeIf-CacheWindowLogic$resetStrategy$1":I
    .end local v21    # "value":Ljava/util/List;
    nop

    .line 495
    invoke-virtual {v2, v15}, Landroidx/collection/MutableIntObjectMap;->removeValueAt(I)Ljava/lang/Object;

    .line 497
    nop

    .line 488
    .end local v15    # "index$iv":I
    .end local v16    # "$i$a$-forEachIndexed-MutableIntObjectMap$removeIf$1$iv":I
    goto :goto_4

    .line 485
    .end local v14    # "index$iv$iv":I
    :cond_2
    move/from16 v23, v12

    .line 498
    :goto_4
    shr-long v9, v9, v23

    .line 484
    add-int/lit8 v13, v13, 0x1

    const/4 v1, 0x0

    move-object/from16 v0, p0

    move/from16 v12, v23

    goto :goto_1

    :cond_3
    move/from16 v23, v12

    .line 500
    .end local v13    # "j$iv$iv":I
    move/from16 v0, v23

    if-ne v11, v0, :cond_6

    .line 479
    .end local v9    # "slot$iv$iv":J
    .end local v11    # "bitCount$iv$iv":I
    :cond_4
    if-eq v8, v7, :cond_5

    add-int/lit8 v8, v8, 0x1

    const/4 v1, 0x0

    move-object/from16 v0, p0

    goto/16 :goto_0

    .line 503
    .end local v8    # "i$iv$iv":I
    :cond_5
    nop

    .line 504
    .end local v4    # "this_$iv$iv":Landroidx/collection/IntObjectMap;
    .end local v5    # "$i$f$forEachIndexed":I
    .end local v6    # "m$iv$iv":[J
    .end local v7    # "lastIndex$iv$iv":I
    :cond_6
    nop

    .line 216
    .end local v2    # "this_$iv":Landroidx/collection/MutableIntObjectMap;
    .end local v3    # "$i$f$removeIf":I
    return-void
.end method

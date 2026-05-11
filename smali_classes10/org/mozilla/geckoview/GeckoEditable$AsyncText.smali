.class final Lorg/mozilla/geckoview/GeckoEditable$AsyncText;
.super Ljava/lang/Object;
.source "GeckoEditable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoEditable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "AsyncText"
.end annotation


# instance fields
.field private mCurrentNewEnd:I

.field private mCurrentOldEnd:I

.field private mCurrentSelectionChanged:Z

.field private mCurrentStart:I

.field private final mCurrentText:Landroid/text/SpannableStringBuilder;

.field private mShadowNewEnd:I

.field private mShadowOldEnd:I

.field private mShadowStart:I

.field private final mShadowText:Landroid/text/SpannableStringBuilder;

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoEditable;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;)V
    .locals 1

    .line 240
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->this$0:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 243
    new-instance p1, Landroid/text/SpannableStringBuilder;

    invoke-direct {p1}, Landroid/text/SpannableStringBuilder;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 246
    const p1, 0x7fffffff

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentStart:I

    .line 256
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 259
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowStart:I

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/geckoview/GeckoEditable-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;-><init>(Lorg/mozilla/geckoview/GeckoEditable;)V

    return-void
.end method

.method private addCurrentChangeLocked(III)V
    .locals 2

    .line 267
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentStart:I

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentStart:I

    .line 268
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentOldEnd:I

    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentNewEnd:I

    sub-int v0, p2, v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/2addr p1, v0

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentOldEnd:I

    .line 269
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentNewEnd:I

    sub-int/2addr p1, p2

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int/2addr p3, p1

    iput p3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentNewEnd:I

    .line 270
    return-void
.end method

.method private addShadowChange(III)V
    .locals 2

    .line 317
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowStart:I

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowStart:I

    .line 318
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowOldEnd:I

    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowNewEnd:I

    sub-int v0, p2, v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/2addr p1, v0

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowOldEnd:I

    .line 319
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowNewEnd:I

    sub-int/2addr p1, p2

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int/2addr p3, p1

    iput p3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowNewEnd:I

    .line 320
    return-void
.end method

.method private isDiscardingComposition()Z
    .locals 1

    .line 372
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable;->-$$Nest$smisComposing(Landroid/text/Spanned;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 373
    const/4 v0, 0x0

    return v0

    .line 376
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable;->-$$Nest$smisComposing(Landroid/text/Spanned;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method


# virtual methods
.method public declared-synchronized currentRemoveSpan(Ljava/lang/Object;)V
    .locals 3

    monitor-enter p0

    .line 294
    nop

    .line 299
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 294
    if-nez p1, :cond_0

    .line 295
    :try_start_0
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->clearSpans()V

    .line 296
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->addCurrentChangeLocked(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 297
    monitor-exit p0

    return-void

    .line 299
    :cond_0
    :try_start_1
    invoke-virtual {v0, p1}, Landroid/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    move-result v0

    .line 300
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v1, p1}, Landroid/text/SpannableStringBuilder;->getSpanEnd(Ljava/lang/Object;)I

    move-result v1

    .line 301
    if-ltz v0, :cond_2

    if-gez v1, :cond_1

    goto :goto_0

    .line 304
    :cond_1
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v2, p1}, Landroid/text/SpannableStringBuilder;->removeSpan(Ljava/lang/Object;)V

    .line 305
    invoke-direct {p0, v0, v1, v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->addCurrentChangeLocked(III)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 306
    monitor-exit p0

    return-void

    .line 302
    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    .line 293
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized currentReplace(IILjava/lang/CharSequence;)V
    .locals 1

    monitor-enter p0

    .line 275
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0, p1, p2, p3}, Landroid/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 276
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result p3

    add-int/2addr p3, p1

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->addCurrentChangeLocked(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 277
    monitor-exit p0

    return-void

    .line 274
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized currentSetSelection(II)V
    .locals 1

    monitor-enter p0

    .line 281
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    invoke-static {v0, p1, p2}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 282
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentSelectionChanged:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 283
    monitor-exit p0

    return-void

    .line 280
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized currentSetSpan(Ljava/lang/Object;III)V
    .locals 1

    monitor-enter p0

    .line 288
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 289
    invoke-direct {p0, p2, p3, p3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->addCurrentChangeLocked(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 290
    monitor-exit p0

    return-void

    .line 287
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public getCurrentText()Landroid/text/Spanned;
    .locals 1

    .line 312
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    return-object v0
.end method

.method public getShadowText()Landroid/text/Spanned;
    .locals 1

    .line 362
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    return-object v0
.end method

.method public shadowRemoveSpan(Ljava/lang/Object;)V
    .locals 3

    .line 342
    nop

    .line 347
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    .line 342
    if-nez p1, :cond_0

    .line 343
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->clearSpans()V

    .line 344
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->addShadowChange(III)V

    .line 345
    return-void

    .line 347
    :cond_0
    invoke-virtual {v0, p1}, Landroid/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    move-result v0

    .line 348
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v1, p1}, Landroid/text/SpannableStringBuilder;->getSpanEnd(Ljava/lang/Object;)I

    move-result v1

    .line 349
    if-ltz v0, :cond_2

    if-gez v1, :cond_1

    goto :goto_0

    .line 352
    :cond_1
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v2, p1}, Landroid/text/SpannableStringBuilder;->removeSpan(Ljava/lang/Object;)V

    .line 353
    invoke-direct {p0, v0, v1, v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->addShadowChange(III)V

    .line 354
    return-void

    .line 350
    :cond_2
    :goto_0
    return-void
.end method

.method public shadowReplace(IILjava/lang/CharSequence;)V
    .locals 1

    .line 326
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0, p1, p2, p3}, Landroid/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 327
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result p3

    add-int/2addr p3, p1

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->addShadowChange(III)V

    .line 328
    return-void
.end method

.method public shadowSetSpan(Ljava/lang/Object;III)V
    .locals 1

    .line 334
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 335
    invoke-direct {p0, p2, p3, p3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->addShadowChange(III)V

    .line 336
    return-void
.end method

.method public declared-synchronized syncShadowText(Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V
    .locals 9

    monitor-enter p0

    .line 384
    :try_start_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentStart:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentOldEnd:I

    const/4 v2, 0x0

    if-le v0, v1, :cond_2

    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowStart:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowOldEnd:I

    if-le v0, v1, :cond_2

    .line 386
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentSelectionChanged:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 387
    monitor-exit p0

    return-void

    .line 389
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v0

    .line 390
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    invoke-static {v1}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v1

    .line 391
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    invoke-static {v3, v0, v1}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 392
    iput-boolean v2, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentSelectionChanged:Z

    .line 394
    if-eqz p1, :cond_1

    .line 395
    invoke-interface {p1}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->onSelectionChange()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 397
    :cond_1
    monitor-exit p0

    return-void

    .line 400
    :cond_2
    :try_start_2
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->isDiscardingComposition()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 401
    if-eqz p1, :cond_3

    .line 402
    invoke-interface {p1}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->onDiscardComposition()V

    .line 408
    :cond_3
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowStart:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentStart:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 409
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowNewEnd:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentOldEnd:I

    iget v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowOldEnd:I

    sub-int/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int v5, v0, v1

    .line 410
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentNewEnd:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowOldEnd:I

    iget v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentOldEnd:I

    sub-int/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int v8, v0, v1

    .line 413
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    const-class v1, Ljava/lang/Object;

    invoke-virtual {v0, v4, v5, v1}, Landroid/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    .line 414
    array-length v1, v0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v6, v0, v3

    .line 415
    iget-object v7, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v7, v6}, Landroid/text/SpannableStringBuilder;->removeSpan(Ljava/lang/Object;)V

    .line 414
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 418
    :cond_4
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    iget-object v6, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    move v7, v4

    invoke-virtual/range {v3 .. v8}, Landroid/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;II)Landroid/text/SpannableStringBuilder;

    .line 422
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    add-int/lit8 v4, v4, -0x1

    .line 424
    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v8, v8, 0x1

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 425
    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    invoke-static {v8, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const-class v4, Ljava/lang/Object;

    .line 423
    invoke-virtual {v0, v1, v3, v4}, Landroid/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    .line 427
    array-length v1, v0

    move v3, v2

    :goto_1
    if-ge v3, v1, :cond_7

    aget-object v4, v0, v3

    .line 428
    sget-object v5, Landroid/text/Selection;->SELECTION_START:Ljava/lang/Object;

    if-eq v4, v5, :cond_6

    sget-object v5, Landroid/text/Selection;->SELECTION_END:Ljava/lang/Object;

    if-ne v4, v5, :cond_5

    .line 429
    goto :goto_2

    .line 431
    :cond_5
    iget-object v5, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    iget-object v6, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 433
    invoke-virtual {v6, v4}, Landroid/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    move-result v6

    iget-object v7, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 434
    invoke-virtual {v7, v4}, Landroid/text/SpannableStringBuilder;->getSpanEnd(Ljava/lang/Object;)I

    move-result v7

    iget-object v8, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    .line 435
    invoke-virtual {v8, v4}, Landroid/text/SpannableStringBuilder;->getSpanFlags(Ljava/lang/Object;)I

    move-result v8

    .line 431
    invoke-virtual {v5, v4, v6, v7, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 427
    :cond_6
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 440
    :cond_7
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v0

    .line 441
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentText:Landroid/text/SpannableStringBuilder;

    invoke-static {v1}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v1

    .line 442
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowText:Landroid/text/SpannableStringBuilder;

    invoke-static {v3, v0, v1}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 461
    if-eqz p1, :cond_9

    .line 464
    invoke-interface {p1}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->onTextChange()V

    .line 466
    iget-boolean v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentSelectionChanged:Z

    if-nez v3, :cond_8

    iget v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentOldEnd:I

    iget v4, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentNewEnd:I

    if-eq v3, v4, :cond_9

    iget v3, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentStart:I

    if-ge v0, v3, :cond_8

    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentStart:I

    if-lt v1, v0, :cond_9

    .line 469
    :cond_8
    invoke-interface {p1}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->onSelectionChange()V

    .line 474
    :cond_9
    const p1, 0x7fffffff

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowStart:I

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentStart:I

    .line 475
    iput v2, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowOldEnd:I

    iput v2, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentOldEnd:I

    .line 476
    iput v2, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mShadowNewEnd:I

    iput v2, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentNewEnd:I

    .line 477
    iput-boolean v2, p0, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->mCurrentSelectionChanged:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 478
    monitor-exit p0

    return-void

    .line 383
    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

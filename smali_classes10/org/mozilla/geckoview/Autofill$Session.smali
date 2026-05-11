.class public final Lorg/mozilla/geckoview/Autofill$Session;
.super Ljava/lang/Object;
.source "Autofill.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autofill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Session"
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "AutofillSession"


# instance fields
.field private mCurrentIndex:I

.field private mFocusedUuid:Ljava/lang/String;

.field private final mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mId:Ljava/lang/String;

.field private mIdToNode:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/geckoview/Autofill$Node;",
            ">;"
        }
    .end annotation
.end field

.field private mRoot:Lorg/mozilla/geckoview/Autofill$Node;

.field private mUuidToNodeData:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/Autofill$NodeData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 183
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 172
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mCurrentIndex:I

    .line 173
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    .line 176
    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    .line 184
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 186
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->clear(Ljava/lang/String;)V

    .line 187
    return-void
.end method


# virtual methods
.method addNode(Lorg/mozilla/geckoview/Autofill$Node;)V
    .locals 3

    .line 315
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/Autofill$NodeData;

    .line 316
    if-nez v0, :cond_0

    .line 317
    iget v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mCurrentIndex:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mCurrentIndex:I

    .line 318
    new-instance v1, Lorg/mozilla/geckoview/Autofill$NodeData;

    invoke-direct {v1, v0, p1}, Lorg/mozilla/geckoview/Autofill$NodeData;-><init>(ILorg/mozilla/geckoview/Autofill$Node;)V

    .line 319
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 320
    move-object v0, v1

    goto :goto_0

    .line 321
    :cond_0
    iput-object p1, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->node:Lorg/mozilla/geckoview/Autofill$Node;

    .line 324
    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mIdToNode:Landroid/util/SparseArray;

    iget v0, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->id:I

    invoke-virtual {v1, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 325
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getChildren()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/Autofill$Node;

    .line 326
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/Autofill$Session;->addNode(Lorg/mozilla/geckoview/Autofill$Node;)V

    .line 327
    goto :goto_1

    .line 328
    :cond_1
    return-void
.end method

.method addRoot(Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 1

    .line 300
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autofill$Node;->addChild(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$Node;

    .line 301
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->addNode(Lorg/mozilla/geckoview/Autofill$Node;)V

    .line 302
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object p1

    iput-object p2, p1, Lorg/mozilla/geckoview/Autofill$NodeData;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 303
    return-void
.end method

.method public autofill(Landroid/util/SparseArray;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Ljava/lang/CharSequence;",
            ">;)V"
        }
    .end annotation

    .line 245
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 247
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 248
    return-void

    .line 251
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 253
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 254
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 255
    invoke-virtual {p0, v2}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(I)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v3

    .line 256
    const-string v4, "AutofillSession"

    if-nez v3, :cond_1

    .line 257
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Could not find node id="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    goto :goto_1

    .line 261
    :cond_1
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    .line 267
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v5

    if-ne v3, v5, :cond_2

    .line 270
    const-string v2, "Ignoring autofill on session root."

    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    goto :goto_1

    .line 274
    :cond_2
    invoke-virtual {v3}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v4

    .line 275
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 276
    new-instance v5, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v5}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    :cond_3
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 281
    :cond_4
    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/Autofill$Node;

    .line 282
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v2

    .line 283
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    iget-object v2, v2, Lorg/mozilla/geckoview/Autofill$NodeData;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 285
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v2, v1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 286
    goto :goto_2

    .line 287
    :cond_5
    return-void
.end method

.method clear(Ljava/lang/String;)V
    .locals 1

    .line 207
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    .line 208
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    .line 209
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getDefaultDimensions()Landroid/graphics/Rect;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/Autofill$Node;->newDummyRoot(Landroid/graphics/Rect;Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    .line 210
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mIdToNode:Landroid/util/SparseArray;

    .line 211
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    .line 212
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->addNode(Lorg/mozilla/geckoview/Autofill$Node;)V

    .line 213
    return-void
.end method

.method public dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;
    .locals 1

    .line 233
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/Autofill$NodeData;

    .line 234
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    return-object p1
.end method

.method public fillViewStructure(Landroid/view/View;Landroid/view/ViewStructure;I)V
    .locals 1

    .line 468
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 469
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    invoke-virtual {p0, v0, p1, p2, p3}, Lorg/mozilla/geckoview/Autofill$Session;->fillViewStructure(Lorg/mozilla/geckoview/Autofill$Node;Landroid/view/View;Landroid/view/ViewStructure;I)V

    .line 470
    return-void
.end method

.method public fillViewStructure(Lorg/mozilla/geckoview/Autofill$Node;Landroid/view/View;Landroid/view/ViewStructure;I)V
    .locals 8

    .line 486
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 492
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v0

    .line 493
    if-nez v0, :cond_0

    .line 494
    return-void

    .line 497
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getAutofillId()Landroid/view/autofill/AutofillId;

    move-result-object v1

    iget v2, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->id:I

    invoke-virtual {p3, v1, v2}, Landroid/view/ViewStructure;->setAutofillId(Landroid/view/autofill/AutofillId;I)V

    .line 498
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getDomain()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/view/ViewStructure;->setWebDomain(Ljava/lang/String;)V

    .line 499
    iget-object v1, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->value:Ljava/lang/String;

    invoke-static {v1}, Landroid/view/autofill/AutofillValue;->forText(Ljava/lang/CharSequence;)Landroid/view/autofill/AutofillValue;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/view/ViewStructure;->setAutofillValue(Landroid/view/autofill/AutofillValue;)V

    .line 501
    iget v0, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->id:I

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1, v1, v1}, Landroid/view/ViewStructure;->setId(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 503
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getDimensions()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v6

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getDimensions()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v7

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p3

    invoke-virtual/range {v1 .. v7}, Landroid/view/ViewStructure;->setDimens(IIIIII)V

    .line 505
    nop

    .line 506
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getTag()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Landroid/view/ViewStructure;->newHtmlInfoBuilder(Ljava/lang/String;)Landroid/view/ViewStructure$HtmlInfo$Builder;

    move-result-object p3

    .line 507
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getAttributes()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 508
    invoke-virtual {p1, v2}, Lorg/mozilla/geckoview/Autofill$Node;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v2, v3}, Landroid/view/ViewStructure$HtmlInfo$Builder;->addAttribute(Ljava/lang/String;Ljava/lang/String;)Landroid/view/ViewStructure$HtmlInfo$Builder;

    .line 509
    goto :goto_0

    .line 511
    :cond_1
    invoke-virtual {p3}, Landroid/view/ViewStructure$HtmlInfo$Builder;->build()Landroid/view/ViewStructure$HtmlInfo;

    move-result-object p3

    invoke-virtual {v1, p3}, Landroid/view/ViewStructure;->setHtmlInfo(Landroid/view/ViewStructure$HtmlInfo;)V

    .line 513
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getChildren()Ljava/util/Collection;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Collection;->size()I

    move-result p3

    invoke-virtual {v1, p3}, Landroid/view/ViewStructure;->setChildCount(I)V

    .line 514
    nop

    .line 516
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getChildren()Ljava/util/Collection;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p3

    const/4 v0, 0x0

    move v2, v0

    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/geckoview/Autofill$Node;

    .line 517
    invoke-virtual {v1, v2}, Landroid/view/ViewStructure;->newChild(I)Landroid/view/ViewStructure;

    move-result-object v4

    .line 518
    invoke-virtual {p0, v3, p2, v4, p4}, Lorg/mozilla/geckoview/Autofill$Session;->fillViewStructure(Lorg/mozilla/geckoview/Autofill$Node;Landroid/view/View;Landroid/view/ViewStructure;I)V

    .line 519
    add-int/lit8 v2, v2, 0x1

    .line 520
    goto :goto_1

    .line 522
    :cond_2
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getTag()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p3

    const-string p4, "input"

    const/4 v3, 0x1

    sparse-switch p3, :sswitch_data_0

    :cond_3
    goto :goto_2

    :sswitch_0
    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    move p2, v0

    goto :goto_3

    :sswitch_1
    const-string/jumbo p3, "textarea"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    move p2, v3

    goto :goto_3

    :goto_2
    const/4 p2, -0x1

    :goto_3
    packed-switch p2, :pswitch_data_0

    .line 533
    if-lez v2, :cond_5

    .line 534
    const-string p2, "android.view.ViewGroup"

    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    goto :goto_5

    .line 525
    :pswitch_0
    const-string p2, "android.widget.EditText"

    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    .line 526
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getEnabled()Z

    move-result p2

    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setEnabled(Z)V

    .line 527
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getFocusable()Z

    move-result p2

    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setFocusable(Z)V

    .line 528
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setFocused(Z)V

    .line 529
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->isVisible(Lorg/mozilla/geckoview/Autofill$Node;)Z

    move-result p2

    if-eqz p2, :cond_4

    move p2, v0

    goto :goto_4

    :cond_4
    const/4 p2, 0x4

    :goto_4
    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setVisibility(I)V

    .line 530
    invoke-virtual {v1, v3}, Landroid/view/ViewStructure;->setAutofillType(I)V

    .line 531
    goto :goto_5

    .line 536
    :cond_5
    const-string p2, "android.view.View"

    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    .line 541
    :goto_5
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getTag()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    .line 542
    return-void

    .line 546
    :cond_6
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getHint()I

    move-result p2

    packed-switch p2, :pswitch_data_1

    goto :goto_6

    .line 572
    :pswitch_1
    new-array p2, v3, [Ljava/lang/String;

    const-string/jumbo p3, "username"

    aput-object p3, p2, v0

    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setAutofillHints([Ljava/lang/String;)V

    .line 573
    const/16 p2, 0xa1

    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 576
    goto :goto_6

    .line 565
    :pswitch_2
    const/16 p2, 0x11

    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 568
    goto :goto_6

    .line 557
    :pswitch_3
    new-array p2, v3, [Ljava/lang/String;

    const-string p3, "password"

    aput-object p3, p2, v0

    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setAutofillHints([Ljava/lang/String;)V

    .line 558
    const/16 p2, 0xe1

    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 561
    goto :goto_6

    .line 549
    :pswitch_4
    new-array p2, v3, [Ljava/lang/String;

    const-string p3, "emailAddress"

    aput-object p3, p2, v0

    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setAutofillHints([Ljava/lang/String;)V

    .line 550
    const/16 p2, 0x21

    invoke-virtual {v1, p2}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 553
    nop

    .line 585
    :goto_6
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getInputType()I

    move-result p1

    packed-switch p1, :pswitch_data_2

    goto :goto_7

    .line 593
    :pswitch_5
    new-array p1, v3, [Ljava/lang/String;

    const-string p2, "phone"

    aput-object p2, p1, v0

    invoke-virtual {v1, p1}, Landroid/view/ViewStructure;->setAutofillHints([Ljava/lang/String;)V

    .line 594
    const/4 p1, 0x3

    invoke-virtual {v1, p1}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 595
    goto :goto_7

    .line 588
    :pswitch_6
    const/4 p1, 0x2

    invoke-virtual {v1, p1}, Landroid/view/ViewStructure;->setInputType(I)V

    .line 589
    nop

    .line 602
    :goto_7
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x3bcc48c6 -> :sswitch_1
        0x5fb57ca -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
    .end packed-switch
.end method

.method public getDefaultDimensions()Landroid/graphics/Rect;
    .locals 2

    .line 196
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 197
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->getSurfaceBounds(Landroid/graphics/Rect;)V

    .line 198
    return-object v0
.end method

.method public getFocused()Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 368
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    return-object v0
.end method

.method public getFocusedData()Lorg/mozilla/geckoview/Autofill$NodeData;
    .locals 1

    .line 387
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    .line 388
    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method getId()Ljava/lang/String;
    .locals 1

    .line 436
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    return-object v0
.end method

.method getNode(I)Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 416
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mIdToNode:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/Autofill$Node;

    return-object p1
.end method

.method getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;
    .locals 2

    .line 399
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 400
    return-object v0

    .line 402
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/Autofill$NodeData;

    .line 403
    if-nez p1, :cond_1

    .line 404
    return-object v0

    .line 406
    :cond_1
    iget-object p1, p1, Lorg/mozilla/geckoview/Autofill$NodeData;->node:Lorg/mozilla/geckoview/Autofill$Node;

    return-object p1
.end method

.method public getRoot()Lorg/mozilla/geckoview/Autofill$Node;
    .locals 1

    .line 427
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    return-object v0
.end method

.method isEmpty()Z
    .locals 2

    .line 222
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mUuidToNodeData:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isVisible(Lorg/mozilla/geckoview/Autofill$Node;)Z
    .locals 7

    .line 338
    invoke-static {p1}, Lorg/mozilla/geckoview/Autofill$Node;->-$$Nest$fgetmSessionId(Lorg/mozilla/geckoview/Autofill$Node;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 339
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Requesting visibility for older session "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lorg/mozilla/geckoview/Autofill$Node;->-$$Nest$fgetmSessionId(Lorg/mozilla/geckoview/Autofill$Node;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AutofillSession"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    return v1

    .line 342
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Session;->mRoot:Lorg/mozilla/geckoview/Autofill$Node;

    const/4 v2, 0x1

    if-ne v0, p1, :cond_1

    .line 344
    return v2

    .line 346
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    .line 347
    if-nez v0, :cond_2

    .line 348
    return v1

    .line 350
    :cond_2
    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v3

    .line 351
    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Node;->getParent()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    .line 353
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getParent()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v4, :cond_3

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getParent()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v4

    invoke-virtual {v4}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_3
    move-object v4, v5

    .line 354
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v6

    if-eqz v6, :cond_4

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v5

    .line 356
    :cond_4
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    :cond_5
    if-eqz v3, :cond_7

    .line 357
    invoke-virtual {v3}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    :cond_6
    move v1, v2

    goto :goto_1

    :cond_7
    nop

    .line 356
    :goto_1
    return v1
.end method

.method setFocus(Lorg/mozilla/geckoview/Autofill$Node;)V
    .locals 0

    .line 377
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    .line 378
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 442
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Session {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 443
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v1

    .line 444
    nop

    .line 445
    const-string v2, "id="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/geckoview/Autofill$Session;->mId:Ljava/lang/String;

    .line 446
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 447
    const-string v3, ", focused="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/geckoview/Autofill$Session;->mFocusedUuid:Ljava/lang/String;

    .line 448
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 449
    const-string v3, ", focusedRoot="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 451
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 450
    :goto_0
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 452
    const-string v2, ", root="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 453
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Session;->getRoot()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 454
    const-string/jumbo v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 455
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

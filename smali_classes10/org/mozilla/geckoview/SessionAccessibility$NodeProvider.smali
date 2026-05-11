.class final Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;
.super Landroid/view/accessibility/AccessibilityNodeProvider;
.source "SessionAccessibility.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/SessionAccessibility;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "NodeProvider"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/SessionAccessibility;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/SessionAccessibility;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-direct {p0}, Landroid/view/accessibility/AccessibilityNodeProvider;-><init>()V

    return-void
.end method

.method private getNodeFromGecko(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 4

    .line 356
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 357
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 358
    iget-object v1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v1, v1, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v1, p1, v0}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->getNodeInfo(ILandroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 362
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 363
    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInParent(Landroid/graphics/Rect;)V

    .line 365
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 366
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v2, v2, Lorg/mozilla/geckoview/SessionAccessibility;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->getClientToScreenMatrix(Landroid/graphics/Matrix;)V

    .line 367
    const/4 v2, 0x2

    new-array v2, v2, [F

    .line 368
    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 369
    const/4 v1, 0x0

    aget v1, v2, v1

    float-to-int v1, v1

    const/4 v3, 0x1

    aget v2, v2, v3

    float-to-int v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Rect;->offset(II)V

    .line 370
    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V

    .line 372
    return-object v0
.end method


# virtual methods
.method public createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 2

    .line 173
    nop

    .line 174
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAttached(Lorg/mozilla/geckoview/SessionAccessibility;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 175
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->getNodeFromGecko(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    goto :goto_0

    .line 174
    :cond_0
    const/4 v0, 0x0

    .line 178
    :goto_0
    if-nez v0, :cond_2

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to retrieve accessible node virtualDescendantId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " mAttached="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAttached(Lorg/mozilla/geckoview/SessionAccessibility;)Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GeckoAccessibility"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object p1

    const/4 v0, -0x1

    invoke-static {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 186
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 188
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 190
    :cond_1
    const-string p1, "android.webkit.WebView"

    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 193
    :cond_2
    return-object v0
.end method

.method public findFocus(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 1

    .line 339
    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 341
    :pswitch_0
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAccessibilityFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 342
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAccessibilityFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    return-object p1

    .line 346
    :pswitch_1
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 347
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    return-object p1

    .line 352
    :cond_0
    :goto_0
    invoke-super {p0, p1}, Landroid/view/accessibility/AccessibilityNodeProvider;->findFocus(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public performAction(IILandroid/os/Bundle;)Z
    .locals 9

    .line 201
    const-string v3, "ACTION_ARGUMENT_HTML_ELEMENT_STRING"

    const-string v4, ""

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, 0x1

    sparse-switch p2, :sswitch_data_0

    .line 334
    iget-object v1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result v0

    return v0

    .line 323
    :sswitch_0
    if-nez p3, :cond_0

    .line 324
    return v7

    .line 326
    :cond_0
    nop

    .line 327
    const-string v0, "ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 328
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v2}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAttached(Lorg/mozilla/geckoview/SessionAccessibility;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 329
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v2, v2, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v2, p1, v0}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->setText(ILjava/lang/String;)V

    .line 331
    :cond_1
    return v8

    .line 304
    :sswitch_1
    if-nez p3, :cond_2

    .line 305
    return v7

    .line 307
    :cond_2
    nop

    .line 308
    const-string v0, "ACTION_ARGUMENT_SELECTION_START_INT"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 309
    nop

    .line 310
    const-string v3, "ACTION_ARGUMENT_SELECTION_END_INT"

    invoke-virtual {p3, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 311
    iget-object v3, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v3, v3, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v3, p1, v0, v2}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->setSelection(III)V

    .line 312
    return v8

    .line 314
    :sswitch_2
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->cut(I)V

    .line 315
    return v8

    .line 320
    :sswitch_3
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->paste(I)V

    .line 321
    return v8

    .line 317
    :sswitch_4
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->copy(I)V

    .line 318
    return v8

    .line 239
    :sswitch_5
    if-ne p1, v6, :cond_3

    .line 241
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 242
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    .line 244
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->zero()Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v1

    .line 245
    const-wide v2, -0x4016666666666666L    # -0.8

    invoke-static {v2, v3}, Lorg/mozilla/geckoview/ScreenLength;->fromVisualViewportHeight(D)Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v2

    .line 243
    invoke-virtual {v0, v1, v2, v8}, Lorg/mozilla/geckoview/PanZoomController;->scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    .line 251
    :cond_3
    return v8

    .line 225
    :sswitch_6
    if-ne p1, v6, :cond_4

    .line 227
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 228
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    .line 230
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->zero()Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v1

    .line 231
    const-wide v2, 0x3fe999999999999aL    # 0.8

    invoke-static {v2, v3}, Lorg/mozilla/geckoview/ScreenLength;->fromVisualViewportHeight(D)Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v2

    .line 229
    invoke-virtual {v0, v1, v2, v8}, Lorg/mozilla/geckoview/PanZoomController;->scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    .line 237
    :cond_4
    return v8

    .line 265
    :sswitch_7
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$mrequestViewFocus(Lorg/mozilla/geckoview/SessionAccessibility;)V

    .line 266
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 268
    if-eqz p3, :cond_5

    .line 269
    invoke-virtual {p3, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    .line 270
    :cond_5
    nop

    :goto_0
    nop

    .line 266
    invoke-static {v0, p1, v4, v7, v7}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$mpivot(Lorg/mozilla/geckoview/SessionAccessibility;ILjava/lang/String;ZZ)Z

    move-result v0

    return v0

    .line 256
    :sswitch_8
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$mrequestViewFocus(Lorg/mozilla/geckoview/SessionAccessibility;)V

    .line 257
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 259
    if-eqz p3, :cond_6

    .line 260
    invoke-virtual {p3, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 261
    :cond_6
    nop

    :goto_1
    nop

    .line 257
    invoke-static {v0, p1, v4, v8, v7}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$mpivot(Lorg/mozilla/geckoview/SessionAccessibility;ILjava/lang/String;ZZ)Z

    move-result v0

    return v0

    .line 284
    :sswitch_9
    if-nez p3, :cond_7

    .line 285
    return v7

    .line 287
    :cond_7
    nop

    .line 288
    const-string v3, "ACTION_ARGUMENT_MOVEMENT_GRANULARITY_INT"

    invoke-virtual {p3, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 289
    const v4, -0x10642ac0

    if-gt v3, v4, :cond_8

    .line 292
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->click(I)V

    goto :goto_3

    .line 293
    :cond_8
    if-lez v3, :cond_a

    .line 294
    nop

    .line 295
    const-string v4, "ACTION_ARGUMENT_EXTEND_SELECTION_BOOLEAN"

    invoke-virtual {p3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    .line 297
    const/16 v2, 0x100

    if-ne p2, v2, :cond_9

    move v5, v8

    goto :goto_2

    :cond_9
    move v5, v7

    .line 299
    :goto_2
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v2}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmStartOffset(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result v2

    iget-object v4, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v4}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmEndOffset(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result v4

    move v1, v3

    move v3, v2

    move v2, v1

    move v1, p1

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->navigateText(IIIIZZ)Z

    move-result v0

    return v0

    .line 302
    :cond_a
    :goto_3
    return v8

    .line 203
    :sswitch_a
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    const/high16 v2, 0x10000

    invoke-virtual {v0, v2, p1, v6, v5}, Lorg/mozilla/geckoview/SessionAccessibility;->sendEvent(IIILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 208
    return v8

    .line 210
    :sswitch_b
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 213
    if-ne p1, v6, :cond_b

    const/16 v6, 0xf

    .line 210
    :cond_b
    const v2, 0x8000

    invoke-virtual {v0, v2, p1, v6, v5}, Lorg/mozilla/geckoview/SessionAccessibility;->sendEvent(IIILorg/mozilla/gecko/util/GeckoBundle;)V

    .line 215
    return v8

    .line 223
    :sswitch_c
    return v8

    .line 219
    :sswitch_d
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->click(I)V

    .line 220
    return v8

    .line 253
    :sswitch_e
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->click(I)V

    .line 254
    return v8

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_e
        0x10 -> :sswitch_d
        0x20 -> :sswitch_c
        0x40 -> :sswitch_b
        0x80 -> :sswitch_a
        0x100 -> :sswitch_9
        0x200 -> :sswitch_9
        0x400 -> :sswitch_8
        0x800 -> :sswitch_7
        0x1000 -> :sswitch_6
        0x2000 -> :sswitch_5
        0x4000 -> :sswitch_4
        0x8000 -> :sswitch_3
        0x10000 -> :sswitch_2
        0x20000 -> :sswitch_1
        0x40000 -> :sswitch_d
        0x80000 -> :sswitch_d
        0x200000 -> :sswitch_0
    .end sparse-switch
.end method

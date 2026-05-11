.class public Lorg/mozilla/geckoview/GeckoView;
.super Landroid/widget/FrameLayout;
.source "GeckoView.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoView$Display;,
        Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;,
        Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;,
        Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;,
        Lorg/mozilla/geckoview/GeckoView$ViewBackend;
    }
.end annotation


# static fields
.field public static final BACKEND_SURFACE_VIEW:I = 0x1

.field public static final BACKEND_TEXTURE_VIEW:I = 0x2

.field private static final DEBUG:Z = false

.field static final DEFAULT_DARK_COLOR:I = -0xd5d5d2

.field private static final KEYBOARD_WINDOW_INSETS_LISTENER:Ljava/lang/String; = "KEYBOARD_WINDOW_INSETS_LISTENER"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoView"


# instance fields
.field private mActivityDelegate:Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

.field private mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

.field private mAutofillEnabled:Z

.field mAutofillSession:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/Autofill$Session;",
            ">;"
        }
    .end annotation
.end field

.field protected final mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

.field private mIsResettingFocus:Z

.field private mIsSessionPoisoned:Z

.field private mLastCoverColor:Ljava/lang/Integer;

.field private mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

.field private mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

.field protected mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private final mSessionOwner:Lorg/mozilla/geckoview/GeckoSession$Owner;

.field private mStateSaved:Z

.field private mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

.field private final mWindowInsetsListeners:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroidx/core/view/OnApplyWindowInsetsListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$3-Kl9E99f96z77Ya0aLN2SdsgjQ(Lorg/mozilla/geckoview/GeckoView;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoView;->lambda$attachWindowInsetsListener$0(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Rp3KzJjhet9N6uVDeU3qCGdpBJQ(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView;->uncover()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmActivityDelegate(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSurfaceWrapper(Lorg/mozilla/geckoview/GeckoView;)Lorg/mozilla/gecko/SurfaceViewWrapper;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsResettingFocus(Lorg/mozilla/geckoview/GeckoView;Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mIsResettingFocus:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsSessionPoisoned(Lorg/mozilla/geckoview/GeckoView;Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 277
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 79
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    .line 84
    new-instance p1, Lorg/mozilla/geckoview/GeckoView$Display;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lorg/mozilla/geckoview/GeckoView$Display;-><init>(Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoView-IA;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 91
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillSession:Ljava/lang/ref/WeakReference;

    .line 95
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    .line 103
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillEnabled:Z

    .line 537
    new-instance p1, Lorg/mozilla/geckoview/GeckoView$1;

    invoke-direct {p1, p0}, Lorg/mozilla/geckoview/GeckoView$1;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSessionOwner:Lorg/mozilla/geckoview/GeckoSession$Owner;

    .line 278
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView;->init()V

    .line 279
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 288
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 79
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    .line 84
    new-instance p1, Lorg/mozilla/geckoview/GeckoView$Display;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoView$Display;-><init>(Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoView-IA;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    .line 91
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillSession:Ljava/lang/ref/WeakReference;

    .line 95
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    .line 103
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillEnabled:Z

    .line 537
    new-instance p1, Lorg/mozilla/geckoview/GeckoView$1;

    invoke-direct {p1, p0}, Lorg/mozilla/geckoview/GeckoView$1;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSessionOwner:Lorg/mozilla/geckoview/GeckoSession$Owner;

    .line 289
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView;->init()V

    .line 290
    return-void
.end method

.method private attachWindowInsetsListener(Landroid/app/Activity;)V
    .locals 2

    .line 673
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    .line 674
    new-instance v0, Lorg/mozilla/geckoview/GeckoView$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoView$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    invoke-static {p1, v0}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 689
    goto :goto_0

    .line 687
    :catch_0
    move-exception p1

    .line 688
    const-string v0, "GeckoView"

    const-string v1, "Failed to attach WindowInsetsListener: "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 690
    :goto_0
    return-void
.end method

.method private coverUntilFirstPaintInternal(I)V
    .locals 1

    .line 362
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 364
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    if-eqz v0, :cond_0

    .line 365
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->setBackgroundColor(I)V

    .line 367
    :cond_0
    return-void
.end method

.method private defaultColor()I
    .locals 2

    .line 465
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mLastCoverColor:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 466
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mLastCoverColor:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    .line 469
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 474
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntime;->usesDarkTheme()Z

    move-result v0

    if-eqz v0, :cond_2

    const v1, -0xd5d5d2

    :cond_2
    return v1

    .line 470
    :cond_3
    :goto_0
    return v1
.end method

.method private detachWindowInsetsListener(Landroid/app/Activity;)V
    .locals 2

    .line 701
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    .line 702
    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 705
    goto :goto_0

    .line 703
    :catch_0
    move-exception p1

    .line 704
    const-string v0, "GeckoView"

    const-string v1, "Failed to detach WindowInsetsListener: "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 706
    :goto_0
    return-void
.end method

.method private static getActivityFromContext(Landroid/content/Context;)Landroid/app/Activity;
    .locals 1

    .line 293
    nop

    .line 294
    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    .line 295
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 296
    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 298
    :cond_0
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    .line 300
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private init()V
    .locals 4

    .line 304
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->setFocusable(Z)V

    .line 305
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->setFocusableInTouchMode(Z)V

    .line 306
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->setImportantForAccessibility(I)V

    .line 310
    const/high16 v0, 0x60000

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->setDescendantFocusability(I)V

    .line 314
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 315
    const v1, 0x101009c

    const v2, -0x101009c

    filled-new-array {v1, v2}, [I

    move-result-object v1

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, -0x1

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 318
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 323
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->setWillNotCacheDrawing(Z)V

    .line 325
    new-instance v0, Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/SurfaceViewWrapper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    .line 326
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {v0, v3}, Lorg/mozilla/gecko/SurfaceViewWrapper;->setBackgroundColor(I)V

    .line 327
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    .line 328
    invoke-virtual {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 327
    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 332
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->setListener(Lorg/mozilla/gecko/SurfaceViewWrapper$Listener;)V

    .line 334
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->getActivityFromContext(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 335
    if-eqz v0, :cond_0

    .line 336
    new-instance v1, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;

    invoke-direct {v1, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;-><init>(Landroid/app/Activity;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    .line 339
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;-><init>(Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoView-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    .line 340
    new-instance v0, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/GeckoView$GeckoViewPrintDelegate;-><init>(Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoView-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    .line 341
    return-void
.end method

.method private synthetic lambda$attachWindowInsetsListener$0(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 2

    .line 677
    nop

    .line 679
    invoke-virtual {p2}, Landroidx/core/view/WindowInsetsCompat;->toWindowInsets()Landroid/view/WindowInsets;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p2

    .line 678
    invoke-static {p2}, Landroidx/core/view/WindowInsetsCompat;->toWindowInsetsCompat(Landroid/view/WindowInsets;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p2

    .line 682
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/core/view/OnApplyWindowInsetsListener;

    .line 683
    invoke-interface {v1, p1, p2}, Landroidx/core/view/OnApplyWindowInsetsListener;->onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p2

    .line 684
    goto :goto_0

    .line 685
    :cond_0
    return-object p2
.end method

.method private uncover()V
    .locals 1

    .line 358
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->coverUntilFirstPaintInternal(I)V

    .line 359
    return-void
.end method


# virtual methods
.method public addWindowInsetsListener(Ljava/lang/String;Landroidx/core/view/OnApplyWindowInsetsListener;)V
    .locals 1

    .line 718
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 719
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 720
    return-void
.end method

.method public autofill(Landroid/util/SparseArray;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Landroid/view/autofill/AutofillValue;",
            ">;)V"
        }
    .end annotation

    .line 1014
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillSession:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/Autofill$Session;

    .line 1015
    if-nez v0, :cond_0

    .line 1016
    return-void

    .line 1018
    :cond_0
    new-instance v1, Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v2

    invoke-direct {v1, v2}, Landroid/util/SparseArray;-><init>(I)V

    .line 1019
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 1020
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/autofill/AutofillValue;

    .line 1021
    invoke-virtual {v3}, Landroid/view/autofill/AutofillValue;->isText()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1023
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    invoke-virtual {v3}, Landroid/view/autofill/AutofillValue;->getTextValue()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1019
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1026
    :cond_2
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/Autofill$Session;->autofill(Landroid/util/SparseArray;)V

    .line 1027
    return-void
.end method

.method public capturePixels()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 1047
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView$Display;->capturePixels()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public coverUntilFirstPaint(I)V
    .locals 1

    .line 350
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mLastCoverColor:Ljava/lang/Integer;

    .line 351
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 352
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getCompositorController()Lorg/mozilla/geckoview/CompositorController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/CompositorController;->setClearColor(I)V

    .line 354
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoView;->coverUntilFirstPaintInternal(I)V

    .line 355
    return-void
.end method

.method public dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 926
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 928
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 929
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->draw(Landroid/graphics/Canvas;)V

    .line 931
    :cond_0
    return-void
.end method

.method public gatherTransparentRegion(Landroid/graphics/Region;)Z
    .locals 1

    .line 785
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    if-eqz v0, :cond_0

    .line 786
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView$Display;->onGlobalLayout()V

    .line 788
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->gatherTransparentRegion(Landroid/graphics/Region;)Z

    move-result p1

    return p1
.end method

.method public getActivityContextDelegate()Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;
    .locals 1

    .line 1281
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

    return-object v0
.end method

.method public getAutofillEnabled()Z
    .locals 1

    .line 1074
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillEnabled:Z

    return v0
.end method

.method getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;
    .locals 1

    .line 652
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    return-object v0
.end method

.method public getHandler()Landroid/os/Handler;
    .locals 1

    .line 867
    invoke-super {p0}, Landroid/widget/FrameLayout;->getHandler()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method public getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;
    .locals 1

    .line 661
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 662
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    return-object v0
.end method

.method public getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;
    .locals 1

    .line 1290
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    return-object v0
.end method

.method public getPrintDelegate(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V
    .locals 0

    .line 1299
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    .line 1300
    return-void
.end method

.method public getSession()Lorg/mozilla/geckoview/GeckoSession;
    .locals 1

    .line 646
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    return-object v0
.end method

.method public isVisibleToUserForAutofill(I)Z
    .locals 0

    .line 1034
    const/4 p1, 0x1

    return p1
.end method

.method public onAttachedToWindow()V
    .locals 2

    .line 735
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    if-nez v0, :cond_1

    .line 739
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 740
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession;->acquireDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView$Display;->acquire(Lorg/mozilla/geckoview/GeckoDisplay;)V

    .line 743
    :cond_0
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 746
    const-string v0, "KEYBOARD_WINDOW_INSETS_LISTENER"

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/geckoview/GeckoView;->addWindowInsetsListener(Ljava/lang/String;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    .line 747
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->getActivityFromContext(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->attachWindowInsetsListener(Landroid/app/Activity;)V

    .line 748
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoAppShell;->setDisplayId(I)V

    .line 749
    return-void

    .line 736
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Trying to display a view with invalid session."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 770
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 772
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 773
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    .line 774
    if-eqz v0, :cond_0

    .line 775
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->configurationChanged(Landroid/content/res/Configuration;)V

    .line 778
    :cond_0
    return-void
.end method

.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 1

    .line 872
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 873
    const/4 p1, 0x0

    return-object p1

    .line 875
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionTextInput;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;

    move-result-object p1

    return-object p1
.end method

.method public onDetachedFromWindow()V
    .locals 2

    .line 753
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 755
    const-string v0, "KEYBOARD_WINDOW_INSETS_LISTENER"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->removeWindowInsetsListener(Ljava/lang/String;)V

    .line 756
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 757
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoView;->getActivityFromContext(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->detachWindowInsetsListener(Landroid/app/Activity;)V

    .line 760
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_1

    .line 761
    return-void

    .line 765
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoView$Display;->release()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->releaseDisplay(Lorg/mozilla/geckoview/GeckoDisplay;)V

    .line 766
    return-void
.end method

.method public onDragEvent(Landroid/view/DragEvent;)Z
    .locals 1

    .line 1363
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 1364
    const/4 p1, 0x0

    return p1

    .line 1366
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/PanZoomController;->onDragEvent(Landroid/view/DragEvent;)Z

    move-result p1

    return p1
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
    .locals 0

    .line 816
    invoke-super {p0, p1, p2, p3}, Landroid/widget/FrameLayout;->onFocusChanged(ZILandroid/graphics/Rect;)V

    .line 818
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoView;->mIsResettingFocus:Z

    if-eqz p2, :cond_0

    .line 819
    return-void

    .line 822
    :cond_0
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz p2, :cond_1

    .line 823
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 826
    :cond_1
    if-nez p1, :cond_2

    .line 827
    return-void

    .line 830
    :cond_2
    new-instance p1, Lorg/mozilla/geckoview/GeckoView$3;

    invoke-direct {p1, p0}, Lorg/mozilla/geckoview/GeckoView$3;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoView;->post(Ljava/lang/Runnable;)Z

    .line 863
    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 980
    invoke-static {p1}, Lorg/mozilla/gecko/AndroidGamepadManager;->handleMotionEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 981
    return v1

    .line 984
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_1

    .line 985
    return v1

    .line 988
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility;->onMotionEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 989
    return v1

    .line 992
    :cond_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/PanZoomController;->onMotionEvent(Landroid/view/MotionEvent;)V

    .line 993
    return v1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 899
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 900
    return v1

    .line 902
    :cond_0
    invoke-static {p2}, Lorg/mozilla/gecko/AndroidGamepadManager;->handleKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 903
    return v1

    .line 905
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/SessionTextInput;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 910
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 911
    return v1

    .line 913
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/SessionTextInput;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public onKeyMultiple(IILandroid/view/KeyEvent;)Z
    .locals 2

    .line 918
    invoke-super {p0, p1, p2, p3}, Landroid/widget/FrameLayout;->onKeyMultiple(IILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 919
    return v1

    .line 921
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/geckoview/SessionTextInput;->onKeyMultiple(IILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 880
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 881
    return v1

    .line 883
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/SessionTextInput;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 888
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 889
    return v1

    .line 891
    :cond_0
    invoke-static {p2}, Lorg/mozilla/gecko/AndroidGamepadManager;->handleKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 892
    return v1

    .line 894
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/geckoview/SessionTextInput;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public onProvideAutofillVirtualStructure(Landroid/view/ViewStructure;I)V
    .locals 2

    .line 998
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_0

    .line 999
    return-void

    .line 1002
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    .line 1005
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillSession:Ljava/lang/ref/WeakReference;

    .line 1006
    invoke-virtual {v0, p0, p1, p2}, Lorg/mozilla/geckoview/Autofill$Session;->fillViewStructure(Landroid/view/View;Landroid/view/ViewStructure;I)V

    .line 1007
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 935
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    .line 936
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->requestFocus()Z

    .line 939
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_1

    .line 940
    const/4 p1, 0x0

    return p1

    .line 943
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/PanZoomController;->onTouchEvent(Landroid/view/MotionEvent;)V

    .line 944
    const/4 p1, 0x1

    return p1
.end method

.method public onTouchEventForDetailResult(Landroid/view/MotionEvent;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/MotionEvent;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;",
            ">;"
        }
    .end annotation

    .line 961
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    .line 962
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->requestFocus()Z

    .line 965
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-nez v0, :cond_1

    .line 966
    new-instance p1, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0, v0}, Lorg/mozilla/geckoview/PanZoomController$InputResultDetail;-><init>(III)V

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1

    .line 975
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/PanZoomController;->onTouchEventForDetailResult(Landroid/view/MotionEvent;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 793
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowFocusChanged(Z)V

    .line 798
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->isFocused()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 799
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 801
    :cond_0
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 1

    .line 805
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowVisibilityChanged(I)V

    .line 808
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->hasWindowFocus()Z

    move-result p1

    if-nez p1, :cond_0

    .line 809
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 811
    :cond_0
    return-void
.end method

.method public releaseSession()Lorg/mozilla/geckoview/GeckoSession;
    .locals 4

    .line 488
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 490
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 491
    return-object v1

    .line 494
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 495
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoView$Display;->release()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoSession;->releaseDisplay(Lorg/mozilla/geckoview/GeckoDisplay;)V

    .line 496
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setInvalidationCallback(Ljava/lang/Runnable;)V

    .line 497
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 498
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getCompositorController()Lorg/mozilla/geckoview/CompositorController;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/CompositorController;->setFirstPaintCallback(Ljava/lang/Runnable;)V

    .line 500
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/geckoview/SessionAccessibility;->getView()Landroid/view/View;

    move-result-object v2

    if-ne v2, p0, :cond_1

    .line 501
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/SessionAccessibility;->setView(Landroid/view/View;)V

    .line 504
    :cond_1
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v2

    if-ne v2, p0, :cond_2

    .line 505
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/SessionTextInput;->setView(Landroid/view/View;)V

    .line 508
    :cond_2
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoView;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    if-ne v2, v3, :cond_3

    .line 509
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->setSelectionActionDelegate(Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;)V

    .line 512
    :cond_3
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-ne v2, v3, :cond_4

    .line 513
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 516
    :cond_4
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    if-ne v2, v3, :cond_5

    .line 517
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession;->setPrintDelegate(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V

    .line 520
    :cond_5
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    move-result-object v2

    invoke-interface {v2}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->getView()Landroid/view/View;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {v3}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v3

    if-ne v2, v3, :cond_6

    .line 521
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    move-result-object v2

    invoke-interface {v2, v1}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->setView(Landroid/view/View;)V

    .line 524
    :cond_6
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getHapticFeedbackController()Lorg/mozilla/gecko/HapticFeedbackController;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/gecko/HapticFeedbackController;->getView()Landroid/view/View;

    move-result-object v2

    if-ne v2, p0, :cond_7

    .line 525
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSession;->getHapticFeedbackController()Lorg/mozilla/gecko/HapticFeedbackController;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/gecko/HapticFeedbackController;->setView(Landroid/view/View;)V

    .line 528
    :cond_7
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->isFocused()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_8

    .line 529
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2, v3}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 531
    :cond_8
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 532
    iput-boolean v3, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    .line 533
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->releaseOwner()V

    .line 534
    return-object v0
.end method

.method public removeWindowInsetsListener(Ljava/lang/String;)V
    .locals 1

    .line 729
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 730
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mWindowInsetsListeners:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 731
    return-void
.end method

.method public requestNewSurface()V
    .locals 1

    .line 1350
    new-instance v0, Lorg/mozilla/geckoview/GeckoView$4;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoView$4;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->post(Ljava/lang/Runnable;)Z

    .line 1358
    return-void
.end method

.method setActive(Z)V
    .locals 1

    .line 454
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_0

    .line 455
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    .line 457
    :cond_0
    return-void
.end method

.method public setActivityContextDelegate(Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;)V
    .locals 0

    .line 1272
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mActivityDelegate:Lorg/mozilla/geckoview/GeckoView$ActivityContextDelegate;

    .line 1273
    return-void
.end method

.method public setAutofillEnabled(Z)V
    .locals 2

    .line 1059
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillEnabled:Z

    .line 1061
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz v0, :cond_1

    .line 1062
    if-nez p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-ne v0, v1, :cond_0

    .line 1063
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    goto :goto_0

    .line 1064
    :cond_0
    if-eqz p1, :cond_1

    .line 1065
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 1068
    :cond_1
    :goto_0
    return-void
.end method

.method public setDynamicToolbarMaxHeight(I)V
    .locals 1

    .line 450
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoView$Display;->setDynamicToolbarMaxHeight(I)V

    .line 451
    return-void
.end method

.method public setSession(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 5

    .line 561
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 563
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-ne p1, v0, :cond_0

    .line 565
    return-void

    .line 568
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->releaseSession()Lorg/mozilla/geckoview/GeckoSession;

    .line 570
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSessionOwner:Lorg/mozilla/geckoview/GeckoSession$Owner;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setOwner(Lorg/mozilla/geckoview/GeckoSession$Owner;)V

    .line 571
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 572
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView;->mIsSessionPoisoned:Z

    .line 575
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getCompositorController()Lorg/mozilla/geckoview/CompositorController;

    move-result-object v0

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView;->defaultColor()I

    move-result v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/CompositorController;->setClearColor(I)V

    .line 577
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->isAttachedToWindow(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 578
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->acquireDisplay()Lorg/mozilla/geckoview/GeckoDisplay;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoView$Display;->acquire(Lorg/mozilla/geckoview/GeckoDisplay;)V

    .line 581
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 582
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setTheme(Landroid/content/Context;)V

    .line 583
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setSession(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 584
    nop

    .line 585
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    move-result-object v1

    new-instance v2, Lorg/mozilla/geckoview/GeckoView$2;

    invoke-direct {v2, p0}, Lorg/mozilla/geckoview/GeckoView$2;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    .line 586
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setInvalidationCallback(Ljava/lang/Runnable;)V

    .line 594
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 595
    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    .line 596
    nop

    .line 597
    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    .line 598
    const v3, 0x101004d

    const/4 v4, 0x1

    invoke-virtual {v0, v3, v2, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 599
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    invoke-virtual {v2, v1}, Landroid/util/TypedValue;->getDimension(Landroid/util/DisplayMetrics;)F

    move-result v1

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/PanZoomController;->setScrollFactor(F)V

    goto :goto_0

    .line 601
    :cond_2
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float v1, v1

    const v2, 0x3d99999a    # 0.075f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/PanZoomController;->setScrollFactor(F)V

    .line 604
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getCompositorController()Lorg/mozilla/geckoview/CompositorController;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/GeckoView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/GeckoView$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/CompositorController;->setFirstPaintCallback(Ljava/lang/Runnable;)V

    .line 606
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_3

    .line 607
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/SessionTextInput;->setView(Landroid/view/View;)V

    .line 610
    :cond_3
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_4

    .line 611
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/SessionAccessibility;->setView(Landroid/view/View;)V

    .line 614
    :cond_4
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    move-result-object v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    if-eqz v0, :cond_5

    .line 615
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setSelectionActionDelegate(Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;)V

    .line 618
    :cond_5
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillEnabled:Z

    if-eqz v0, :cond_6

    .line 619
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mAutofillDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 622
    :cond_6
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    move-result-object v0

    invoke-interface {v0}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_7

    .line 623
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {v1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->setView(Landroid/view/View;)V

    .line 626
    :cond_7
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getHapticFeedbackController()Lorg/mozilla/gecko/HapticFeedbackController;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/HapticFeedbackController;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_8

    .line 627
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getHapticFeedbackController()Lorg/mozilla/gecko/HapticFeedbackController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/mozilla/gecko/HapticFeedbackController;->setView(Landroid/view/View;)V

    .line 630
    :cond_8
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    move-result-object v0

    if-nez v0, :cond_9

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    if-eqz v0, :cond_9

    .line 631
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mPrintDelegate:Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->setPrintDelegate(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V

    .line 634
    :cond_9
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 635
    invoke-virtual {p1, v4}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 637
    :cond_a
    return-void
.end method

.method public setVerticalClipping(I)V
    .locals 1

    .line 436
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 438
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoView$Display;->setVerticalClipping(I)V

    .line 439
    return-void
.end method

.method public setViewBackend(I)V
    .locals 1

    .line 397
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoView;->removeView(Landroid/view/View;)V

    .line 399
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 400
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->useSurfaceView(Landroid/content/Context;)V

    goto :goto_0

    .line 401
    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 402
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->useTextureView(Landroid/content/Context;)V

    .line 405
    :cond_1
    :goto_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {p1}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoView;->addView(Landroid/view/View;)V

    .line 407
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz p1, :cond_2

    .line 408
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    move-result-object p1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mSurfaceWrapper:Lorg/mozilla/gecko/SurfaceViewWrapper;

    invoke-virtual {v0}, Lorg/mozilla/gecko/SurfaceViewWrapper;->getView()Landroid/view/View;

    move-result-object v0

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;->setView(Landroid/view/View;)V

    .line 410
    :cond_2
    return-void
.end method

.method public shouldPinOnScreen()Z
    .locals 1

    .line 421
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 423
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView;->mDisplay:Lorg/mozilla/geckoview/GeckoView$Display;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView$Display;->shouldPinOnScreen()Z

    move-result v0

    return v0
.end method

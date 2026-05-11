.class final Lorg/mozilla/geckoview/GeckoEditable;
.super Lorg/mozilla/gecko/IGeckoEditableParent$Stub;
.source "GeckoEditable.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;
.implements Landroid/text/Editable;
.implements Lorg/mozilla/geckoview/SessionTextInput$EditableClient;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoEditable$Action;,
        Lorg/mozilla/geckoview/GeckoEditable$AsyncText;,
        Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;,
        Lorg/mozilla/geckoview/GeckoEditable$CompositionFlags;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final DISMISS_VKB_DELAY_MS:J = 0x64L

.field private static final IME_RANGE_BACKCOLOR:I = 0x4

.field private static final IME_RANGE_CARETPOSITION:I = 0x1

.field private static final IME_RANGE_CONVERTEDTEXT:I = 0x4

.field private static final IME_RANGE_FORECOLOR:I = 0x2

.field private static final IME_RANGE_LINECOLOR:I = 0x8

.field private static final IME_RANGE_LINE_DASHED:I = 0x3

.field private static final IME_RANGE_LINE_DOTTED:I = 0x2

.field private static final IME_RANGE_LINE_DOUBLE:I = 0x4

.field private static final IME_RANGE_LINE_NONE:I = 0x0

.field private static final IME_RANGE_LINE_SOLID:I = 0x1

.field private static final IME_RANGE_LINE_WAVY:I = 0x5

.field private static final IME_RANGE_RAWINPUT:I = 0x2

.field private static final IME_RANGE_SELECTEDCONVERTEDTEXT:I = 0x5

.field private static final IME_RANGE_SELECTEDRAWTEXT:I = 0x3

.field private static final IME_RANGE_UNDERLINE:I = 0x1

.field private static final LOGGING:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "GeckoEditable"

.field private static final MOZLOGTAG:Ljava/lang/String; = "IMEHandler"

.field private static final SEND_COMPOSITION_KEEP_CURRENT:I = 0x4

.field private static final SEND_COMPOSITION_NOTIFY_GECKO:I = 0x2

.field private static final SEND_COMPOSITION_USE_ENTIRE_TEXT:I = 0x1

.field private static final SONY_XPERIA_GAMEPAD_DEVICE_ID:I = 0x30003


# instance fields
.field private final mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lorg/mozilla/geckoview/GeckoEditable$Action;",
            ">;"
        }
    .end annotation
.end field

.field mDefaultChild:Lorg/mozilla/gecko/IGeckoEditableChild;

.field private mFilters:[Landroid/text/InputFilter;

.field mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

.field mFocusedToken:Landroid/os/IBinder;

.field private mHasCompositionOnBeginningBatchMode:Z

.field private mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

.field private mIMEActionHint:Ljava/lang/String;

.field private mIMEAutocapitalize:Ljava/lang/String;

.field private mIMEAutocorrect:Z

.field private mIMEFlags:I

.field private mIMEModeHint:Ljava/lang/String;

.field private mIMEState:I

.field private mIMETypeHint:Ljava/lang/String;

.field private mIcPostHandler:Landroid/os/Handler;

.field private mIcRunHandler:Landroid/os/Handler;

.field private mIgnoreSelectionChange:Z

.field mInBatchMode:Z

.field private volatile mIsNewICCreated:Z

.field private mKeyMap:Landroid/view/KeyCharacterMap;

.field private mLastTextChangeNewEnd:I

.field private mLastTextChangeOldEnd:I

.field private mLastTextChangeReplacedSelection:Z

.field private mLastTextChangeStart:I

.field mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

.field mNeedSync:Z

.field private mNeedUpdateComposition:Z

.field private final mProxy:Landroid/text/Editable;

.field final mSession:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession;",
            ">;"
        }
    .end annotation
.end field

.field final mSoftInputReentrancyGuard:Ljava/util/concurrent/atomic/AtomicInteger;

.field private mSuppressKeyUp:Z

.field private final mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;


# direct methods
.method static bridge synthetic -$$Nest$fgetmHideSoftInputTask(Lorg/mozilla/geckoview/GeckoEditable;)Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIMEState(Lorg/mozilla/geckoview/GeckoEditable;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIcRunHandler(Lorg/mozilla/geckoview/GeckoEditable;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsNewICCreated(Lorg/mozilla/geckoview/GeckoEditable;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIsNewICCreated:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmHideSoftInputTask(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;)V
    .locals 0

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIcRunHandler(Lorg/mozilla/geckoview/GeckoEditable;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsNewICCreated(Lorg/mozilla/geckoview/GeckoEditable;Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIsNewICCreated:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smisComposing(Landroid/text/Spanned;)Z
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoEditable;->isComposing(Landroid/text/Spanned;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 827
    invoke-direct {p0}, Lorg/mozilla/gecko/IGeckoEditableParent$Stub;-><init>()V

    .line 100
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHasCompositionOnBeginningBatchMode:Z

    .line 105
    iput v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 109
    const-string v1, ""

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMETypeHint:Ljava/lang/String;

    .line 110
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEModeHint:Ljava/lang/String;

    .line 111
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEActionHint:Ljava/lang/String;

    .line 112
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocapitalize:Ljava/lang/String;

    .line 113
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocorrect:Z

    .line 115
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIsNewICCreated:Z

    .line 120
    const v1, 0x7fffffff

    iput v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 121
    const/4 v1, -0x1

    iput v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 122
    iput v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 154
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mSoftInputReentrancyGuard:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 833
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mSession:Ljava/lang/ref/WeakReference;

    .line 834
    new-instance p1, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    const/4 v1, 0x0

    invoke-direct {p1, p0, v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/geckoview/GeckoEditable-IA;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 835
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 837
    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Class;

    const-class v1, Landroid/text/Editable;

    aput-object v1, p1, v0

    .line 838
    const-class v0, Landroid/text/Editable;

    .line 839
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {v0, p1, p0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/text/Editable;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    .line 841
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    .line 842
    return-void
.end method

.method private static areSonyXperiaGamepadKeysSwapped()Z
    .locals 5

    .line 1322
    nop

    .line 1323
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object v0

    .line 1325
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-eqz v0, :cond_1

    array-length v3, v0

    if-ge v2, v3, :cond_1

    .line 1326
    aget v3, v0, v2

    invoke-static {v3}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    move-result-object v3

    .line 1327
    if-eqz v3, :cond_0

    .line 1329
    const/16 v4, 0x17

    invoke-virtual {v3, v4}, Landroid/view/KeyCharacterMap;->getDisplayLabel(I)C

    move-result v3

    const/16 v4, 0x25cb

    if-ne v4, v3, :cond_0

    .line 1330
    nop

    .line 1331
    const/4 v1, 0x1

    goto :goto_1

    .line 1325
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1334
    :cond_1
    :goto_1
    return v1
.end method

.method private assertOnIcThread()V
    .locals 2

    .line 878
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    sget-object v1, Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;->THROW:Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;

    invoke-static {v0, v1}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnThread(Ljava/lang/Thread;Lorg/mozilla/gecko/util/ThreadUtils$AssertBehavior;)V

    .line 879
    return-void
.end method

.method private declared-synchronized binderCheckToken(Landroid/os/IBinder;Z)Z
    .locals 1

    monitor-enter p0

    .line 1626
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    if-eq v0, p1, :cond_1

    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    if-nez p1, :cond_0

    if-eqz p2, :cond_0

    goto :goto_0

    .line 1629
    :cond_0
    const-string p1, "GeckoEditable"

    const-string p2, "Invalid token"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1630
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 1627
    :cond_1
    :goto_0
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 1625
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private static checkEqualText(Landroid/text/Spanned;Landroid/text/Spanned;)Z
    .locals 9

    .line 482
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 483
    return v1

    .line 486
    :cond_0
    invoke-interface {p0}, Landroid/text/Spanned;->length()I

    move-result v0

    const-class v2, Ljava/lang/Object;

    invoke-interface {p0, v1, v0, v2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    .line 487
    invoke-interface {p1}, Landroid/text/Spanned;->length()I

    move-result v2

    const-class v3, Ljava/lang/Object;

    invoke-interface {p1, v1, v2, v3}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    .line 489
    array-length v3, v0

    array-length v4, v2

    if-eq v3, v4, :cond_1

    .line 490
    return v1

    .line 494
    :cond_1
    array-length v3, v0

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_6

    aget-object v5, v0, v4

    .line 495
    array-length v6, v2

    move v7, v1

    :goto_1
    if-ge v7, v6, :cond_5

    aget-object v8, v2, v7

    .line 496
    if-eq v5, v8, :cond_2

    .line 497
    nop

    .line 495
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 499
    :cond_2
    invoke-interface {p0, v5}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v6

    invoke-interface {p1, v8}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v7

    if-ne v6, v7, :cond_4

    .line 500
    invoke-interface {p0, v5}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v6

    invoke-interface {p1, v8}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v7

    if-ne v6, v7, :cond_4

    .line 501
    invoke-interface {p0, v5}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v5

    invoke-interface {p1, v8}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v6

    if-eq v5, v6, :cond_3

    goto :goto_2

    .line 494
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 502
    :cond_4
    :goto_2
    return v1

    .line 507
    :cond_5
    return v1

    .line 509
    :cond_6
    const/4 p0, 0x1

    return p0
.end method

.method static debugAppend(Ljava/lang/StringBuilder;Ljava/lang/Object;)Ljava/lang/StringBuilder;
    .locals 4

    .line 2441
    if-nez p1, :cond_0

    .line 2442
    const-string p1, "null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    .line 2443
    :cond_0
    instance-of v0, p1, Lorg/mozilla/geckoview/GeckoEditable;

    if-eqz v0, :cond_1

    .line 2444
    const-string p1, "GeckoEditable"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    .line 2445
    :cond_1
    instance-of v0, p1, Lorg/mozilla/gecko/GeckoEditableChild;

    if-eqz v0, :cond_2

    .line 2446
    const-string p1, "GeckoEditableChild"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    .line 2447
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/reflect/Proxy;->isProxyClass(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2448
    invoke-static {p1}, Ljava/lang/reflect/Proxy;->getInvocationHandler(Ljava/lang/Object;)Ljava/lang/reflect/InvocationHandler;

    move-result-object p1

    invoke-static {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->debugAppend(Ljava/lang/StringBuilder;Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto/16 :goto_2

    .line 2449
    :cond_3
    instance-of v0, p1, Ljava/lang/Character;

    if-eqz v0, :cond_4

    .line 2450
    const/16 v0, 0x27

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    check-cast p1, Ljava/lang/Character;

    invoke-virtual {p1}, Ljava/lang/Character;->charValue()C

    move-result p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoEditable;->getPrintableChar(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 2451
    :cond_4
    instance-of v0, p1, Ljava/lang/CharSequence;

    if-eqz v0, :cond_7

    .line 2452
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2453
    const/16 v0, 0x22

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2454
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_6

    .line 2455
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 2456
    const/16 v3, 0x20

    if-lt v2, v3, :cond_5

    const/16 v3, 0x7e

    if-gt v2, v3, :cond_5

    .line 2457
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 2459
    :cond_5
    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoEditable;->getPrintableChar(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2454
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2462
    :cond_6
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2463
    goto :goto_2

    :cond_7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2464
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2465
    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2466
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 2467
    const/16 v0, 0x5d

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 2469
    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 2471
    :goto_2
    return-object p0
.end method

.method private geckoActionReply(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    .locals 5

    .line 1535
    if-nez p1, :cond_0

    .line 1536
    const-string p1, "GeckoEditable"

    const-string v0, "Mismatched reply"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1537
    return-void

    .line 1544
    :cond_0
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 1619
    :pswitch_0
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mHandler:Landroid/os/Handler;

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->geckoSetIcHandler(Landroid/os/Handler;)V

    goto/16 :goto_0

    .line 1615
    :pswitch_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentRemoveSpan(Ljava/lang/Object;)V

    .line 1616
    goto/16 :goto_0

    .line 1593
    :pswitch_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Spanned;->length()I

    move-result v0

    .line 1594
    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    if-gt v1, v0, :cond_9

    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    if-gt v1, v0, :cond_9

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 1596
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    move-result-object v0

    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    invoke-static {v0, v1, v2}, Landroid/text/TextUtils;->substring(Ljava/lang/CharSequence;II)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 1597
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1601
    goto/16 :goto_0

    .line 1603
    :cond_1
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    sget-object v1, Landroid/text/Selection;->SELECTION_START:Ljava/lang/Object;

    if-eq v0, v1, :cond_2

    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    sget-object v1, Landroid/text/Selection;->SELECTION_END:Ljava/lang/Object;

    if-ne v0, v1, :cond_5

    :cond_2
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    if-ge v0, v1, :cond_3

    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    if-lt v0, v1, :cond_4

    :cond_3
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    if-le v0, v1, :cond_5

    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    if-le v0, v1, :cond_5

    .line 1609
    :cond_4
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    .line 1611
    :cond_5
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    iget p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    invoke-virtual {v0, v1, v2, v3, p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentSetSpan(Ljava/lang/Object;III)V

    .line 1612
    goto/16 :goto_0

    .line 1547
    :pswitch_3
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    move-result-object v0

    .line 1548
    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget-object v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    add-int/2addr v1, v2

    .line 1549
    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    iget v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    if-gt v2, v3, :cond_9

    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 1550
    invoke-interface {v0}, Landroid/text/Spanned;->length()I

    move-result v3

    if-gt v2, v3, :cond_9

    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    if-lt v2, v3, :cond_9

    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    if-le v1, v2, :cond_6

    .line 1554
    goto :goto_0

    .line 1557
    :cond_6
    iget-object v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    iget v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 1558
    invoke-static {v0, v2, v3, v4}, Landroid/text/TextUtils;->indexOf(Ljava/lang/CharSequence;Ljava/lang/CharSequence;II)I

    move-result v2

    .line 1560
    if-gez v2, :cond_7

    iget v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    if-eq v3, v4, :cond_7

    .line 1561
    iget v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 1562
    invoke-static {v0, v2, v1}, Landroid/text/TextUtils;->substring(Ljava/lang/CharSequence;II)Ljava/lang/String;

    move-result-object v1

    .line 1563
    iget-object v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    .line 1564
    if-ltz v2, :cond_7

    .line 1565
    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    add-int/2addr v2, v1

    .line 1568
    :cond_7
    if-gez v2, :cond_8

    .line 1570
    goto :goto_0

    .line 1573
    :cond_8
    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v1

    .line 1574
    invoke-static {v0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v0

    .line 1578
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    iget-object v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 1579
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    add-int/2addr v4, v2

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 1578
    invoke-virtual {v3, v2, v4, p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentReplace(IILjava/lang/CharSequence;)V

    .line 1581
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentSetSelection(II)V

    .line 1588
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    .line 1589
    nop

    .line 1622
    :cond_9
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private geckoIsSameText(IILjava/lang/CharSequence;)Z
    .locals 2

    .line 2259
    sub-int/2addr p2, p1

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 2260
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    move-result-object v0

    invoke-static {v0, p1, p3, v1, p2}, Landroid/text/TextUtils;->regionMatches(Ljava/lang/CharSequence;ILjava/lang/CharSequence;II)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 2259
    :goto_0
    return v1
.end method

.method private geckoSetIcHandler(Landroid/os/Handler;)V
    .locals 2

    .line 1516
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/geckoview/GeckoEditable$3;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/geckoview/GeckoEditable$3;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Landroid/os/Handler;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1530
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    .line 1531
    return-void
.end method

.method private static getCharKeyEvent(C)Landroid/view/KeyEvent;
    .locals 9

    .line 2736
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 2737
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$11;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x2

    move-wide v3, v1

    move v8, p0

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/geckoview/GeckoEditable$11;-><init>(JJIIIC)V

    return-object v0
.end method

.method private static getComposingEnd(Landroid/text/Spanned;)I
    .locals 6

    .line 2810
    nop

    .line 2811
    invoke-interface {p0}, Landroid/text/Spanned;->length()I

    move-result v0

    const-class v1, Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-interface {p0, v2, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    .line 2812
    array-length v1, v0

    const/4 v3, -0x1

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    .line 2813
    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v5

    and-int/lit16 v5, v5, 0x100

    if-eqz v5, :cond_0

    .line 2814
    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 2812
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2818
    :cond_1
    return v3
.end method

.method private static getComposingStart(Landroid/text/Spanned;)I
    .locals 6

    .line 2798
    nop

    .line 2799
    invoke-interface {p0}, Landroid/text/Spanned;->length()I

    move-result v0

    const-class v1, Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-interface {p0, v2, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    .line 2800
    array-length v1, v0

    const v3, 0x7fffffff

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    .line 2801
    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v5

    and-int/lit16 v5, v5, 0x100

    if-eqz v5, :cond_0

    .line 2802
    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 2800
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2806
    :cond_1
    return v3
.end method

.method static getConstantName(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 2420
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 2422
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2423
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 2426
    :cond_0
    goto :goto_1

    .line 2425
    :catch_0
    move-exception v2

    .line 2420
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2428
    :cond_1
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 883
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 884
    :catch_0
    move-exception p1

    .line 885
    return-object p3
.end method

.method private static getPrintableChar(C)Ljava/lang/String;
    .locals 1

    .line 2432
    const/16 v0, 0x20

    if-lt p0, v0, :cond_0

    const/16 v0, 0x7e

    if-gt p0, v0, :cond_0

    .line 2433
    invoke-static {p0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2434
    :cond_0
    const/16 v0, 0xa

    if-ne p0, v0, :cond_1

    .line 2435
    const-string/jumbo p0, "\u21b2"

    return-object p0

    .line 2437
    :cond_1
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "\\u%04x"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private icMaybeSendComposition(Ljava/lang/CharSequence;I)Z
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 919
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    and-int/lit8 v2, p2, 0x1

    const/4 v3, 0x0

    const/4 v6, 0x1

    if-eqz v2, :cond_0

    move v2, v6

    goto :goto_0

    :cond_0
    move v2, v3

    .line 920
    :goto_0
    and-int/lit8 v4, p2, 0x2

    if-eqz v4, :cond_1

    move v7, v6

    goto :goto_1

    :cond_1
    move v7, v3

    .line 921
    :goto_1
    and-int/lit8 v4, p2, 0x4

    if-eqz v4, :cond_2

    move v8, v6

    goto :goto_2

    :cond_2
    move v8, v3

    .line 922
    :goto_2
    nop

    .line 924
    if-nez v8, :cond_3

    .line 927
    iput-boolean v3, v0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 930
    :cond_3
    invoke-static {v1}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v4

    .line 931
    invoke-static {v1}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v5

    .line 933
    instance-of v9, v1, Landroid/text/Spanned;

    if-eqz v9, :cond_e

    .line 934
    check-cast v1, Landroid/text/Spanned;

    .line 935
    invoke-interface {v1}, Landroid/text/Spanned;->length()I

    move-result v9

    const-class v10, Ljava/lang/Object;

    invoke-interface {v1, v3, v9, v10}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v9

    .line 936
    nop

    .line 937
    if-eqz v2, :cond_4

    move v10, v3

    goto :goto_3

    :cond_4
    const v10, 0x7fffffff

    .line 938
    :goto_3
    if-eqz v2, :cond_5

    invoke-interface {v1}, Landroid/text/Spanned;->length()I

    move-result v11

    goto :goto_4

    :cond_5
    move v11, v3

    .line 942
    :goto_4
    array-length v12, v9

    move v13, v3

    move v14, v13

    :goto_5
    if-ge v13, v12, :cond_8

    aget-object v15, v9, v13

    .line 943
    move/from16 v16, v3

    invoke-interface {v1, v15}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v3

    and-int/lit16 v3, v3, 0x100

    if-nez v3, :cond_6

    .line 944
    goto :goto_6

    .line 946
    :cond_6
    nop

    .line 947
    if-eqz v2, :cond_7

    .line 948
    move v14, v6

    goto :goto_7

    .line 950
    :cond_7
    invoke-interface {v1, v15}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v10, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 951
    invoke-interface {v1, v15}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v10

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    move v14, v6

    move v11, v10

    move v10, v3

    .line 942
    :goto_6
    add-int/lit8 v13, v13, 0x1

    move/from16 v3, v16

    goto :goto_5

    :cond_8
    move/from16 v16, v3

    .line 954
    :goto_7
    if-eqz v2, :cond_a

    if-ltz v4, :cond_9

    if-gez v5, :cond_a

    .line 955
    :cond_9
    nop

    .line 956
    move v2, v11

    move v3, v2

    goto :goto_8

    .line 959
    :cond_a
    move v2, v4

    move v3, v5

    :goto_8
    if-eqz v14, :cond_d

    .line 960
    if-lt v2, v10, :cond_d

    if-le v3, v11, :cond_b

    goto :goto_9

    .line 980
    :cond_b
    move v4, v10

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoEditable;->icSendComposition(Landroid/text/Spanned;IIII)V

    .line 981
    if-eqz v7, :cond_c

    .line 982
    iget-object v1, v0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v1, v4, v5, v8}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeUpdateComposition(III)V

    .line 984
    :cond_c
    return v6

    .line 989
    :cond_d
    :goto_9
    move v4, v2

    move v5, v3

    goto :goto_a

    .line 933
    :cond_e
    move/from16 v16, v3

    .line 989
    :goto_a
    if-eqz v7, :cond_f

    .line 991
    iget-object v1, v0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v1, v4, v5, v8}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeUpdateComposition(III)V

    .line 997
    :cond_f
    return v16
.end method

.method private icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    .locals 5

    .line 628
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    packed-switch v0, :pswitch_data_0

    .line 649
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Action not processed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 640
    :pswitch_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v0

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    invoke-interface {v0, v1}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v0

    iput v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    .line 641
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->shadowRemoveSpan(Ljava/lang/Object;)V

    .line 642
    goto :goto_0

    .line 634
    :pswitch_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    iget-object v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    iget v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->shadowSetSpan(Ljava/lang/Object;III)V

    .line 637
    goto :goto_0

    .line 645
    :pswitch_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    iget-object v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->shadowReplace(IILjava/lang/CharSequence;)V

    .line 646
    goto :goto_0

    .line 631
    :pswitch_3
    nop

    .line 655
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    if-nez v0, :cond_0

    goto :goto_2

    .line 659
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 662
    :try_start_0
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->icPerformAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 667
    goto :goto_1

    .line 663
    :catch_0
    move-exception v0

    .line 664
    const-string v1, "GeckoEditable"

    const-string v2, "Remote call failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 666
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z

    .line 668
    :goto_1
    return-void

    .line 656
    :cond_1
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method private icPerformAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 671
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    const/4 v1, 0x6

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_0

    .line 773
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Action not processed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 709
    :pswitch_0
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    .line 710
    :goto_0
    iget p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    and-int/lit16 p1, p1, 0x200

    if-nez p1, :cond_1

    if-eqz v0, :cond_1

    move v2, v3

    .line 713
    :cond_1
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    or-int/2addr p1, v2

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 714
    if-eqz v2, :cond_3

    .line 715
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mInBatchMode:Z

    if-eqz p1, :cond_2

    if-eqz v0, :cond_2

    goto :goto_1

    .line 723
    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 724
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object p1

    .line 723
    invoke-direct {p0, p1, v1}, Lorg/mozilla/geckoview/GeckoEditable;->icMaybeSendComposition(Ljava/lang/CharSequence;I)Z

    .line 729
    :cond_3
    :goto_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeSynchronize()V

    .line 730
    goto/16 :goto_4

    .line 679
    :pswitch_1
    iget v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_4

    move v0, v3

    goto :goto_2

    :cond_4
    move v0, v2

    .line 680
    :goto_2
    iget v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanFlags:I

    and-int/lit16 v4, v4, 0x200

    if-nez v4, :cond_6

    if-nez v0, :cond_5

    iget-object v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    sget-object v5, Landroid/text/Selection;->SELECTION_START:Ljava/lang/Object;

    if-eq v4, v5, :cond_5

    iget-object v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSpanObject:Ljava/lang/Object;

    sget-object v5, Landroid/text/Selection;->SELECTION_END:Ljava/lang/Object;

    if-ne v4, v5, :cond_6

    :cond_5
    move v2, v3

    .line 686
    :cond_6
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v3

    iget v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v5, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    invoke-static {v3, v4, v5}, Landroid/text/TextUtils;->substring(Ljava/lang/CharSequence;II)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 688
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    or-int/2addr p1, v2

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 689
    if-eqz v2, :cond_8

    .line 690
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mInBatchMode:Z

    if-eqz p1, :cond_7

    if-eqz v0, :cond_7

    goto :goto_3

    .line 698
    :cond_7
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 699
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object p1

    .line 698
    invoke-direct {p0, p1, v1}, Lorg/mozilla/geckoview/GeckoEditable;->icMaybeSendComposition(Ljava/lang/CharSequence;I)Z

    .line 704
    :cond_8
    :goto_3
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeSynchronize()V

    .line 705
    goto :goto_4

    .line 735
    :pswitch_2
    iput-boolean v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    .line 739
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    invoke-direct {p0, v0, v3}, Lorg/mozilla/geckoview/GeckoEditable;->icMaybeSendComposition(Ljava/lang/CharSequence;I)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 740
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, v2, p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeReplaceText(IILjava/lang/String;)V

    .line 741
    goto :goto_4

    .line 745
    :cond_9
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->sendCharKeyEvents(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 752
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v0

    invoke-static {v0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v0

    .line 753
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v1

    .line 754
    iget v2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    .line 755
    iget v3, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    .line 761
    iget v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget v5, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mEnd:I

    if-ne v4, v5, :cond_a

    if-ne v0, v1, :cond_a

    iget v1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mStart:I

    iget-object v4, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    .line 763
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v0, v4

    if-ne v1, v0, :cond_a

    .line 766
    nop

    .line 767
    const/4 v2, -0x1

    move v3, v2

    .line 769
    :cond_a
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v2, v3, p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeReplaceText(IILjava/lang/String;)V

    .line 770
    goto :goto_4

    .line 674
    :pswitch_3
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeSynchronize()V

    .line 675
    nop

    .line 775
    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method private icRestartInput(IZ)V
    .locals 1

    .line 1915
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$6;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable$6;-><init>(Lorg/mozilla/geckoview/GeckoEditable;IZ)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1973
    return-void
.end method

.method private icSendComposition(Landroid/text/Spanned;IIII)V
    .locals 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1025
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    if-lt v3, v4, :cond_0

    if-gt v3, v5, :cond_0

    .line 1026
    iget-object v6, v0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    sub-int v7, v3, v4

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move v8, v7

    invoke-interface/range {v6 .. v15}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeAddCompositionRange(IIIIIZIII)V

    .line 1038
    :cond_0
    nop

    .line 1039
    new-instance v6, Landroid/text/TextPaint;

    invoke-direct {v6}, Landroid/text/TextPaint;-><init>()V

    .line 1040
    new-instance v7, Landroid/text/TextPaint;

    invoke-direct {v7}, Landroid/text/TextPaint;-><init>()V

    .line 1043
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setColor(I)V

    move v9, v4

    .line 1046
    :goto_0
    nop

    .line 1047
    nop

    .line 1048
    nop

    .line 1049
    nop

    .line 1050
    const-class v10, Ljava/lang/Object;

    invoke-interface {v1, v9, v5, v10}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v10

    .line 1052
    if-le v2, v9, :cond_1

    if-ge v2, v10, :cond_1

    .line 1053
    move v10, v2

    goto :goto_1

    .line 1054
    :cond_1
    if-le v3, v9, :cond_2

    if-ge v3, v10, :cond_2

    .line 1055
    move v10, v3

    .line 1057
    :cond_2
    :goto_1
    const-class v11, Landroid/text/style/CharacterStyle;

    invoke-interface {v1, v9, v10, v11}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [Landroid/text/style/CharacterStyle;

    .line 1069
    array-length v12, v11

    const/4 v13, 0x2

    if-nez v12, :cond_4

    .line 1071
    if-ne v2, v9, :cond_3

    if-ne v3, v10, :cond_3

    .line 1072
    const/4 v13, 0x3

    goto :goto_2

    .line 1073
    :cond_3
    nop

    :goto_2
    move/from16 v16, v8

    move/from16 v21, v16

    move/from16 v22, v21

    move/from16 v23, v22

    move/from16 v24, v23

    move/from16 v25, v24

    move/from16 v26, v25

    move/from16 v20, v13

    goto/16 :goto_8

    .line 1076
    :cond_4
    if-ne v2, v9, :cond_5

    if-ne v3, v10, :cond_5

    .line 1077
    const/4 v12, 0x5

    goto :goto_3

    .line 1078
    :cond_5
    const/4 v12, 0x4

    .line 1079
    :goto_3
    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 1080
    array-length v14, v11

    move v15, v8

    :goto_4
    if-ge v15, v14, :cond_6

    move/from16 v16, v8

    aget-object v8, v11, v15

    .line 1081
    invoke-virtual {v8, v6}, Landroid/text/style/CharacterStyle;->updateDrawState(Landroid/text/TextPaint;)V

    .line 1080
    add-int/lit8 v15, v15, 0x1

    move/from16 v8, v16

    goto :goto_4

    .line 1087
    :cond_6
    move/from16 v16, v8

    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x1d

    if-lt v8, v11, :cond_7

    .line 1088
    iget v8, v6, Landroid/text/TextPaint;->underlineColor:I

    .line 1089
    iget v11, v6, Landroid/text/TextPaint;->underlineThickness:F

    goto :goto_5

    .line 1092
    :cond_7
    const-string/jumbo v8, "underlineColor"

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-direct {v0, v6, v8, v11}, Lorg/mozilla/geckoview/GeckoEditable;->getField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 1093
    const/4 v11, 0x0

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    const-string/jumbo v14, "underlineThickness"

    invoke-direct {v0, v6, v14, v11}, Lorg/mozilla/geckoview/GeckoEditable;->getField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Float;

    invoke-virtual {v11}, Ljava/lang/Float;->floatValue()F

    move-result v11

    .line 1095
    :goto_5
    const/4 v14, 0x1

    if-eqz v8, :cond_a

    .line 1096
    nop

    .line 1097
    nop

    .line 1099
    const/high16 v15, 0x3f000000    # 0.5f

    cmpg-float v15, v11, v15

    const/16 v17, 0x9

    if-gtz v15, :cond_8

    .line 1100
    move/from16 v11, v16

    move/from16 v14, v17

    goto :goto_6

    .line 1102
    :cond_8
    nop

    .line 1103
    const/high16 v13, 0x40000000    # 2.0f

    cmpl-float v11, v11, v13

    if-ltz v11, :cond_9

    .line 1104
    move v11, v14

    move v13, v11

    move/from16 v14, v17

    goto :goto_6

    .line 1103
    :cond_9
    move v13, v14

    move/from16 v11, v16

    move/from16 v14, v17

    goto :goto_6

    .line 1107
    :cond_a
    invoke-virtual {v6}, Landroid/text/TextPaint;->isUnderlineText()Z

    move-result v8

    if-eqz v8, :cond_b

    .line 1108
    nop

    .line 1109
    move v13, v14

    move/from16 v8, v16

    move v11, v8

    goto :goto_6

    .line 1107
    :cond_b
    move/from16 v8, v16

    move v11, v8

    move v13, v11

    move v14, v13

    .line 1111
    :goto_6
    invoke-virtual {v6}, Landroid/text/TextPaint;->getColor()I

    move-result v15

    if-eqz v15, :cond_c

    .line 1112
    or-int/lit8 v14, v14, 0x2

    .line 1113
    invoke-virtual {v6}, Landroid/text/TextPaint;->getColor()I

    move-result v15

    goto :goto_7

    .line 1111
    :cond_c
    move/from16 v15, v16

    .line 1115
    :goto_7
    iget v1, v6, Landroid/text/TextPaint;->bgColor:I

    if-eqz v1, :cond_d

    .line 1116
    or-int/lit8 v14, v14, 0x4

    .line 1117
    iget v1, v6, Landroid/text/TextPaint;->bgColor:I

    move/from16 v25, v1

    move/from16 v26, v8

    move/from16 v23, v11

    move/from16 v20, v12

    move/from16 v22, v13

    move/from16 v21, v14

    move/from16 v24, v15

    goto :goto_8

    .line 1115
    :cond_d
    move/from16 v26, v8

    move/from16 v23, v11

    move/from16 v20, v12

    move/from16 v22, v13

    move/from16 v21, v14

    move/from16 v24, v15

    move/from16 v25, v16

    .line 1120
    :goto_8
    iget-object v1, v0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    sub-int v18, v9, v4

    sub-int v19, v10, v4

    move-object/from16 v17, v1

    invoke-interface/range {v17 .. v26}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeAddCompositionRange(IIIIIZIII)V

    .line 1130
    nop

    .line 1143
    if-lt v10, v5, :cond_e

    .line 1144
    return-void

    .line 1143
    :cond_e
    move-object/from16 v1, p1

    move v9, v10

    move/from16 v8, v16

    goto/16 :goto_0
.end method

.method private static isComposing(Landroid/text/Spanned;)Z
    .locals 5

    .line 2787
    invoke-interface {p0}, Landroid/text/Spanned;->length()I

    move-result v0

    const-class v1, Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-interface {p0, v2, v0, v1}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    .line 2788
    array-length v1, v0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 2789
    invoke-interface {p0, v4}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    move-result v4

    and-int/lit16 v4, v4, 0x100

    if-eqz v4, :cond_0

    .line 2790
    const/4 p0, 0x1

    return p0

    .line 2788
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2794
    :cond_1
    return v2
.end method

.method private static isSonyXperiaGamepadKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 1311
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result p0

    const v0, 0x30003

    if-ne p0, v0, :cond_1

    sget-object p0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 1312
    const-string v0, "Sony Ericsson"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1313
    const-string v0, "R800"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "R800i"

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 1311
    :goto_0
    return p0
.end method

.method private onIcThread()Z
    .locals 2

    .line 874
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private onKeyEvent(Lorg/mozilla/gecko/IGeckoEditableChild;Landroid/view/KeyEvent;IIZ)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 189
    move-object/from16 v13, p2

    invoke-virtual {v13}, Landroid/view/KeyEvent;->getMetaState()I

    move-result v0

    or-int v0, v0, p4

    .line 190
    const v1, -0x77033

    and-int/2addr v1, v0

    .line 193
    invoke-virtual {v13, v0}, Landroid/view/KeyEvent;->getUnicodeChar(I)I

    move-result v2

    .line 194
    invoke-virtual {v13, v1}, Landroid/view/KeyEvent;->getUnicodeChar(I)I

    move-result v3

    .line 196
    const/16 v4, 0x20

    if-lt v2, v4, :cond_0

    .line 197
    move v8, v2

    goto :goto_0

    .line 198
    :cond_0
    if-eq v1, v0, :cond_1

    move v8, v3

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    move v8, v5

    .line 199
    :goto_0
    invoke-static {v13}, Lorg/mozilla/geckoview/GeckoInputConnection;->isMediaKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v12

    .line 204
    if-lt v2, v4, :cond_2

    if-eq v2, v3, :cond_2

    .line 205
    move v5, v1

    goto :goto_1

    .line 206
    :cond_2
    move v5, v0

    .line 214
    :goto_1
    if-eqz p5, :cond_3

    or-int v0, v1, p4

    :cond_3
    move v4, v0

    .line 216
    nop

    .line 218
    invoke-virtual {v13}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    .line 219
    invoke-virtual {v13}, Landroid/view/KeyEvent;->getScanCode()I

    move-result v3

    .line 222
    invoke-virtual {v13}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v6

    .line 224
    invoke-virtual {v13}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v9

    .line 225
    invoke-virtual {v13}, Landroid/view/KeyEvent;->getFlags()I

    move-result v10

    .line 216
    move-object v0, p1

    move/from16 v1, p3

    move/from16 v11, p5

    invoke-interface/range {v0 .. v13}, Lorg/mozilla/gecko/IGeckoEditableChild;->onKeyEvent(IIIIIJIIIZZLandroid/view/KeyEvent;)V

    .line 229
    return-void
.end method

.method private processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z
    .locals 1

    .line 2756
    invoke-static {}, Landroid/view/KeyEvent;->getMaxKeyCode()I

    move-result v0

    if-gt p3, v0, :cond_1

    invoke-static {p3, p4}, Lorg/mozilla/geckoview/GeckoEditable;->shouldProcessKey(ILandroid/view/KeyEvent;)Z

    move-result p3

    if-nez p3, :cond_0

    goto :goto_0

    .line 2760
    :cond_0
    new-instance p3, Lorg/mozilla/geckoview/GeckoEditable$12;

    invoke-direct {p3, p0, p1, p2, p4}, Lorg/mozilla/geckoview/GeckoEditable$12;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Landroid/view/View;ILandroid/view/KeyEvent;)V

    invoke-virtual {p0, p3}, Lorg/mozilla/geckoview/GeckoEditable;->postToInputConnection(Ljava/lang/Runnable;)V

    .line 2767
    const/4 p1, 0x1

    return p1

    .line 2757
    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private sendCharKeyEvents(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 796
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_5

    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    instance-of v0, v0, Landroid/text/Spannable;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    check-cast v0, Landroid/text/Spannable;

    .line 798
    const/4 v2, -0x1

    const v3, 0x7fffffff

    const/4 v4, 0x0

    invoke-interface {v0, v2, v3, v4}, Landroid/text/Spannable;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v0

    if-ge v0, v3, :cond_0

    goto :goto_2

    .line 804
    :cond_0
    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mSequence:Ljava/lang/CharSequence;

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->synthesizeKeyEvents(Ljava/lang/CharSequence;)[Landroid/view/KeyEvent;

    move-result-object p1

    .line 805
    if-nez p1, :cond_1

    .line 806
    return-void

    .line 808
    :cond_1
    array-length v0, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_4

    aget-object v5, p1, v2

    .line 809
    invoke-virtual {v5}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v3

    invoke-static {v3}, Landroid/view/KeyEvent;->isModifierKey(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 810
    goto :goto_1

    .line 812
    :cond_2
    invoke-virtual {v5}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    if-ne v3, v1, :cond_3

    iget-boolean v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mSuppressKeyUp:Z

    if-eqz v3, :cond_3

    .line 813
    goto :goto_1

    .line 818
    :cond_3
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 821
    invoke-virtual {v5}, Landroid/view/KeyEvent;->getAction()I

    move-result v6

    .line 818
    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyEvent(Lorg/mozilla/gecko/IGeckoEditableChild;Landroid/view/KeyEvent;IIZ)V

    .line 808
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 825
    :cond_4
    return-void

    .line 802
    :cond_5
    :goto_2
    return-void
.end method

.method private sendKeyEvent(Landroid/view/KeyEvent;II)V
    .locals 9

    .line 1202
    const-string v7, "GeckoEditable"

    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-nez v0, :cond_1

    .line 1203
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mDefaultChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-nez v0, :cond_0

    .line 1204
    const-string v0, "Discarding key event"

    invoke-static {v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1205
    return-void

    .line 1208
    :cond_0
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mDefaultChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    const/4 v6, 0x0

    move-object v1, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyEvent(Lorg/mozilla/gecko/IGeckoEditableChild;Landroid/view/KeyEvent;IIZ)V

    .line 1209
    return-void

    .line 1217
    :cond_1
    const/4 v0, 0x1

    const/4 v8, 0x0

    if-nez p2, :cond_2

    move v2, v0

    goto :goto_0

    :cond_2
    move v2, v8

    .line 1218
    :goto_0
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/geckoview/GeckoEditable;->isComposing(Landroid/text/Spanned;)Z

    move-result v3

    if-eqz v3, :cond_5

    if-nez p2, :cond_5

    .line 1220
    invoke-virtual {p1}, Landroid/view/KeyEvent;->hasNoModifiers()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 1221
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v3

    invoke-static {v3}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v3

    .line 1222
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v4}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v4

    invoke-static {v4}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v4

    .line 1223
    if-ne v3, v4, :cond_5

    .line 1226
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v5

    packed-switch v5, :pswitch_data_0

    goto :goto_1

    .line 1238
    :pswitch_0
    iget-object v5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v5}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v5

    invoke-static {v5}, Lorg/mozilla/geckoview/GeckoEditable;->getComposingEnd(Landroid/text/Spanned;)I

    move-result v5

    if-le v5, v4, :cond_3

    .line 1239
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable;->getEditable()Landroid/text/Editable;

    move-result-object v2

    add-int/2addr v3, v0

    invoke-static {v2, v3, v3}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 1240
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 1241
    move v2, v8

    goto :goto_1

    .line 1242
    :cond_3
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Spanned;->length()I

    move-result v0

    if-ne v4, v0, :cond_5

    .line 1244
    move v2, v8

    goto :goto_1

    .line 1228
    :pswitch_1
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v4}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/geckoview/GeckoEditable;->getComposingStart(Landroid/text/Spanned;)I

    move-result v4

    if-ge v4, v3, :cond_4

    .line 1229
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable;->getEditable()Landroid/text/Editable;

    move-result-object v2

    sub-int/2addr v3, v0

    invoke-static {v2, v3, v3}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 1230
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    .line 1231
    move v2, v8

    goto :goto_1

    .line 1232
    :cond_4
    if-nez v3, :cond_5

    .line 1234
    move v2, v8

    .line 1252
    :cond_5
    :goto_1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    if-eqz v0, :cond_6

    .line 1253
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v0

    const/4 v3, 0x2

    invoke-direct {p0, v0, v3}, Lorg/mozilla/geckoview/GeckoEditable;->icMaybeSendComposition(Ljava/lang/CharSequence;I)Z

    .line 1256
    :cond_6
    if-eqz v2, :cond_7

    .line 1257
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v0}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeRequestCommit()V

    .line 1259
    :cond_7
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    const/4 v6, 0x0

    move-object v1, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyEvent(Lorg/mozilla/gecko/IGeckoEditableChild;Landroid/view/KeyEvent;IIZ)V

    .line 1260
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$Action;

    invoke-direct {v0, v8}, Lorg/mozilla/geckoview/GeckoEditable$Action;-><init>(I)V

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1263
    goto :goto_2

    .line 1261
    :catch_0
    move-exception v0

    .line 1262
    const-string v2, "Remote call failed"

    invoke-static {v7, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1264
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x15
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private setSuppressKeyUp(Z)V
    .locals 0

    .line 1441
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mSuppressKeyUp:Z

    .line 1442
    return-void
.end method

.method private static shouldProcessKey(ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 2771
    sparse-switch p0, :sswitch_data_0

    .line 2783
    const/4 p0, 0x1

    return p0

    .line 2781
    :sswitch_0
    const/4 p0, 0x0

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_0
        0x18 -> :sswitch_0
        0x19 -> :sswitch_0
        0x4f -> :sswitch_0
        0x52 -> :sswitch_0
        0x54 -> :sswitch_0
        0x7d -> :sswitch_0
        0xa4 -> :sswitch_0
    .end sparse-switch
.end method

.method private shouldSkipKeyListener(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1267
    iget p2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    const/4 v0, 0x1

    if-nez p2, :cond_0

    .line 1268
    return v0

    .line 1272
    :cond_0
    const/16 p2, 0x42

    if-eq p1, p2, :cond_4

    const/16 p2, 0xa0

    if-eq p1, p2, :cond_4

    const/16 p2, 0x3d

    if-ne p1, p2, :cond_1

    goto :goto_1

    .line 1279
    :cond_1
    const/16 p2, 0x43

    if-eq p1, p2, :cond_3

    const/16 p2, 0x70

    if-ne p1, p2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :cond_3
    :goto_0
    return v0

    .line 1275
    :cond_4
    :goto_1
    return v0
.end method

.method private synthesizeKeyEvents(Ljava/lang/CharSequence;)[Landroid/view/KeyEvent;
    .locals 2

    .line 779
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mKeyMap:Landroid/view/KeyCharacterMap;

    if-nez v1, :cond_0

    .line 780
    const/4 v1, -0x1

    invoke-static {v1}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mKeyMap:Landroid/view/KeyCharacterMap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 787
    :cond_0
    nop

    .line 788
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mKeyMap:Landroid/view/KeyCharacterMap;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/view/KeyCharacterMap;->getEvents([C)[Landroid/view/KeyEvent;

    move-result-object p1

    .line 789
    if-eqz p1, :cond_2

    array-length v1, p1

    if-nez v1, :cond_1

    goto :goto_0

    .line 792
    :cond_1
    return-object p1

    .line 790
    :cond_2
    :goto_0
    return-object v0

    .line 782
    :catch_0
    move-exception p1

    .line 786
    return-object v0
.end method

.method private translateKey(ILandroid/view/KeyEvent;)Landroid/view/KeyEvent;
    .locals 1

    .line 1338
    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoEditable;->isSonyXperiaGamepadKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1339
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/GeckoEditable;->translateSonyXperiaGamepadKeys(ILandroid/view/KeyEvent;)Landroid/view/KeyEvent;

    move-result-object p1

    return-object p1

    .line 1341
    :cond_0
    return-object p2
.end method

.method private static translateSonyXperiaGamepadKeys(ILandroid/view/KeyEvent;)Landroid/view/KeyEvent;
    .locals 3

    .line 1285
    invoke-static {}, Lorg/mozilla/geckoview/GeckoEditable;->areSonyXperiaGamepadKeysSwapped()Z

    move-result v0

    .line 1287
    nop

    .line 1290
    const/16 v1, 0x60

    const/16 v2, 0x61

    sparse-switch p0, :sswitch_data_0

    .line 1302
    return-object p1

    .line 1298
    :sswitch_0
    if-eqz v0, :cond_0

    move v1, v2

    .line 1299
    :cond_0
    goto :goto_1

    .line 1293
    :sswitch_1
    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    .line 1294
    :goto_0
    nop

    .line 1305
    :goto_1
    new-instance p0, Landroid/view/KeyEvent;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    invoke-direct {p0, p1, v1}, Landroid/view/KeyEvent;-><init>(II)V

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_1
        0x17 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public append(C)Landroid/text/Editable;
    .locals 7

    .line 2548
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v3

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/CharSequence;)Landroid/text/Editable;
    .locals 7

    .line 2538
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v3

    const/4 v5, 0x0

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v6

    move-object v1, p0

    move-object v4, p1

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public append(Ljava/lang/CharSequence;II)Landroid/text/Editable;
    .locals 7

    .line 2543
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v3

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    move v6, p3

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(C)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->append(C)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->append(Ljava/lang/CharSequence;)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->append(Ljava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public charAt(I)C
    .locals 1

    .line 2668
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "method must be called through mProxy"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public clear()V
    .locals 7

    .line 2603
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    const-string v4, ""

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    .line 2604
    return-void
.end method

.method public clearSpans()V
    .locals 2

    .line 2567
    const-string v0, "GeckoEditable"

    const-string v1, "selection cleared with clearSpans()"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2568
    const/4 v0, 0x0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable$Action;->newRemoveSpan(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoEditable$Action;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 2569
    return-void
.end method

.method public delete(II)Landroid/text/Editable;
    .locals 6

    .line 2608
    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v3, ""

    move-object v0, p0

    move v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public getChars(II[CI)V
    .locals 0

    .line 2633
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "method must be called through mProxy"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getEditable()Landroid/text/Editable;
    .locals 2

    .line 1346
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoEditable;->onIcThread()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1351
    return-object v1

    .line 1353
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    if-nez v0, :cond_1

    .line 1355
    return-object v1

    .line 1357
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    return-object v0
.end method

.method public getFilters()[Landroid/text/InputFilter;
    .locals 1

    .line 2555
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFilters:[Landroid/text/InputFilter;

    return-object v0
.end method

.method public getSpanEnd(Ljava/lang/Object;)I
    .locals 1

    .line 2640
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "method must be called through mProxy"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getSpanFlags(Ljava/lang/Object;)I
    .locals 1

    .line 2645
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "method must be called through mProxy"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getSpanStart(Ljava/lang/Object;)I
    .locals 1

    .line 2650
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "method must be called through mProxy"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getSpans(IILjava/lang/Class;)[Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(II",
            "Ljava/lang/Class<",
            "TT;>;)[TT;"
        }
    .end annotation

    .line 2655
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "method must be called through mProxy"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method icNotifyIME(Lorg/mozilla/gecko/IGeckoEditableChild;I)V
    .locals 5

    .line 1694
    const/4 v0, -0x1

    if-ne p2, v0, :cond_1

    .line 1695
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    if-eqz p1, :cond_0

    .line 1696
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable;->icSyncShadowText()V

    .line 1698
    :cond_0
    return-void

    .line 1701
    :cond_1
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    sparse-switch p2, :sswitch_data_0

    .line 1764
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid notifyIME type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1749
    :sswitch_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoEditable;->isComposing(Landroid/text/Spanned;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1751
    return-void

    .line 1754
    :cond_2
    const/4 p1, 0x2

    invoke-direct {p0, p1, v2}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 1757
    return-void

    .line 1729
    :sswitch_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-eqz p1, :cond_6

    .line 1730
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 1731
    invoke-direct {p0, v3, v3}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    goto :goto_0

    .line 1703
    :sswitch_2
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    if-eqz v4, :cond_3

    .line 1704
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    invoke-virtual {v4}, Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;->cancel()V

    .line 1705
    iput-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHideSoftInputTask:Lorg/mozilla/geckoview/GeckoEditable$HideSoftInputTask;

    .line 1707
    :cond_3
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-eqz v4, :cond_4

    .line 1709
    invoke-direct {p0, v3, v2}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 1713
    :cond_4
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 1714
    iput-boolean v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    .line 1715
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1, v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->syncShadowText(Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V

    .line 1720
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    if-nez p1, :cond_5

    .line 1721
    iput v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    goto :goto_0

    .line 1723
    :cond_5
    invoke-direct {p0, v2, v3}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 1726
    nop

    .line 1767
    :cond_6
    :goto_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    if-eqz p1, :cond_7

    .line 1768
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->notifyIME(I)V

    .line 1770
    :cond_7
    return-void

    .line 1737
    :sswitch_3
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    invoke-virtual {p0, v3, p1}, Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V

    .line 1738
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x2 -> :sswitch_3
        0x1 -> :sswitch_2
        0x2 -> :sswitch_1
        0x8 -> :sswitch_0
    .end sparse-switch
.end method

.method icNotifyIMEContext(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 4

    .line 1834
    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 1835
    const-string v1, "date"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1836
    const-string/jumbo v1, "time"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1837
    const-string v1, "month"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1838
    const-string/jumbo v1, "week"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1839
    const-string v1, "datetime-local"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    if-eqz p3, :cond_2

    .line 1840
    const-string v1, "none"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1841
    :cond_1
    move p1, v0

    goto :goto_0

    .line 1843
    :cond_2
    nop

    .line 1846
    :goto_0
    iget v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 1847
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 1848
    const-string v2, ""

    if-nez p2, :cond_3

    move-object v3, v2

    goto :goto_1

    :cond_3
    move-object v3, p2

    :goto_1
    iput-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMETypeHint:Ljava/lang/String;

    .line 1849
    if-nez p3, :cond_4

    move-object v3, v2

    goto :goto_2

    :cond_4
    move-object v3, p3

    :goto_2
    iput-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEModeHint:Ljava/lang/String;

    .line 1850
    if-nez p4, :cond_5

    move-object v3, v2

    goto :goto_3

    :cond_5
    move-object v3, p4

    :goto_3
    iput-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEActionHint:Ljava/lang/String;

    .line 1851
    if-nez p5, :cond_6

    move-object p5, v2

    :cond_6
    iput-object p5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocapitalize:Ljava/lang/String;

    .line 1852
    iput-boolean p6, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocorrect:Z

    .line 1853
    iput p7, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEFlags:I

    .line 1855
    iget-object p5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    if-eqz p5, :cond_7

    .line 1856
    move-object p5, p4

    move-object p4, p3

    move-object p3, p2

    move p2, p1

    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    move p6, p7

    invoke-interface/range {p1 .. p6}, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;->notifyIMEContext(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_4

    .line 1855
    :cond_7
    move p2, p1

    move p6, p7

    .line 1859
    :goto_4
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-nez p1, :cond_8

    .line 1861
    return-void

    .line 1864
    :cond_8
    and-int/lit8 p1, p6, 0x4

    const/4 p3, 0x2

    const/4 p4, 0x1

    if-eqz p1, :cond_c

    .line 1873
    if-eq v1, p4, :cond_9

    if-ne v1, p3, :cond_a

    :cond_9
    if-eqz p2, :cond_b

    :cond_a
    if-nez v1, :cond_c

    if-eq p2, p4, :cond_b

    if-ne p2, p3, :cond_c

    .line 1881
    :cond_b
    invoke-direct {p0, p3, p4}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 1884
    return-void

    .line 1888
    :cond_c
    if-nez p2, :cond_d

    .line 1892
    return-void

    .line 1899
    :cond_d
    const/4 p1, -0x1

    if-ne v1, p1, :cond_e

    .line 1900
    invoke-direct {p0, v0, p4}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    goto :goto_5

    .line 1902
    :cond_e
    if-eqz v1, :cond_f

    .line 1903
    invoke-direct {p0, p3, v0}, Lorg/mozilla/geckoview/GeckoEditable;->icRestartInput(IZ)V

    .line 1907
    :cond_f
    :goto_5
    return-void
.end method

.method icSyncShadowText()V
    .locals 2

    .line 1421
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    if-nez v0, :cond_0

    .line 1423
    return-void

    .line 1426
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mInBatchMode:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 1431
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    .line 1432
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mListener:Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->syncShadowText(Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V

    .line 1433
    return-void

    .line 1427
    :cond_2
    :goto_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    .line 1428
    return-void
.end method

.method public insert(ILjava/lang/CharSequence;)Landroid/text/Editable;
    .locals 6

    .line 2618
    const/4 v4, 0x0

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v5

    move v2, p1

    move-object v0, p0

    move v1, p1

    move-object v3, p2

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public insert(ILjava/lang/CharSequence;II)Landroid/text/Editable;
    .locals 6

    .line 2613
    move v2, p1

    move-object v0, p0

    move v1, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public insertImage([BLjava/lang/String;)V
    .locals 1

    .line 1503
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-nez v0, :cond_0

    .line 1504
    return-void

    .line 1508
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeInsertImage([BLjava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1511
    goto :goto_0

    .line 1509
    :catch_0
    move-exception p1

    .line 1510
    const-string p2, "GeckoEditable"

    const-string v0, "Remote call to insert image failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1512
    :goto_0
    return-void
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2478
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object p1

    .line 2483
    const-class v0, Landroid/text/Editable;

    if-eq p1, v0, :cond_1

    const-class v0, Ljava/lang/Appendable;

    if-eq p1, v0, :cond_1

    const-class v0, Landroid/text/Spannable;

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 2489
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object p1

    goto :goto_1

    .line 2487
    :cond_1
    :goto_0
    move-object p1, p0

    .line 2492
    :goto_1
    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 2511
    return-object p1
.end method

.method public length()I
    .locals 2

    .line 2673
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "method must be called through mProxy"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public nextSpanTransition(IILjava/lang/Class;)I
    .locals 0

    .line 2661
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "method must be called through mProxy"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public notifyIME(Lorg/mozilla/gecko/IGeckoEditableChild;I)V
    .locals 7

    .line 1647
    invoke-interface {p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    .line 1648
    const/4 v0, -0x3

    if-ne p2, v0, :cond_1

    .line 1649
    monitor-enter p0

    .line 1650
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    if-eq p1, v2, :cond_0

    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    invoke-interface {p1}, Landroid/os/IBinder;->pingBinder()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1652
    const-string p1, "GeckoEditable"

    const-string p2, "Already focused"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1653
    monitor-exit p0

    return-void

    .line 1655
    :cond_0
    iput-object v2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    .line 1656
    monitor-exit p0

    return-void

    .line 1657
    :catchall_0
    move-exception v0

    move-object p1, v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 1658
    :cond_1
    const/4 v0, -0x2

    if-ne p2, v0, :cond_2

    .line 1660
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnGeckoThread()V

    goto :goto_0

    .line 1661
    :cond_2
    const/4 v0, 0x0

    invoke-direct {p0, v2, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1662
    return-void

    .line 1665
    :cond_3
    :goto_0
    const/4 v0, 0x2

    if-ne p2, v0, :cond_4

    .line 1666
    monitor-enter p0

    .line 1667
    :try_start_1
    const-string v3, ""

    const v5, 0x7fffffff

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoEditable;->onTextChange(Landroid/os/IBinder;Ljava/lang/CharSequence;IIZ)V

    .line 1668
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 1669
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedToken:Landroid/os/IBinder;

    .line 1670
    monitor-exit p0

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object p1, v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p1

    .line 1671
    :cond_4
    const/4 v0, -0x1

    if-ne p2, v0, :cond_5

    .line 1672
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoEditable$Action;

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoEditable;->geckoActionReply(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 1673
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    .line 1675
    return-void

    .line 1679
    :cond_5
    :goto_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/geckoview/GeckoEditable$4;

    invoke-direct {v1, p0, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable$4;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/gecko/IGeckoEditableChild;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1686
    return-void
.end method

.method public notifyIMEContext(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 9

    .line 1804
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mDefaultChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v0}, Lorg/mozilla/gecko/IGeckoEditableChild;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    if-eq p1, v0, :cond_0

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1805
    return-void

    .line 1808
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$5;

    move-object v1, p0

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/geckoview/GeckoEditable$5;-><init>(Lorg/mozilla/geckoview/GeckoEditable;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1816
    return-void
.end method

.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)V
    .locals 22

    .line 1976
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEState:I

    .line 1977
    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMETypeHint:Ljava/lang/String;

    .line 1978
    iget-object v4, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEModeHint:Ljava/lang/String;

    .line 1979
    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEActionHint:Ljava/lang/String;

    .line 1980
    iget-object v6, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocapitalize:Ljava/lang/String;

    .line 1981
    iget-boolean v7, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEAutocorrect:Z

    .line 1982
    iget v8, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEFlags:I

    .line 1985
    const/4 v9, 0x1

    iput-boolean v9, v0, Lorg/mozilla/geckoview/GeckoEditable;->mIsNewICCreated:Z

    .line 1988
    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 1989
    const/4 v10, 0x0

    iput-object v10, v1, Landroid/view/inputmethod/EditorInfo;->actionLabel:Ljava/lang/CharSequence;

    .line 1991
    const-string v10, "none"

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const/4 v12, 0x0

    if-eqz v11, :cond_0

    .line 1993
    iput v12, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 1994
    invoke-virtual {v0, v9, v12}, Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V

    .line 1995
    return-void

    .line 1998
    :cond_0
    if-nez v2, :cond_1

    .line 1999
    iput v12, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 2000
    invoke-virtual {v0, v12, v2}, Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V

    .line 2001
    return-void

    .line 2007
    :cond_1
    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 2008
    const/4 v15, 0x3

    move/from16 v16, v12

    const/4 v12, 0x2

    if-eq v2, v12, :cond_e

    .line 2009
    const-string v9, "password"

    invoke-virtual {v9, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    const/16 v18, 0x20

    const/16 v19, 0x10

    goto/16 :goto_2

    .line 2011
    :cond_2
    const-string/jumbo v9, "url"

    invoke-virtual {v3, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v18

    if-nez v18, :cond_d

    const/16 v18, 0x20

    const-string v14, "mozAwesomebar"

    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_3

    const/16 v19, 0x10

    goto/16 :goto_1

    .line 2013
    :cond_3
    const-string v14, "email"

    invoke-virtual {v3, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v19

    if-eqz v19, :cond_4

    .line 2014
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit8 v9, v9, 0x20

    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    const/16 v19, 0x10

    goto/16 :goto_3

    .line 2015
    :cond_4
    const/16 v19, 0x10

    const-string/jumbo v11, "tel"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v20

    if-eqz v20, :cond_5

    .line 2016
    iput v15, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto/16 :goto_3

    .line 2017
    :cond_5
    const-string v13, "number"

    invoke-virtual {v3, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    const/16 v12, 0x2002

    if-nez v13, :cond_c

    const-string v13, "range"

    invoke-virtual {v3, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_6

    goto :goto_0

    .line 2024
    :cond_6
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 2025
    iput v15, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto :goto_3

    .line 2026
    :cond_7
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 2027
    const/16 v9, 0x11

    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto :goto_3

    .line 2028
    :cond_8
    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 2029
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit8 v9, v9, 0x20

    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto :goto_3

    .line 2030
    :cond_9
    const-string v9, "numeric"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_a

    .line 2031
    const/4 v9, 0x2

    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto :goto_3

    .line 2032
    :cond_a
    const-string v9, "decimal"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b

    .line 2033
    iput v12, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto :goto_3

    .line 2036
    :cond_b
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const v11, 0x400a0

    or-int/2addr v9, v11

    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto :goto_3

    .line 2018
    :cond_c
    :goto_0
    iput v12, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto :goto_3

    .line 2011
    :cond_d
    const/16 v18, 0x20

    const/16 v19, 0x10

    .line 2012
    :goto_1
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit8 v9, v9, 0x10

    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    goto :goto_3

    .line 2008
    :cond_e
    const/16 v18, 0x20

    const/16 v19, 0x10

    .line 2010
    :goto_2
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/16 v11, 0x80

    or-int/2addr v9, v11

    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 2043
    :goto_3
    iget v9, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/lit16 v9, v9, 0xff0

    .line 2044
    if-eq v9, v11, :cond_f

    move/from16 v11, v19

    if-eq v9, v11, :cond_f

    move/from16 v11, v18

    if-ne v9, v11, :cond_10

    .line 2047
    :cond_f
    move/from16 v7, v16

    .line 2050
    :cond_10
    if-eqz v7, :cond_11

    iget v7, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/lit8 v7, v7, 0xf

    const/4 v9, 0x1

    if-ne v7, v9, :cond_11

    .line 2052
    iget v7, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const v9, 0x8000

    or-int/2addr v7, v9

    iput v7, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 2055
    :cond_11
    const-string v7, "characters"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_12

    .line 2056
    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit16 v4, v4, 0x1000

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_4

    .line 2057
    :cond_12
    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_13

    goto :goto_4

    .line 2059
    :cond_13
    const-string v7, "sentences"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_14

    .line 2060
    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit16 v4, v4, 0x4000

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_4

    .line 2061
    :cond_14
    const-string/jumbo v7, "words"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_15

    .line 2062
    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit16 v4, v4, 0x2000

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    goto :goto_4

    .line 2063
    :cond_15
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_16

    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    const/high16 v6, 0x40000

    and-int/2addr v4, v6

    if-eqz v4, :cond_16

    .line 2065
    const-string/jumbo v4, "text"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_16

    .line 2068
    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    or-int/lit16 v4, v4, 0x4000

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 2071
    :cond_16
    :goto_4
    const-string v4, "enter"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    .line 2072
    const/4 v9, 0x1

    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_6

    .line 2073
    :cond_17
    const-string v4, "go"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_18

    .line 2074
    const/4 v9, 0x2

    iput v9, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_6

    .line 2075
    :cond_18
    const-string v4, "done"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    .line 2076
    const/4 v4, 0x6

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_6

    .line 2077
    :cond_19
    const-string v4, "next"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, 0x5

    if-eqz v4, :cond_1a

    .line 2078
    iput v6, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_6

    .line 2079
    :cond_1a
    const-string v4, "previous"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b

    .line 2080
    const/4 v4, 0x7

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_6

    .line 2081
    :cond_1b
    const-string v4, "search"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1f

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1c

    goto :goto_5

    .line 2083
    :cond_1c
    const-string v4, "send"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1d

    .line 2084
    const/4 v4, 0x4

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_6

    .line 2085
    :cond_1d
    const-string v4, "maybenext"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1e

    .line 2087
    iput v6, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    goto :goto_6

    .line 2088
    :cond_1e
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_20

    .line 2090
    iput-object v5, v1, Landroid/view/inputmethod/EditorInfo;->actionLabel:Ljava/lang/CharSequence;

    goto :goto_6

    .line 2082
    :cond_1f
    :goto_5
    iput v15, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 2093
    :cond_20
    :goto_6
    const/16 v17, 0x1

    and-int/lit8 v4, v8, 0x1

    if-eqz v4, :cond_21

    .line 2094
    iget v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    const/high16 v5, 0x1000000

    or-int/2addr v4, v5

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 2097
    :cond_21
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_22

    .line 2099
    new-array v3, v15, [Ljava/lang/String;

    const-string v4, "image/gif"

    aput-object v4, v3, v16

    const-string v4, "image/jpeg"

    const/16 v17, 0x1

    aput-object v4, v3, v17

    const-string v4, "image/png"

    const/16 v21, 0x2

    aput-object v4, v3, v21

    iput-object v3, v1, Landroid/view/inputmethod/EditorInfo;->contentMimeTypes:[Ljava/lang/String;

    .line 2102
    :cond_22
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1e

    if-lt v3, v4, :cond_23

    .line 2103
    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    move-result-object v3

    .line 2104
    invoke-static {v3}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result v4

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->initialSelStart:I

    .line 2105
    invoke-static {v3}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result v4

    iput v4, v1, Landroid/view/inputmethod/EditorInfo;->initialSelEnd:I

    .line 2106
    invoke-virtual {v1, v3}, Landroid/view/inputmethod/EditorInfo;->setInitialSurroundingText(Ljava/lang/CharSequence;)V

    .line 2109
    :cond_23
    move/from16 v1, v16

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoEditable;->toggleSoftInput(ZI)V

    .line 2110
    return-void
.end method

.method public onDefaultKeyEvent(Landroid/os/IBinder;Landroid/view/KeyEvent;)V
    .locals 1

    .line 2377
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2378
    return-void

    .line 2381
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$9;

    invoke-direct {v0, p0, p2}, Lorg/mozilla/geckoview/GeckoEditable$9;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Landroid/view/KeyEvent;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2391
    return-void
.end method

.method public onKeyDown(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 2693
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyLongPress(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 2731
    const/4 p1, 0x0

    return p1
.end method

.method public onKeyMultiple(Landroid/view/View;IILandroid/view/KeyEvent;)Z
    .locals 4

    .line 2706
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p2, :cond_3

    .line 2708
    invoke-virtual {p4}, Landroid/view/KeyEvent;->getCharacters()Ljava/lang/String;

    move-result-object p2

    .line 2709
    move p3, v1

    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p4

    if-ge p3, p4, :cond_2

    .line 2710
    invoke-virtual {p2, p3}, Ljava/lang/String;->charAt(I)C

    move-result p4

    invoke-static {p4}, Lorg/mozilla/geckoview/GeckoEditable;->getCharKeyEvent(C)Landroid/view/KeyEvent;

    move-result-object p4

    .line 2711
    invoke-direct {p0, p1, v1, v1, p4}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2712
    invoke-direct {p0, p1, v0, v1, p4}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    move-result p4

    if-nez p4, :cond_0

    goto :goto_1

    .line 2709
    :cond_0
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 2713
    :cond_1
    :goto_1
    return v1

    .line 2716
    :cond_2
    return v0

    .line 2719
    :cond_3
    move v2, v1

    :goto_2
    if-ge v2, p3, :cond_6

    .line 2720
    invoke-direct {p0, p1, v1, p2, p4}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 2721
    invoke-direct {p0, p1, v0, p2, p4}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_3

    .line 2719
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 2722
    :cond_5
    :goto_3
    return v1

    .line 2726
    :cond_6
    return v0
.end method

.method public onKeyPreIme(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 2688
    const/4 p1, 0x0

    return p1
.end method

.method public onKeyUp(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 2698
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->processKey(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onSelectionChange(Landroid/os/IBinder;IIZ)V
    .locals 1

    .line 2218
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2219
    return-void

    .line 2222
    :cond_0
    if-eq p2, p3, :cond_1

    if-nez p4, :cond_1

    .line 2225
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    .line 2228
    :cond_1
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    if-eqz p1, :cond_2

    .line 2229
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    goto :goto_0

    .line 2231
    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentSetSelection(II)V

    .line 2236
    :goto_0
    const p1, 0x7fffffff

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 2237
    const/4 p1, -0x1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 2238
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 2239
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    .line 2241
    if-eqz p4, :cond_3

    .line 2244
    return-void

    .line 2249
    :cond_3
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    new-instance p2, Lorg/mozilla/geckoview/GeckoEditable$8;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/GeckoEditable$8;-><init>(Lorg/mozilla/geckoview/GeckoEditable;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2256
    return-void
.end method

.method public onTextChange(Landroid/os/IBinder;Ljava/lang/CharSequence;IIZ)V
    .locals 5

    .line 2282
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2283
    return-void

    .line 2286
    :cond_0
    const p1, 0x3fffffff    # 1.9999999f

    if-lt p4, p1, :cond_1

    .line 2290
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 2293
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Spanned;->length()I

    move-result p1

    .line 2294
    if-le p4, p1, :cond_2

    move v1, p1

    goto :goto_0

    :cond_2
    move v1, p4

    .line 2295
    :goto_0
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    add-int/2addr v2, p3

    .line 2297
    const-string v3, ""

    if-nez p3, :cond_3

    if-le p4, p1, :cond_3

    if-nez p5, :cond_3

    .line 2301
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p3, v0, p1, v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentReplace(IILjava/lang/CharSequence;)V

    .line 2302
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1, v0, v0, p2}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentReplace(IILjava/lang/CharSequence;)V

    .line 2305
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    .line 2307
    const p1, 0x7fffffff

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 2308
    const/4 p1, -0x1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 2309
    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 2310
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    goto/16 :goto_1

    .line 2312
    :cond_3
    invoke-direct {p0, p3, v1, p2}, Lorg/mozilla/geckoview/GeckoEditable;->geckoIsSameText(IILjava/lang/CharSequence;)Z

    move-result p1

    const/4 p4, 0x1

    if-nez p1, :cond_7

    .line 2313
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getCurrentText()Landroid/text/Spanned;

    move-result-object p1

    .line 2314
    invoke-static {p1}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    move-result p5

    .line 2315
    invoke-static {p1}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    move-result p1

    .line 2320
    iget-boolean v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    if-lt p5, p3, :cond_4

    if-le p5, v1, :cond_5

    :cond_4
    if-lt p1, p3, :cond_6

    if-gt p1, v1, :cond_6

    :cond_5
    move v0, p4

    :cond_6
    or-int p1, v4, v0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeReplacedSelection:Z

    .line 2325
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1, p3, v1, v3}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentReplace(IILjava/lang/CharSequence;)V

    .line 2326
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {p1, p3, p3, p2}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->currentReplace(IILjava/lang/CharSequence;)V

    .line 2328
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 2329
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 2330
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 2332
    goto :goto_1

    .line 2336
    :cond_7
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mActions:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->peek()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoEditable$Action;

    .line 2337
    iget-boolean p2, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    if-nez p2, :cond_8

    if-eqz p1, :cond_9

    iget p2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    if-eq p2, p4, :cond_8

    iget p2, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    const/4 p5, 0x2

    if-eq p2, p5, :cond_8

    iget p1, p1, Lorg/mozilla/geckoview/GeckoEditable$Action;->mType:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_9

    :cond_8
    move v0, p4

    :cond_9
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIgnoreSelectionChange:Z

    .line 2344
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeStart:I

    .line 2345
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeOldEnd:I

    .line 2346
    iget p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mLastTextChangeNewEnd:I

    .line 2351
    :goto_1
    return-void
.end method

.method public postToInputConnection(Ljava/lang/Runnable;)V
    .locals 1

    .line 1487
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1488
    return-void
.end method

.method public removeSpan(Ljava/lang/Object;)V
    .locals 2

    .line 2518
    if-nez p1, :cond_0

    .line 2519
    return-void

    .line 2522
    :cond_0
    sget-object v0, Landroid/text/Selection;->SELECTION_START:Ljava/lang/Object;

    if-eq p1, v0, :cond_1

    sget-object v0, Landroid/text/Selection;->SELECTION_END:Ljava/lang/Object;

    if-ne p1, v0, :cond_2

    .line 2523
    :cond_1
    const-string v0, "GeckoEditable"

    const-string v1, "selection removed with removeSpan()"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2526
    :cond_2
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoEditable$Action;->newRemoveSpan(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoEditable$Action;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 2527
    return-void
.end method

.method public replace(IILjava/lang/CharSequence;)Landroid/text/Editable;
    .locals 6

    .line 2623
    const/4 v4, 0x0

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v5

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoEditable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;

    move-result-object p1

    return-object p1
.end method

.method public replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;
    .locals 7

    .line 2574
    nop

    .line 2575
    if-ltz p4, :cond_6

    if-gt p4, p5, :cond_6

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-gt p5, v0, :cond_6

    .line 2581
    if-nez p4, :cond_1

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-eq p5, v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p4, p3

    goto :goto_1

    .line 2582
    :cond_1
    :goto_0
    invoke-interface {p3, p4, p5}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p4

    .line 2584
    :goto_1
    iget-object p5, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFilters:[Landroid/text/InputFilter;

    if-eqz p5, :cond_4

    .line 2586
    const/4 p5, 0x0

    move-object v1, p4

    :goto_2
    iget-object p4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFilters:[Landroid/text/InputFilter;

    array-length p4, p4

    if-ge p5, p4, :cond_3

    .line 2587
    iget-object p4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFilters:[Landroid/text/InputFilter;

    aget-object v0, p4, p5

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    const/4 v2, 0x0

    move v5, p1

    move v6, p2

    invoke-interface/range {v0 .. v6}, Landroid/text/InputFilter;->filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;

    move-result-object p1

    .line 2588
    if-eqz p1, :cond_2

    .line 2589
    move-object v1, p1

    .line 2586
    :cond_2
    add-int/lit8 p5, p5, 0x1

    move p1, v5

    move p2, v6

    goto :goto_2

    :cond_3
    move v5, p1

    move v6, p2

    move-object p4, v1

    goto :goto_3

    .line 2584
    :cond_4
    move v5, p1

    move v6, p2

    .line 2593
    :goto_3
    if-ne p4, p3, :cond_5

    .line 2595
    new-instance p4, Landroid/text/SpannableString;

    invoke-direct {p4, p3}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 2597
    :cond_5
    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p4, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable$Action;->newReplaceText(Ljava/lang/CharSequence;II)Lorg/mozilla/geckoview/GeckoEditable$Action;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 2598
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    return-object p1

    .line 2576
    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "invalid replace offsets: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " to "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", length: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 2578
    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2576
    const-string p2, "GeckoEditable"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2579
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "invalid replace offsets"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public requestCursorUpdates(I)V
    .locals 2

    .line 1493
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-eqz v0, :cond_0

    .line 1494
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeRequestCursorUpdates(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1498
    :cond_0
    goto :goto_0

    .line 1496
    :catch_0
    move-exception p1

    .line 1497
    const-string v0, "GeckoEditable"

    const-string v1, "Remote call failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1499
    :goto_0
    return-void
.end method

.method public sendKeyEvent(Landroid/view/View;ILandroid/view/KeyEvent;)V
    .locals 5

    .line 1149
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mProxy:Landroid/text/Editable;

    .line 1150
    invoke-static {}, Landroid/text/method/TextKeyListener;->getInstance()Landroid/text/method/TextKeyListener;

    move-result-object v1

    .line 1151
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-direct {p0, v2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->translateKey(ILandroid/view/KeyEvent;)Landroid/view/KeyEvent;

    move-result-object p3

    .line 1154
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->isOnUiThread()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1155
    :goto_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    .line 1158
    invoke-direct {p0, v2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->shouldSkipKeyListener(ILandroid/view/KeyEvent;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 1159
    move p1, v4

    goto :goto_1

    .line 1160
    :cond_1
    const/4 v3, 0x1

    if-nez p2, :cond_2

    .line 1161
    invoke-direct {p0, v3}, Lorg/mozilla/geckoview/GeckoEditable;->setSuppressKeyUp(Z)V

    .line 1162
    invoke-interface {v1, p1, v0, v2, p3}, Landroid/text/method/KeyListener;->onKeyDown(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z

    move-result p1

    goto :goto_1

    .line 1163
    :cond_2
    if-ne p2, v3, :cond_3

    .line 1164
    invoke-interface {v1, p1, v0, v2, p3}, Landroid/text/method/KeyListener;->onKeyUp(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z

    move-result p1

    goto :goto_1

    .line 1166
    :cond_3
    invoke-interface {v1, p1, v0, p3}, Landroid/text/method/KeyListener;->onKeyOther(Landroid/view/View;Landroid/text/Editable;Landroid/view/KeyEvent;)Z

    move-result p1

    .line 1169
    :goto_1
    if-nez p1, :cond_4

    .line 1170
    invoke-static {v0}, Landroid/text/method/TextKeyListener;->getMetaState(Ljava/lang/CharSequence;)I

    move-result v1

    invoke-direct {p0, p3, p2, v1}, Lorg/mozilla/geckoview/GeckoEditable;->sendKeyEvent(Landroid/view/KeyEvent;II)V

    .line 1173
    :cond_4
    if-nez p2, :cond_6

    .line 1174
    if-nez p1, :cond_5

    .line 1178
    invoke-static {v0}, Landroid/text/method/TextKeyListener;->adjustMetaAfterKeypress(Landroid/text/Spannable;)V

    .line 1180
    :cond_5
    invoke-direct {p0, v4}, Lorg/mozilla/geckoview/GeckoEditable;->setSuppressKeyUp(Z)V

    .line 1182
    :cond_6
    return-void
.end method

.method public setBatchMode(Z)V
    .locals 4

    .line 1362
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoEditable;->onIcThread()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1367
    return-void

    .line 1370
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mInBatchMode:Z

    const-string v1, "Remote call failed"

    const-string v2, "GeckoEditable"

    if-eq v0, p1, :cond_4

    .line 1371
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mInBatchMode:Z

    .line 1373
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable;->isComposing(Landroid/text/Spanned;)Z

    move-result v0

    .line 1375
    if-eqz p1, :cond_1

    .line 1376
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHasCompositionOnBeginningBatchMode:Z

    goto :goto_0

    .line 1380
    :cond_1
    iget-boolean v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedUpdateComposition:Z

    if-eqz v3, :cond_4

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-eqz v3, :cond_4

    .line 1382
    :try_start_0
    iget-boolean v3, p0, Lorg/mozilla/geckoview/GeckoEditable;->mHasCompositionOnBeginningBatchMode:Z

    if-nez v3, :cond_2

    if-eqz v0, :cond_3

    .line 1383
    :cond_2
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mText:Lorg/mozilla/geckoview/GeckoEditable$AsyncText;

    .line 1384
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoEditable$AsyncText;->getShadowText()Landroid/text/Spanned;

    move-result-object v0

    .line 1383
    const/4 v3, 0x6

    invoke-direct {p0, v0, v3}, Lorg/mozilla/geckoview/GeckoEditable;->icMaybeSendComposition(Ljava/lang/CharSequence;I)Z

    .line 1387
    :cond_3
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v0}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeSynchronize()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1390
    goto :goto_0

    .line 1388
    :catch_0
    move-exception v0

    .line 1389
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1395
    :cond_4
    :goto_0
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mInBatchMode:Z

    .line 1397
    if-nez p1, :cond_5

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    if-eqz v0, :cond_5

    .line 1404
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable;->getEditable()Landroid/text/Editable;

    move-result-object v0

    .line 1405
    if-eqz v0, :cond_5

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoEditable;->isComposing(Landroid/text/Spanned;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 1407
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFocusedChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    invoke-interface {v0}, Lorg/mozilla/gecko/IGeckoEditableChild;->onImeRequestCommit()V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1410
    goto :goto_1

    .line 1408
    :catch_1
    move-exception v0

    .line 1409
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1415
    :cond_5
    :goto_1
    if-nez p1, :cond_6

    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mNeedSync:Z

    if-eqz p1, :cond_6

    .line 1416
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoEditable;->icSyncShadowText()V

    .line 1418
    :cond_6
    return-void
.end method

.method public setDefaultChild(Lorg/mozilla/gecko/IGeckoEditableChild;)V
    .locals 0

    .line 850
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mDefaultChild:Lorg/mozilla/gecko/IGeckoEditableChild;

    .line 851
    return-void
.end method

.method public setFilters([Landroid/text/InputFilter;)V
    .locals 0

    .line 2560
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mFilters:[Landroid/text/InputFilter;

    .line 2561
    return-void
.end method

.method public setInputConnectionHandler(Landroid/os/Handler;)Landroid/os/Handler;
    .locals 1

    .line 1446
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    if-ne p1, v0, :cond_0

    .line 1447
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcRunHandler:Landroid/os/Handler;

    return-object p1

    .line 1466
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$2;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoEditable$2;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Landroid/os/Handler;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1481
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoEditable$Action;->newSetHandler(Landroid/os/Handler;)Lorg/mozilla/geckoview/GeckoEditable$Action;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 1482
    return-object p1
.end method

.method public setListener(Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V
    .locals 2

    .line 860
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    new-instance v1, Lorg/mozilla/geckoview/GeckoEditable$1;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/geckoview/GeckoEditable$1;-><init>(Lorg/mozilla/geckoview/GeckoEditable;Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 871
    return-void
.end method

.method public setSpan(Ljava/lang/Object;III)V
    .locals 0

    .line 2531
    invoke-static {p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoEditable$Action;->newSetSpan(Ljava/lang/Object;III)Lorg/mozilla/geckoview/GeckoEditable$Action;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->icOfferAction(Lorg/mozilla/geckoview/GeckoEditable$Action;)V

    .line 2532
    return-void
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .locals 0

    .line 2678
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "method must be called through mProxy"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 2683
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "method must be called through mProxy"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method toggleSoftInput(ZI)V
    .locals 2

    .line 2123
    iget v0, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIMEFlags:I

    .line 2135
    new-instance v1, Lorg/mozilla/geckoview/GeckoEditable$7;

    invoke-direct {v1, p0, v0, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable$7;-><init>(Lorg/mozilla/geckoview/GeckoEditable;IZI)V

    invoke-static {v1}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2201
    return-void
.end method

.method public updateCompositionRects(Landroid/os/IBinder;[Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 1

    .line 2401
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->binderCheckToken(Landroid/os/IBinder;Z)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2402
    return-void

    .line 2405
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoEditable;->mIcPostHandler:Landroid/os/Handler;

    new-instance v0, Lorg/mozilla/geckoview/GeckoEditable$10;

    invoke-direct {v0, p0, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable$10;-><init>(Lorg/mozilla/geckoview/GeckoEditable;[Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2415
    return-void
.end method

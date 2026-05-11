.class public final Lorg/mozilla/geckoview/SessionTextInput;
.super Ljava/lang/Object;
.source "SessionTextInput.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;,
        Lorg/mozilla/geckoview/SessionTextInput$EditableClient;,
        Lorg/mozilla/geckoview/SessionTextInput$EditableListener;,
        Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field static final LOGTAG:Ljava/lang/String; = "GeckoSessionTextInput"


# instance fields
.field private mDelegate:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

.field private final mEditable:Lorg/mozilla/geckoview/GeckoEditable;

.field private mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

.field private final mQueue:Lorg/mozilla/gecko/NativeQueue;

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/NativeQueue;)V
    .locals 0

    .line 267
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 268
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionTextInput;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 269
    iput-object p2, p0, Lorg/mozilla/geckoview/SessionTextInput;->mQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 270
    new-instance p2, Lorg/mozilla/geckoview/GeckoEditable;

    invoke-direct {p2, p1}, Lorg/mozilla/geckoview/GeckoEditable;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object p2, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    .line 271
    return-void
.end method


# virtual methods
.method public getDelegate()Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;
    .locals 1

    .line 434
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 435
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mDelegate:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    if-nez v0, :cond_0

    .line 436
    sget-object v0, Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;->INSTANCE:Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;

    iput-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mDelegate:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    .line 438
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mDelegate:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    return-object v0
.end method

.method public declared-synchronized getHandler(Landroid/os/Handler;)Landroid/os/Handler;
    .locals 1

    monitor-enter p0

    .line 290
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    if-eqz v0, :cond_0

    .line 291
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;->getHandler(Landroid/os/Handler;)Landroid/os/Handler;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 293
    :cond_0
    monitor-exit p0

    return-object p1

    .line 289
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 304
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 305
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    invoke-interface {v0}, Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;->getView()Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public declared-synchronized onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 1

    monitor-enter p0

    .line 341
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoEditable;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)V

    .line 343
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0}, Lorg/mozilla/gecko/NativeQueue;->isReady()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    if-nez v0, :cond_0

    goto :goto_0

    .line 346
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    invoke-interface {v0, p1}, Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 344
    :cond_1
    :goto_0
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    .line 340
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 371
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 372
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyDown(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 397
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 398
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyLongPress(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyMultiple(IILandroid/view/KeyEvent;)Z
    .locals 2

    .line 412
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 413
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyMultiple(Landroid/view/View;IILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 358
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 359
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyPreIme(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 384
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 385
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1, p1, p2}, Lorg/mozilla/geckoview/GeckoEditable;->onKeyUp(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method onWindowChanged(Lorg/mozilla/geckoview/GeckoSession$Window;)V
    .locals 3

    .line 274
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0}, Lorg/mozilla/gecko/NativeQueue;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 275
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->attachEditable(Lorg/mozilla/gecko/IGeckoEditableParent;)V

    goto :goto_0

    .line 277
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mQueue:Lorg/mozilla/gecko/NativeQueue;

    const-class v1, Lorg/mozilla/gecko/IGeckoEditableParent;

    iget-object v2, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "attachEditable"

    invoke-virtual {v0, p1, v2, v1}, Lorg/mozilla/gecko/NativeQueue;->queueUntilReady(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 279
    :goto_0
    return-void
.end method

.method public setDelegate(Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;)V
    .locals 0

    .line 423
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 424
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionTextInput;->mDelegate:Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;

    .line 425
    return-void
.end method

.method public declared-synchronized setView(Landroid/view/View;)V
    .locals 2

    monitor-enter p0

    .line 319
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 321
    if-nez p1, :cond_0

    .line 322
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    goto :goto_0

    .line 323
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    invoke-interface {v0}, Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;->getView()Landroid/view/View;

    move-result-object v0

    if-eq v0, p1, :cond_2

    .line 324
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    iget-object v1, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    invoke-static {v0, p1, v1}, Lorg/mozilla/geckoview/GeckoInputConnection;->create(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/View;Lorg/mozilla/geckoview/SessionTextInput$EditableClient;)Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    .line 326
    :cond_2
    :goto_0
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionTextInput;->mEditable:Lorg/mozilla/geckoview/GeckoEditable;

    iget-object v0, p0, Lorg/mozilla/geckoview/SessionTextInput;->mInputConnection:Lorg/mozilla/geckoview/SessionTextInput$InputConnectionClient;

    check-cast v0, Lorg/mozilla/geckoview/SessionTextInput$EditableListener;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoEditable;->setListener(Lorg/mozilla/geckoview/SessionTextInput$EditableListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 327
    monitor-exit p0

    return-void

    .line 318
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

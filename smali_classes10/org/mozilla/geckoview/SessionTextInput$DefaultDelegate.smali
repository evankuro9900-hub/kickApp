.class final Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;
.super Ljava/lang/Object;
.source "SessionTextInput.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/SessionTextInput;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DefaultDelegate"
.end annotation


# static fields
.field public static final INSTANCE:Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 154
    new-instance v0, Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;

    invoke-direct {v0}, Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;->INSTANCE:Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getInputMethodManager(Landroid/view/View;)Landroid/view/inputmethod/InputMethodManager;
    .locals 1

    .line 157
    if-nez p1, :cond_0

    .line 158
    const/4 p1, 0x0

    return-object p1

    .line 160
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "input_method"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    return-object p1
.end method


# virtual methods
.method public hideSoftInput(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 208
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 209
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object p1

    .line 210
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;->getInputMethodManager(Landroid/view/View;)Landroid/view/inputmethod/InputMethodManager;

    move-result-object v0

    .line 211
    if-eqz v0, :cond_0

    .line 212
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 214
    :cond_0
    return-void
.end method

.method public restartInput(Lorg/mozilla/geckoview/GeckoSession;I)V
    .locals 6

    .line 165
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 166
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v1

    .line 168
    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;->getInputMethodManager(Landroid/view/View;)Landroid/view/inputmethod/InputMethodManager;

    move-result-object v0

    .line 169
    if-nez v0, :cond_0

    .line 170
    return-void

    .line 180
    :cond_0
    nop

    .line 181
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/gecko/InputMethods;->getCurrentInputMethod(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 180
    invoke-static {p1}, Lorg/mozilla/gecko/InputMethods;->needsSoftResetWorkaround(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 186
    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v2, -0x1

    const/4 v3, -0x1

    invoke-virtual/range {v0 .. v5}, Landroid/view/inputmethod/InputMethodManager;->updateSelection(Landroid/view/View;IIII)V

    .line 190
    :cond_1
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 193
    goto :goto_0

    .line 191
    :catch_0
    move-exception v0

    move-object p1, v0

    .line 192
    const-string p2, "GeckoSessionTextInput"

    const-string v0, "Error restarting input"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 194
    :goto_0
    return-void
.end method

.method public showSoftInput(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 198
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 199
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object p1

    .line 200
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;->getInputMethodManager(Landroid/view/View;)Landroid/view/inputmethod/InputMethodManager;

    move-result-object v0

    .line 201
    if-eqz v0, :cond_0

    .line 202
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 204
    :cond_0
    return-void
.end method

.method public updateCursorAnchorInfo(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/inputmethod/CursorAnchorInfo;)V
    .locals 1

    .line 251
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 252
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object p1

    .line 253
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;->getInputMethodManager(Landroid/view/View;)Landroid/view/inputmethod/InputMethodManager;

    move-result-object v0

    .line 254
    if-eqz v0, :cond_0

    .line 255
    invoke-virtual {v0, p1, p2}, Landroid/view/inputmethod/InputMethodManager;->updateCursorAnchorInfo(Landroid/view/View;Landroid/view/inputmethod/CursorAnchorInfo;)V

    .line 257
    :cond_0
    return-void
.end method

.method public updateExtractedText(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/inputmethod/ExtractedTextRequest;Landroid/view/inputmethod/ExtractedText;)V
    .locals 1

    .line 240
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 241
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object p1

    .line 242
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;->getInputMethodManager(Landroid/view/View;)Landroid/view/inputmethod/InputMethodManager;

    move-result-object v0

    .line 243
    if-eqz v0, :cond_0

    .line 244
    iget p2, p2, Landroid/view/inputmethod/ExtractedTextRequest;->token:I

    invoke-virtual {v0, p1, p2, p3}, Landroid/view/inputmethod/InputMethodManager;->updateExtractedText(Landroid/view/View;ILandroid/view/inputmethod/ExtractedText;)V

    .line 246
    :cond_0
    return-void
.end method

.method public updateSelection(Lorg/mozilla/geckoview/GeckoSession;IIII)V
    .locals 6

    .line 223
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 224
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v1

    .line 225
    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/SessionTextInput$DefaultDelegate;->getInputMethodManager(Landroid/view/View;)Landroid/view/inputmethod/InputMethodManager;

    move-result-object v0

    .line 226
    if-eqz v0, :cond_0

    .line 231
    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/view/inputmethod/InputMethodManager;->updateSelection(Landroid/view/View;IIII)V

    .line 233
    :cond_0
    return-void
.end method

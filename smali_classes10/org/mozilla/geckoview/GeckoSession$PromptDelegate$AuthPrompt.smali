.class public Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;
.super Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AuthPrompt"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt$AuthOptions;
    }
.end annotation


# instance fields
.field public final authOptions:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt$AuthOptions;

.field public final message:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt$AuthOptions;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;)V
    .locals 1

    .line 5715
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p5, v0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt$Observer;Lorg/mozilla/geckoview/GeckoSession-IA;)V

    .line 5716
    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;->message:Ljava/lang/String;

    .line 5717
    iput-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;->authOptions:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt$AuthOptions;

    .line 5718
    return-void
.end method


# virtual methods
.method public confirm(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 2

    .line 5729
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;->ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    const-string v1, "password"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 5730
    invoke-super {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->confirm()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    return-object p1
.end method

.method public confirm(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;
    .locals 2

    .line 5744
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;->ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    const-string/jumbo v1, "username"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 5745
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$AuthPrompt;->ensureResult()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    const-string v0, "password"

    invoke-virtual {p1, v0, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 5746
    invoke-super {p0}, Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$BasePrompt;->confirm()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate$PromptResponse;

    move-result-object p1

    return-object p1
.end method

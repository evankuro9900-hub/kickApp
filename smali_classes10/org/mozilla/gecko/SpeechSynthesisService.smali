.class public Lorg/mozilla/gecko/SpeechSynthesisService;
.super Ljava/lang/Object;
.source "SpeechSynthesisService.java"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoSpeechSynthesis"

.field private static sTTS:Ljava/lang/Object;


# direct methods
.method static bridge synthetic -$$Nest$smdispatchBoundary(Ljava/lang/String;II)V
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/mozilla/gecko/SpeechSynthesisService;->dispatchBoundary(Ljava/lang/String;II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdispatchEnd(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/SpeechSynthesisService;->dispatchEnd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdispatchError(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/SpeechSynthesisService;->dispatchError(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdispatchStart(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lorg/mozilla/gecko/SpeechSynthesisService;->dispatchStart(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdoneRegisteringVoices()V
    .locals 0

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->doneRegisteringVoices()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smgetAvailableLanguages()Ljava/util/Set;
    .locals 1

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getAvailableLanguages()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smgetTTS()Landroid/speech/tts/TextToSpeech;
    .locals 1

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smregisterVoice(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lorg/mozilla/gecko/SpeechSynthesisService;->registerVoice(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smregisterVoicesByLocale()V
    .locals 0

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->registerVoicesByLocale()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsetUtteranceListener()V
    .locals 0

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->setUtteranceListener()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native dispatchBoundary(Ljava/lang/String;II)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static native dispatchEnd(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static native dispatchError(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static native dispatchStart(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static native doneRegisteringVoices()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static getAvailableLanguages()Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Locale;",
            ">;"
        }
    .end annotation

    .line 89
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->getAvailableLanguages()Ljava/util/Set;

    move-result-object v0

    .line 90
    if-eqz v0, :cond_0

    .line 91
    return-object v0

    .line 94
    :cond_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 95
    invoke-static {}, Ljava/util/Locale;->getAvailableLocales()[Ljava/util/Locale;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 96
    invoke-virtual {v4}, Ljava/util/Locale;->getVariant()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/speech/tts/TextToSpeech;->isLanguageAvailable(Ljava/util/Locale;)I

    move-result v5

    if-lez v5, :cond_1

    .line 97
    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 95
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 101
    :cond_2
    return-object v0
.end method

.method private static getTTS()Landroid/speech/tts/TextToSpeech;
    .locals 1

    .line 56
    sget-object v0, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    check-cast v0, Landroid/speech/tts/TextToSpeech;

    return-object v0
.end method

.method public static initSynth()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 27
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->initSynthInternal()V

    .line 28
    return-void
.end method

.method private static initSynthInternal()V
    .locals 3

    .line 32
    sget-object v0, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 33
    return-void

    .line 36
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 38
    new-instance v1, Landroid/speech/tts/TextToSpeech;

    new-instance v2, Lorg/mozilla/gecko/SpeechSynthesisService$1;

    invoke-direct {v2}, Lorg/mozilla/gecko/SpeechSynthesisService$1;-><init>()V

    invoke-direct {v1, v0, v2}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    sput-object v1, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    .line 53
    return-void
.end method

.method private static native registerVoice(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method private static registerVoicesByLocale()V
    .locals 1

    .line 60
    new-instance v0, Lorg/mozilla/gecko/SpeechSynthesisService$2;

    invoke-direct {v0}, Lorg/mozilla/gecko/SpeechSynthesisService$2;-><init>()V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->postToBackgroundThread(Ljava/lang/Runnable;)V

    .line 86
    return-void
.end method

.method private static setUtteranceListener()V
    .locals 2

    .line 150
    sget-object v0, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 151
    const-string v0, "GeckoSpeechSynthesis"

    const-string v1, "TextToSpeech is not initialized"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    return-void

    .line 155
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    new-instance v1, Lorg/mozilla/gecko/SpeechSynthesisService$3;

    invoke-direct {v1}, Lorg/mozilla/gecko/SpeechSynthesisService$3;-><init>()V

    .line 156
    invoke-virtual {v0, v1}, Landroid/speech/tts/TextToSpeech;->setOnUtteranceProgressListener(Landroid/speech/tts/UtteranceProgressListener;)I

    .line 188
    return-void
.end method

.method public static speak(Ljava/lang/String;Ljava/lang/String;FFF)Ljava/lang/String;
    .locals 7
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 118
    new-instance v6, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {v6, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 119
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v5

    .line 120
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-static/range {v0 .. v6}, Lorg/mozilla/gecko/SpeechSynthesisService;->speakInternal(Ljava/lang/String;Ljava/lang/String;FFFLjava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 121
    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    return-object v5
.end method

.method private static speakInternal(Ljava/lang/String;Ljava/lang/String;FFFLjava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 2

    .line 133
    sget-object v0, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 134
    const-string p0, "GeckoSpeechSynthesis"

    const-string p1, "TextToSpeech is not initialized"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    return-void

    .line 138
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 139
    const-string/jumbo v1, "volume"

    invoke-static {p4}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v0, v1, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    const-string/jumbo p4, "utteranceId"

    invoke-virtual {v0, p4, p5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    sget-object p4, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    check-cast p4, Landroid/speech/tts/TextToSpeech;

    .line 142
    new-instance p5, Ljava/util/Locale;

    const-string v1, "moz-tts:android:"

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p5, p0}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p5}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    .line 143
    invoke-virtual {p4, p2}, Landroid/speech/tts/TextToSpeech;->setSpeechRate(F)I

    .line 144
    invoke-virtual {p4, p3}, Landroid/speech/tts/TextToSpeech;->setPitch(F)I

    .line 145
    const/4 p0, 0x0

    invoke-virtual {p4, p1, p0, v0}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/String;ILjava/util/HashMap;)I

    move-result p1

    .line 146
    if-nez p1, :cond_1

    const/4 p0, 0x1

    :cond_1
    invoke-virtual {p6, p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 147
    return-void
.end method

.method public static stop()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 204
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->stopInternal()V

    .line 205
    return-void
.end method

.method private static stopInternal()V
    .locals 2

    .line 209
    sget-object v0, Lorg/mozilla/gecko/SpeechSynthesisService;->sTTS:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 210
    const-string v0, "GeckoSpeechSynthesis"

    const-string v1, "TextToSpeech is not initialized"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    return-void

    .line 214
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/SpeechSynthesisService;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I

    .line 215
    return-void
.end method

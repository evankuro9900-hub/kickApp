.class Lorg/mozilla/gecko/SpeechSynthesisService$3;
.super Landroid/speech/tts/UtteranceProgressListener;
.source "SpeechSynthesisService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/SpeechSynthesisService;->setUtteranceListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 157
    invoke-direct {p0}, Landroid/speech/tts/UtteranceProgressListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(Ljava/lang/String;)V
    .locals 0

    .line 160
    invoke-static {p1}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smdispatchEnd(Ljava/lang/String;)V

    .line 161
    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .locals 0

    .line 165
    invoke-static {p1}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smdispatchError(Ljava/lang/String;)V

    .line 166
    return-void
.end method

.method public onRangeStart(Ljava/lang/String;III)V
    .locals 0

    .line 185
    invoke-static {p1, p2, p3}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smdispatchBoundary(Ljava/lang/String;II)V

    .line 186
    return-void
.end method

.method public onStart(Ljava/lang/String;)V
    .locals 0

    .line 170
    invoke-static {p1}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smdispatchStart(Ljava/lang/String;)V

    .line 171
    return-void
.end method

.method public onStop(Ljava/lang/String;Z)V
    .locals 0

    .line 175
    if-eqz p2, :cond_0

    .line 176
    invoke-static {p1}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smdispatchEnd(Ljava/lang/String;)V

    goto :goto_0

    .line 179
    :cond_0
    invoke-static {p1}, Lorg/mozilla/gecko/SpeechSynthesisService;->-$$Nest$smdispatchError(Ljava/lang/String;)V

    .line 181
    :goto_0
    return-void
.end method

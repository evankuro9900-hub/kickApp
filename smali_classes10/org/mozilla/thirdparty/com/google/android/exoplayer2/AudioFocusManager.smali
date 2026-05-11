.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;
.super Ljava/lang/Object;
.source "AudioFocusManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$PlayerControl;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$PlayerCommand;
    }
.end annotation


# static fields
.field private static final AUDIO_FOCUS_STATE_HAVE_FOCUS:I = 0x1

.field private static final AUDIO_FOCUS_STATE_LOSS_TRANSIENT:I = 0x2

.field private static final AUDIO_FOCUS_STATE_LOSS_TRANSIENT_DUCK:I = 0x3

.field private static final AUDIO_FOCUS_STATE_NO_FOCUS:I = 0x0

.field public static final PLAYER_COMMAND_DO_NOT_PLAY:I = -0x1

.field public static final PLAYER_COMMAND_PLAY_WHEN_READY:I = 0x1

.field public static final PLAYER_COMMAND_WAIT_FOR_CALLBACK:I = 0x0

.field private static final TAG:Ljava/lang/String; = "AudioFocusManager"

.field private static final VOLUME_MULTIPLIER_DEFAULT:F = 1.0f

.field private static final VOLUME_MULTIPLIER_DUCK:F = 0.2f


# instance fields
.field private audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

.field private audioFocusRequest:Landroid/media/AudioFocusRequest;

.field private audioFocusState:I

.field private final audioManager:Landroid/media/AudioManager;

.field private focusGain:I

.field private final focusListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener;

.field private playerControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$PlayerControl;

.field private rebuildAudioFocusRequest:Z

.field private volumeMultiplier:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$PlayerControl;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "eventHandler"    # Landroid/os/Handler;
    .param p3, "playerControl"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$PlayerControl;

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->volumeMultiplier:F

    .line 118
    nop

    .line 119
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioManager:Landroid/media/AudioManager;

    .line 120
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->playerControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$PlayerControl;

    .line 121
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener;

    invoke-direct {v0, p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;Landroid/os/Handler;)V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->focusListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener;

    .line 122
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioFocusState:I

    .line 123
    return-void
.end method

.method private abandonAudioFocus()V
    .locals 2

    .line 201
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioFocusState:I

    if-nez v0, :cond_0

    .line 202
    return-void

    .line 204
    :cond_0
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    .line 205
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->abandonAudioFocusV26()V

    goto :goto_0

    .line 207
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->abandonAudioFocusDefault()V

    .line 209
    :goto_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->setAudioFocusState(I)V

    .line 210
    return-void
.end method

.method private abandonAudioFocusDefault()V
    .locals 2

    .line 241
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->focusListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    .line 242
    return-void
.end method

.method private abandonAudioFocusV26()V
    .locals 2

    .line 246
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioFocusRequest:Landroid/media/AudioFocusRequest;

    if-eqz v0, :cond_0

    .line 247
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioFocusRequest:Landroid/media/AudioFocusRequest;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocusRequest(Landroid/media/AudioFocusRequest;)I

    .line 249
    :cond_0
    return-void
.end method

.method static synthetic access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;I)V
    .locals 0
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;
    .param p1, "x1"    # I

    .line 36
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->handlePlatformAudioFocusChange(I)V

    return-void
.end method

.method private static convertAudioAttributesToFocusGain(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)I
    .locals 6
    .param p0, "audioAttributes"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 265
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 268
    return v0

    .line 271
    :cond_0
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;->usage:I

    const/4 v2, 0x3

    const-string v3, "AudioFocusManager"

    const/4 v4, 0x2

    const/4 v5, 0x1

    packed-switch v1, :pswitch_data_0

    .line 329
    :pswitch_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unidentified audio usage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;->usage:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    return v0

    .line 315
    :pswitch_1
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_1

    .line 316
    const/4 v0, 0x4

    return v0

    .line 318
    :cond_1
    return v4

    .line 323
    :pswitch_2
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;->contentType:I

    if-ne v0, v5, :cond_2

    .line 325
    return v4

    .line 327
    :cond_2
    return v2

    .line 309
    :pswitch_3
    return v2

    .line 276
    :pswitch_4
    return v0

    .line 297
    :pswitch_5
    return v4

    .line 282
    :pswitch_6
    return v5

    .line 287
    :pswitch_7
    const-string v0, "Specify a proper usage in the audio attributes for audio focus handling. Using AUDIOFOCUS_GAIN by default."

    invoke-static {v3, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 291
    return v5

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_5
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_3
        :pswitch_3
        :pswitch_6
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private executePlayerCommand(I)V
    .locals 1
    .param p1, "playerCommand"    # I

    .line 378
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->playerControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$PlayerControl;

    if-eqz v0, :cond_0

    .line 379
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->playerControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$PlayerControl;

    invoke-interface {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$PlayerControl;->executePlayerCommand(I)V

    .line 381
    :cond_0
    return-void
.end method

.method private handlePlatformAudioFocusChange(I)V
    .locals 2
    .param p1, "focusChange"    # I

    .line 354
    packed-switch p1, :pswitch_data_0

    .line 373
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown focus change type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioFocusManager"

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 375
    return-void

    .line 356
    :pswitch_1
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->setAudioFocusState(I)V

    .line 357
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->executePlayerCommand(I)V

    .line 358
    return-void

    .line 360
    :pswitch_2
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->executePlayerCommand(I)V

    .line 361
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->abandonAudioFocus()V

    .line 362
    return-void

    .line 365
    :pswitch_3
    const/4 v0, -0x2

    if-eq p1, v0, :cond_1

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->willPauseWhenDucked()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 369
    :cond_0
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->setAudioFocusState(I)V

    goto :goto_1

    .line 366
    :cond_1
    :goto_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->executePlayerCommand(I)V

    .line 367
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->setAudioFocusState(I)V

    .line 371
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch -0x3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private requestAudioFocus()I
    .locals 3

    .line 187
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioFocusState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 188
    return v1

    .line 190
    :cond_0
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_1

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->requestAudioFocusV26()I

    move-result v0

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->requestAudioFocusDefault()I

    move-result v0

    .line 191
    .local v0, "requestResult":I
    :goto_0
    if-ne v0, v1, :cond_2

    .line 192
    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->setAudioFocusState(I)V

    .line 193
    return v1

    .line 195
    :cond_2
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->setAudioFocusState(I)V

    .line 196
    const/4 v1, -0x1

    return v1
.end method

.method private requestAudioFocusDefault()I
    .locals 4

    .line 213
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->focusListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 215
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    iget v2, v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;->usage:I

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getStreamTypeForAudioUsage(I)I

    move-result v2

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->focusGain:I

    .line 213
    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    move-result v0

    return v0
.end method

.method private requestAudioFocusV26()I
    .locals 4

    .line 221
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioFocusRequest:Landroid/media/AudioFocusRequest;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->rebuildAudioFocusRequest:Z

    if-eqz v0, :cond_2

    .line 223
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioFocusRequest:Landroid/media/AudioFocusRequest;

    if-nez v0, :cond_1

    .line 224
    new-instance v0, Landroid/media/AudioFocusRequest$Builder;

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->focusGain:I

    invoke-direct {v0, v1}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    goto :goto_0

    .line 225
    :cond_1
    new-instance v0, Landroid/media/AudioFocusRequest$Builder;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioFocusRequest:Landroid/media/AudioFocusRequest;

    invoke-direct {v0, v1}, Landroid/media/AudioFocusRequest$Builder;-><init>(Landroid/media/AudioFocusRequest;)V

    :goto_0
    nop

    .line 227
    .local v0, "builder":Landroid/media/AudioFocusRequest$Builder;
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->willPauseWhenDucked()Z

    move-result v1

    .line 228
    .local v1, "willPauseWhenDucked":Z
    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 230
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    invoke-virtual {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;->getAudioAttributesV21()Landroid/media/AudioAttributes;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/media/AudioFocusRequest$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v2

    .line 231
    invoke-virtual {v2, v1}, Landroid/media/AudioFocusRequest$Builder;->setWillPauseWhenDucked(Z)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->focusListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener;

    .line 232
    invoke-virtual {v2, v3}, Landroid/media/AudioFocusRequest$Builder;->setOnAudioFocusChangeListener(Landroid/media/AudioManager$OnAudioFocusChangeListener;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v2

    .line 233
    invoke-virtual {v2}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioFocusRequest:Landroid/media/AudioFocusRequest;

    .line 235
    const/4 v2, 0x0

    iput-boolean v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->rebuildAudioFocusRequest:Z

    .line 237
    .end local v0    # "builder":Landroid/media/AudioFocusRequest$Builder;
    .end local v1    # "willPauseWhenDucked":Z
    :cond_2
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioFocusRequest:Landroid/media/AudioFocusRequest;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioFocusRequest;)I

    move-result v0

    return v0
.end method

.method private setAudioFocusState(I)V
    .locals 2
    .param p1, "audioFocusState"    # I

    .line 335
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioFocusState:I

    if-ne v0, p1, :cond_0

    .line 336
    return-void

    .line 338
    :cond_0
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioFocusState:I

    .line 341
    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    .line 342
    const v0, 0x3e4ccccd    # 0.2f

    goto :goto_0

    .line 343
    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_0
    nop

    .line 344
    .local v0, "volumeMultiplier":F
    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->volumeMultiplier:F

    cmpl-float v1, v1, v0

    if-nez v1, :cond_2

    .line 345
    return-void

    .line 347
    :cond_2
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->volumeMultiplier:F

    .line 348
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->playerControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$PlayerControl;

    if-eqz v1, :cond_3

    .line 349
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->playerControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$PlayerControl;

    invoke-interface {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$PlayerControl;->setVolumeMultiplier(F)V

    .line 351
    :cond_3
    return-void
.end method

.method private shouldAbandonAudioFocus(I)Z
    .locals 2
    .param p1, "playbackState"    # I

    .line 182
    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    iget v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->focusGain:I

    if-eq v1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method private willPauseWhenDucked()Z
    .locals 2

    .line 252
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;->contentType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method


# virtual methods
.method getFocusListener()Landroid/media/AudioManager$OnAudioFocusChangeListener;
    .locals 1

    .line 178
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->focusListener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$AudioFocusListener;

    return-object v0
.end method

.method public getVolumeMultiplier()F
    .locals 1

    .line 127
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->volumeMultiplier:F

    return v0
.end method

.method public release()V
    .locals 1

    .line 170
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->playerControl:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager$PlayerControl;

    .line 171
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->abandonAudioFocus()V

    .line 172
    return-void
.end method

.method public setAudioAttributes(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)V
    .locals 2
    .param p1, "audioAttributes"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 140
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    invoke-static {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 141
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->audioAttributes:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;

    .line 142
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->convertAudioAttributesToFocusGain(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioAttributes;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->focusGain:I

    .line 143
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->focusGain:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->focusGain:I

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    const-string v0, "Automatic handling of audio focus is only available for USAGE_MEDIA and USAGE_GAME."

    invoke-static {v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 147
    :cond_2
    return-void
.end method

.method public updateAudioFocus(ZI)I
    .locals 2
    .param p1, "playWhenReady"    # Z
    .param p2, "playbackState"    # I

    .line 158
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->shouldAbandonAudioFocus(I)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_1

    .line 159
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->abandonAudioFocus()V

    .line 160
    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    .line 162
    :cond_1
    if-eqz p1, :cond_2

    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/AudioFocusManager;->requestAudioFocus()I

    move-result v1

    :cond_2
    return v1
.end method

.class Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;
.super Ljava/lang/Object;
.source "GeckoHlsPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/GeckoHlsPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HlsMediaTracksInfo"
.end annotation


# instance fields
.field private mAudioDataArrived:Z

.field private mAudioInfoUpdated:Z

.field private mNumAudioTracks:I

.field private mNumVideoTracks:I

.field private mVideoDataArrived:Z

.field private mVideoInfoUpdated:Z

.field final synthetic this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/media/GeckoHlsPlayer;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->this$0:Lorg/mozilla/gecko/media/GeckoHlsPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    const/4 p1, 0x0

    iput p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumVideoTracks:I

    .line 120
    iput p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumAudioTracks:I

    .line 121
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mVideoInfoUpdated:Z

    .line 122
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mAudioInfoUpdated:Z

    .line 123
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mVideoDataArrived:Z

    .line 124
    iput-boolean p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mAudioDataArrived:Z

    .line 126
    return-void
.end method


# virtual methods
.method public audioReady()Z
    .locals 1

    .line 182
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->hasAudio()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mAudioInfoUpdated:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mAudioDataArrived:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public getNumOfAudioTracks()I
    .locals 1

    .line 158
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumAudioTracks:I

    return v0
.end method

.method public getNumOfVideoTracks()I
    .locals 1

    .line 154
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumVideoTracks:I

    return v0
.end method

.method public hasAudio()Z
    .locals 1

    .line 150
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumAudioTracks:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hasVideo()Z
    .locals 1

    .line 146
    iget v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumVideoTracks:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onAudioInfoUpdated()V
    .locals 1

    .line 166
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mAudioInfoUpdated:Z

    .line 167
    return-void
.end method

.method public onDataArrived(I)V
    .locals 2

    .line 170
    const/4 v0, 0x2

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    .line 171
    iput-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mVideoDataArrived:Z

    goto :goto_0

    .line 172
    :cond_0
    if-ne p1, v1, :cond_1

    .line 173
    iput-boolean v1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mAudioDataArrived:Z

    .line 175
    :cond_1
    :goto_0
    return-void
.end method

.method public onVideoInfoUpdated()V
    .locals 1

    .line 162
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mVideoInfoUpdated:Z

    .line 163
    return-void
.end method

.method public reset()V
    .locals 1

    .line 129
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumVideoTracks:I

    .line 130
    iput v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumAudioTracks:I

    .line 131
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mVideoInfoUpdated:Z

    .line 132
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mAudioInfoUpdated:Z

    .line 133
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mVideoDataArrived:Z

    .line 134
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mAudioDataArrived:Z

    .line 135
    return-void
.end method

.method public updateNumOfAudioTracks(I)V
    .locals 0

    .line 142
    iput p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumAudioTracks:I

    .line 143
    return-void
.end method

.method public updateNumOfVideoTracks(I)V
    .locals 0

    .line 138
    iput p1, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mNumVideoTracks:I

    .line 139
    return-void
.end method

.method public videoReady()Z
    .locals 1

    .line 178
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->hasVideo()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mVideoInfoUpdated:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHlsPlayer$HlsMediaTracksInfo;->mVideoDataArrived:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

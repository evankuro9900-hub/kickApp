.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;
.super Ljava/lang/Object;
.source "DefaultPlaybackSessionManager.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    }
.end annotation


# static fields
.field private static final RANDOM:Ljava/util/Random;

.field private static final SESSION_ID_LENGTH:I = 0xc


# instance fields
.field private activeSessionId:Ljava/lang/String;

.field private currentMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

.field private currentTimeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

.field private listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;

.field private final period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

.field private final sessions:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;",
            ">;"
        }
    .end annotation
.end field

.field private final window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->RANDOM:Ljava/util/Random;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    .line 57
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    .line 58
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->sessions:Ljava/util/HashMap;

    .line 59
    sget-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->EMPTY:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->currentTimeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 60
    return-void
.end method

.method static synthetic access$500(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;

    .line 40
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->window:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Window;

    return-object v0
.end method

.method static synthetic access$600(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;
    .locals 1
    .param p0, "x0"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;

    .line 40
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    return-object v0
.end method

.method private static generateSessionId()Ljava/lang/String;
    .locals 2

    .line 215
    const/16 v0, 0xc

    new-array v0, v0, [B

    .line 216
    .local v0, "randomBytes":[B
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->RANDOM:Ljava/util/Random;

    invoke-virtual {v1, v0}, Ljava/util/Random;->nextBytes([B)V

    .line 217
    const/16 v1, 0xa

    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private getOrAddSession(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    .locals 9
    .param p1, "windowIndex"    # I
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 177
    const/4 v0, 0x0

    .line 178
    .local v0, "bestMatch":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    const-wide v1, 0x7fffffffffffffffL

    .line 179
    .local v1, "bestMatchWindowSequenceNumber":J
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->sessions:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;

    .line 180
    .local v4, "sessionDescriptor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    invoke-virtual {v4, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->maybeSetWindowSequenceNumber(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V

    .line 181
    invoke-virtual {v4, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->belongsToSession(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 182
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$200(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)J

    move-result-wide v5

    .line 183
    .local v5, "windowSequenceNumber":J
    const-wide/16 v7, -0x1

    cmp-long v7, v5, v7

    if-eqz v7, :cond_1

    cmp-long v7, v5, v1

    if-gez v7, :cond_0

    goto :goto_1

    .line 187
    :cond_0
    cmp-long v7, v5, v1

    if-nez v7, :cond_2

    .line 188
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->castNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;

    invoke-static {v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 189
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$300(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 190
    move-object v0, v4

    goto :goto_2

    .line 185
    :cond_1
    :goto_1
    move-object v0, v4

    .line 186
    move-wide v1, v5

    .line 193
    .end local v4    # "sessionDescriptor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    .end local v5    # "windowSequenceNumber":J
    :cond_2
    :goto_2
    goto :goto_0

    .line 194
    :cond_3
    if-nez v0, :cond_4

    .line 195
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->generateSessionId()Ljava/lang/String;

    move-result-object v3

    .line 196
    .local v3, "sessionId":Ljava/lang/String;
    new-instance v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;

    invoke-direct {v4, p0, v3, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;Ljava/lang/String;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V

    move-object v0, v4

    .line 197
    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->sessions:Ljava/util/HashMap;

    invoke-virtual {v4, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    .end local v3    # "sessionId":Ljava/lang/String;
    :cond_4
    return-object v0
.end method

.method private updateActiveSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)V
    .locals 2
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "sessionDescriptor"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "listener"
        }
    .end annotation

    .line 204
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->currentMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 205
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 206
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->activeSessionId:Ljava/lang/String;

    .line 207
    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$400(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 208
    const/4 v0, 0x1

    invoke-static {p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$402(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;Z)Z

    .line 209
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;

    invoke-static {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;->onSessionActive(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)V

    .line 212
    :cond_0
    return-void
.end method


# virtual methods
.method public declared-synchronized belongsToSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)Z
    .locals 3
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "sessionId"    # Ljava/lang/String;

    monitor-enter p0

    .line 76
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->sessions:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    .local v0, "sessionDescriptor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    if-nez v0, :cond_0

    .line 78
    monitor-exit p0

    const/4 v1, 0x0

    return v1

    .line 80
    :cond_0
    :try_start_1
    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->windowIndex:I

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->maybeSetWindowSequenceNumber(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)V

    .line 81
    iget v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->windowIndex:I

    iget-object v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->belongsToSession(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v1

    .line 75
    .end local v0    # "sessionDescriptor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;
    .end local p1    # "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .end local p2    # "sessionId":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized getSessionForMediaPeriodId(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Ljava/lang/String;
    .locals 2
    .param p1, "timeline"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .param p2, "mediaPeriodId"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    monitor-enter p0

    .line 70
    :try_start_0
    iget-object v0, p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->period:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;->getPeriodByUid(Ljava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;

    move-result-object v0

    iget v0, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline$Period;->windowIndex:I

    .line 71
    .local v0, "windowIndex":I
    invoke-direct {p0, v0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->getOrAddSession(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v1

    .line 69
    .end local v0    # "windowIndex":I
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;
    .end local p1    # "timeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .end local p2    # "mediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized handlePositionDiscontinuity(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V
    .locals 9
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .param p2, "reason"    # I

    monitor-enter p0

    .line 129
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p2, :cond_1

    const/4 v2, 0x3

    if-ne p2, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v0

    goto :goto_1

    :cond_1
    :goto_0
    move v2, v1

    .line 133
    .local v2, "hasAutomaticTransition":Z
    :goto_1
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->sessions:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 134
    .local v3, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;>;"
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 135
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;

    .line 136
    .local v4, "session":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    invoke-virtual {v4, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->isFinishedAtEventTime(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 137
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    .line 138
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 139
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->activeSessionId:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 140
    .local v5, "isRemovingActiveSession":Z
    if-eqz v2, :cond_2

    if-eqz v5, :cond_2

    move v6, v1

    goto :goto_3

    :cond_2
    move v6, v0

    .line 141
    .local v6, "isAutomaticTransition":Z
    :goto_3
    if-eqz v5, :cond_3

    .line 142
    const/4 v7, 0x0

    iput-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->activeSessionId:Ljava/lang/String;

    .line 144
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;
    :cond_3
    iget-object v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;

    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, p1, v8, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;->onSessionFinished(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Z)V

    .line 147
    .end local v4    # "session":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    .end local v5    # "isRemovingActiveSession":Z
    .end local v6    # "isAutomaticTransition":Z
    :cond_4
    goto :goto_2

    .line 148
    :cond_5
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->windowIndex:I

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 149
    invoke-direct {p0, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->getOrAddSession(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;

    move-result-object v0

    .line 150
    .local v0, "activeSessionDescriptor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    if-eqz v1, :cond_7

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 151
    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->isAd()Z

    move-result v1

    if-eqz v1, :cond_7

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->currentMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    if-eqz v1, :cond_6

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->currentMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v4, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v6, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    cmp-long v1, v4, v6

    if-nez v1, :cond_6

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->currentMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    iget-object v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adGroupIndex:I

    if-ne v1, v4, :cond_6

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->currentMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget v1, v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    iget-object v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I

    if-eq v1, v4, :cond_7

    .line 158
    :cond_6
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-object v4, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    iget-object v5, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v5, v5, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    invoke-direct {v1, v4, v5, v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;J)V

    .line 161
    .local v1, "contentMediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    iget v4, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->windowIndex:I

    .line 162
    invoke-direct {p0, v4, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->getOrAddSession(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;

    move-result-object v4

    .line 163
    .local v4, "contentSession":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 164
    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;

    .line 165
    invoke-static {v4}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Ljava/lang/String;

    move-result-object v7

    .line 164
    invoke-interface {v5, p1, v6, v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;->onAdPlaybackStarted(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    .end local v1    # "contentMediaPeriodId":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;
    .end local v4    # "contentSession":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    :cond_7
    invoke-direct {p0, p1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->updateActiveSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 169
    monitor-exit p0

    return-void

    .line 128
    .end local v0    # "activeSessionDescriptor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    .end local v2    # "hasAutomaticTransition":Z
    .end local v3    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;>;"
    .end local p1    # "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    .end local p2    # "reason":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized handleTimelineUpdate(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 6
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    monitor-enter p0

    .line 106
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->currentTimeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 108
    .local v0, "previousTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    iget-object v1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->timeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    iput-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->currentTimeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    .line 109
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->sessions:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 110
    .local v1, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 111
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;

    .line 112
    .local v2, "session":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->currentTimeline:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;

    invoke-virtual {v2, v0, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->tryResolvingToNewTimeline(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 113
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 114
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 115
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->activeSessionId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 116
    const/4 v3, 0x0

    iput-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->activeSessionId:Ljava/lang/String;

    .line 118
    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;
    :cond_0
    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;

    .line 119
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Ljava/lang/String;

    move-result-object v4

    .line 118
    const/4 v5, 0x0

    invoke-interface {v3, p1, v4, v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;->onSessionFinished(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;Z)V

    .line 122
    .end local v2    # "session":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    :cond_1
    goto :goto_0

    .line 123
    :cond_2
    const/4 v2, 0x4

    invoke-virtual {p0, p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->handlePositionDiscontinuity(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 124
    monitor-exit p0

    return-void

    .line 105
    .end local v0    # "previousTimeline":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Timeline;
    .end local v1    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;>;"
    .end local p1    # "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public setListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;)V
    .locals 0
    .param p1, "listener"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;

    .line 64
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;

    .line 65
    return-void
.end method

.method public declared-synchronized updateSessions(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;)V
    .locals 6
    .param p1, "eventTime"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;

    monitor-enter p0

    .line 86
    :try_start_0
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->currentMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v2, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->currentMediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    iget-wide v4, v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_0

    move v0, v1

    goto :goto_0

    .end local p0    # "this":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;
    :cond_0
    const/4 v0, 0x0

    .line 91
    .local v0, "isObviouslyFinished":Z
    :goto_0
    if-nez v0, :cond_1

    .line 92
    iget v2, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->windowIndex:I

    iget-object v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;->mediaPeriodId:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;

    .line 93
    invoke-direct {p0, v2, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->getOrAddSession(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource$MediaPeriodId;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;

    move-result-object v2

    .line 94
    .local v2, "descriptor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 95
    invoke-static {v2, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$102(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;Z)Z

    .line 96
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;

    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;

    invoke-static {v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;->access$000(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, p1, v3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/PlaybackSessionManager$Listener;->onSessionCreated(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Ljava/lang/String;)V

    .line 97
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->activeSessionId:Ljava/lang/String;

    if-nez v1, :cond_1

    .line 98
    invoke-direct {p0, p1, v2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager;->updateActiveSession(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    .end local v2    # "descriptor":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/DefaultPlaybackSessionManager$SessionDescriptor;
    :cond_1
    monitor-exit p0

    return-void

    .line 85
    .end local v0    # "isObviouslyFinished":Z
    .end local p1    # "eventTime":Lorg/mozilla/thirdparty/com/google/android/exoplayer2/analytics/AnalyticsListener$EventTime;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

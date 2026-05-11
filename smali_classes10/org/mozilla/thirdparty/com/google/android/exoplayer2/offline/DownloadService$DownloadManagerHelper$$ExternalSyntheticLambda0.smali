.class public final synthetic Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;"
    method = "lambda$attachService$0"
    proto = "(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;

.field public final synthetic f$1:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;

    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper$$ExternalSyntheticLambda0;->f$1:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper$$ExternalSyntheticLambda0;->f$1:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService$DownloadManagerHelper;->lambda$attachService$0$org-mozilla-thirdparty-com-google-android-exoplayer2-offline-DownloadService$DownloadManagerHelper(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadService;)V

    return-void
.end method

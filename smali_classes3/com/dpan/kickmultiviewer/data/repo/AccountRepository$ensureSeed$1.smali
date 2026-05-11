.class final Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$ensureSeed$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "AccountRepository.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;->ensureSeed(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.dpan.kickmultiviewer.data.repo.AccountRepository"
    f = "AccountRepository.kt"
    i = {
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2
    }
    l = {
        0x2e,
        0x39,
        0x3a
    }
    m = "ensureSeed"
    n = {
        "existing",
        "a1",
        "now",
        "existing",
        "a1",
        "now"
    }
    s = {
        "L$0",
        "L$1",
        "J$0",
        "L$0",
        "L$1",
        "J$0"
    }
.end annotation


# instance fields
.field J$0:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;


# direct methods
.method constructor <init>(Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$ensureSeed$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$ensureSeed$1;->this$0:Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$ensureSeed$1;->result:Ljava/lang/Object;

    iget v0, p0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$ensureSeed$1;->label:I

    const/high16 v1, -0x80000000

    or-int/2addr v0, v1

    iput v0, p0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$ensureSeed$1;->label:I

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository$ensureSeed$1;->this$0:Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {v0, v1}, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;->ensureSeed(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

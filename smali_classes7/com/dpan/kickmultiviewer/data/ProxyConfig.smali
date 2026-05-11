.class public final Lcom/dpan/kickmultiviewer/data/ProxyConfig;
.super Ljava/lang/Object;
.source "Models.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u000b\u0008\u0087\u0008\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\u0006\u0010\u0014\u001a\u00020\u0015J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0007H\u00c6\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J?\u0010\u001b\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\u0005H\u00c6\u0001J\u0013\u0010\u001c\u001a\u00020\u00152\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001e\u001a\u00020\u0007H\u00d6\u0001J\t\u0010\u001f\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u000fR\u0013\u0010\t\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u000f\u00a8\u0006 "
    }
    d2 = {
        "Lcom/dpan/kickmultiviewer/data/ProxyConfig;",
        "",
        "type",
        "Lcom/dpan/kickmultiviewer/data/ProxyType;",
        "host",
        "",
        "port",
        "",
        "username",
        "password",
        "<init>",
        "(Lcom/dpan/kickmultiviewer/data/ProxyType;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V",
        "getType",
        "()Lcom/dpan/kickmultiviewer/data/ProxyType;",
        "getHost",
        "()Ljava/lang/String;",
        "getPort",
        "()I",
        "getUsername",
        "getPassword",
        "isComplete",
        "",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "other",
        "hashCode",
        "toString",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# instance fields
.field private final host:Ljava/lang/String;

.field private final password:Ljava/lang/String;

.field private final port:I

.field private final type:Lcom/dpan/kickmultiviewer/data/ProxyType;

.field private final username:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/dpan/kickmultiviewer/data/ProxyType;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "type"    # Lcom/dpan/kickmultiviewer/data/ProxyType;
    .param p2, "host"    # Ljava/lang/String;
    .param p3, "port"    # I
    .param p4, "username"    # Ljava/lang/String;
    .param p5, "password"    # Ljava/lang/String;

    const-string v0, "type"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "host"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->type:Lcom/dpan/kickmultiviewer/data/ProxyType;

    .line 22
    iput-object p2, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->host:Ljava/lang/String;

    .line 23
    iput p3, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->port:I

    .line 24
    iput-object p4, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->username:Ljava/lang/String;

    .line 25
    iput-object p5, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->password:Ljava/lang/String;

    .line 20
    return-void
.end method

.method public synthetic constructor <init>(Lcom/dpan/kickmultiviewer/data/ProxyType;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    .line 20
    and-int/lit8 p7, p6, 0x8

    const/4 v0, 0x0

    if-eqz p7, :cond_0

    .line 24
    move-object p4, v0

    .line 20
    :cond_0
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_1

    .line 25
    move-object p6, v0

    goto :goto_0

    .line 20
    :cond_1
    move-object p6, p5

    :goto_0
    move-object p5, p4

    move p4, p3

    move-object p3, p2

    move-object p2, p1

    move-object p1, p0

    invoke-direct/range {p1 .. p6}, Lcom/dpan/kickmultiviewer/data/ProxyConfig;-><init>(Lcom/dpan/kickmultiviewer/data/ProxyType;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 26
    return-void
.end method

.method public static synthetic copy$default(Lcom/dpan/kickmultiviewer/data/ProxyConfig;Lcom/dpan/kickmultiviewer/data/ProxyType;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/dpan/kickmultiviewer/data/ProxyConfig;
    .locals 0

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->type:Lcom/dpan/kickmultiviewer/data/ProxyType;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-object p2, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->host:Ljava/lang/String;

    :cond_1
    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_2

    iget p3, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->port:I

    :cond_2
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_3

    iget-object p4, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->username:Ljava/lang/String;

    :cond_3
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_4

    iget-object p5, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->password:Ljava/lang/String;

    :cond_4
    move-object p6, p4

    move-object p7, p5

    move-object p4, p2

    move p5, p3

    move-object p2, p0

    move-object p3, p1

    invoke-virtual/range {p2 .. p7}, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->copy(Lcom/dpan/kickmultiviewer/data/ProxyType;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Lcom/dpan/kickmultiviewer/data/ProxyConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/dpan/kickmultiviewer/data/ProxyType;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->type:Lcom/dpan/kickmultiviewer/data/ProxyType;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->host:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->port:I

    return v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->username:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->password:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Lcom/dpan/kickmultiviewer/data/ProxyType;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Lcom/dpan/kickmultiviewer/data/ProxyConfig;
    .locals 7

    const-string v0, "type"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "host"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/dpan/kickmultiviewer/data/ProxyConfig;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/dpan/kickmultiviewer/data/ProxyConfig;-><init>(Lcom/dpan/kickmultiviewer/data/ProxyType;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/dpan/kickmultiviewer/data/ProxyConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/dpan/kickmultiviewer/data/ProxyConfig;

    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->type:Lcom/dpan/kickmultiviewer/data/ProxyType;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->type:Lcom/dpan/kickmultiviewer/data/ProxyType;

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->host:Ljava/lang/String;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->host:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->port:I

    iget v4, v1, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->port:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->username:Ljava/lang/String;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->username:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->password:Ljava/lang/String;

    iget-object v1, v1, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->password:Ljava/lang/String;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getHost()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->host:Ljava/lang/String;

    return-object v0
.end method

.method public final getPassword()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->password:Ljava/lang/String;

    return-object v0
.end method

.method public final getPort()I
    .locals 1

    .line 23
    iget v0, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->port:I

    return v0
.end method

.method public final getType()Lcom/dpan/kickmultiviewer/data/ProxyType;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->type:Lcom/dpan/kickmultiviewer/data/ProxyType;

    return-object v0
.end method

.method public final getUsername()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->username:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->type:Lcom/dpan/kickmultiviewer/data/ProxyType;

    invoke-virtual {v0}, Lcom/dpan/kickmultiviewer/data/ProxyType;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->host:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->port:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->username:Ljava/lang/String;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->username:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->password:Ljava/lang/String;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->password:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_1
    add-int/2addr v0, v3

    return v0
.end method

.method public final isComplete()Z
    .locals 4

    .line 27
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->host:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget v0, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->port:I

    const/4 v2, 0x1

    if-gt v2, v0, :cond_0

    const/high16 v3, 0x10000

    if-ge v0, v3, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    move v1, v2

    :cond_1
    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->type:Lcom/dpan/kickmultiviewer/data/ProxyType;

    iget-object v1, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->host:Ljava/lang/String;

    iget v2, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->port:I

    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->username:Ljava/lang/String;

    iget-object v4, p0, Lcom/dpan/kickmultiviewer/data/ProxyConfig;->password:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ProxyConfig(type="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", host="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", port="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", username="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", password="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

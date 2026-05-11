.class public final Lcom/dpan/kickmultiviewer/data/AccountEntity;
.super Ljava/lang/Object;
.source "Entities.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u00085\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u00a3\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\r\u0012\n\u0008\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0013\u001a\u00020\u0006\u0012\n\u0008\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0004\u0008\u0015\u0010\u0016J\t\u0010-\u001a\u00020\u0003H\u00c6\u0003J\t\u0010.\u001a\u00020\u0003H\u00c6\u0003J\t\u0010/\u001a\u00020\u0006H\u00c6\u0003J\t\u00100\u001a\u00020\u0008H\u00c6\u0003J\t\u00101\u001a\u00020\u0003H\u00c6\u0003J\u000b\u00102\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u00103\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0010\u00104\u001a\u0004\u0018\u00010\rH\u00c6\u0003\u00a2\u0006\u0002\u0010\"J\u000b\u00105\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u00106\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u00107\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u00108\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u00109\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010:\u001a\u00020\u0006H\u00c6\u0003J\u0010\u0010;\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003\u00a2\u0006\u0002\u0010+J\u00b6\u0001\u0010<\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\u00032\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\r2\n\u0008\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0013\u001a\u00020\u00062\n\u0008\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u0006H\u00c6\u0001\u00a2\u0006\u0002\u0010=J\u0013\u0010>\u001a\u00020\u00082\u0008\u0010?\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010@\u001a\u00020\rH\u00d6\u0001J\t\u0010A\u001a\u00020\u0003H\u00d6\u0001R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0018R\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001bR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001dR\u0011\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u0018R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u0018R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u0018R\u0015\u0010\u000c\u001a\u0004\u0018\u00010\r\u00a2\u0006\n\n\u0002\u0010#\u001a\u0004\u0008!\u0010\"R\u0013\u0010\u000e\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010\u0018R\u0013\u0010\u000f\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010\u0018R\u0013\u0010\u0010\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008&\u0010\u0018R\u0013\u0010\u0011\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\'\u0010\u0018R\u0013\u0010\u0012\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008(\u0010\u0018R\u0011\u0010\u0013\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008)\u0010\u001bR\u0015\u0010\u0014\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\n\n\u0002\u0010,\u001a\u0004\u0008*\u0010+\u00a8\u0006B"
    }
    d2 = {
        "Lcom/dpan/kickmultiviewer/data/AccountEntity;",
        "",
        "id",
        "",
        "name",
        "avatarColor",
        "",
        "online",
        "",
        "channelUrl",
        "proxyType",
        "proxyHost",
        "proxyPort",
        "",
        "proxyUsername",
        "proxyPassword",
        "userAgent",
        "notes",
        "group",
        "createdAt",
        "lastLoginAt",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;)V",
        "getId",
        "()Ljava/lang/String;",
        "getName",
        "getAvatarColor",
        "()J",
        "getOnline",
        "()Z",
        "getChannelUrl",
        "getProxyType",
        "getProxyHost",
        "getProxyPort",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getProxyUsername",
        "getProxyPassword",
        "getUserAgent",
        "getNotes",
        "getGroup",
        "getCreatedAt",
        "getLastLoginAt",
        "()Ljava/lang/Long;",
        "Ljava/lang/Long;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "component10",
        "component11",
        "component12",
        "component13",
        "component14",
        "component15",
        "copy",
        "(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;)Lcom/dpan/kickmultiviewer/data/AccountEntity;",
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
.field private final avatarColor:J

.field private final channelUrl:Ljava/lang/String;

.field private final createdAt:J

.field private final group:Ljava/lang/String;

.field private final id:Ljava/lang/String;

.field private final lastLoginAt:Ljava/lang/Long;

.field private final name:Ljava/lang/String;

.field private final notes:Ljava/lang/String;

.field private final online:Z

.field private final proxyHost:Ljava/lang/String;

.field private final proxyPassword:Ljava/lang/String;

.field private final proxyPort:Ljava/lang/Integer;

.field private final proxyType:Ljava/lang/String;

.field private final proxyUsername:Ljava/lang/String;

.field private final userAgent:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;)V
    .locals 16
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "avatarColor"    # J
    .param p5, "online"    # Z
    .param p6, "channelUrl"    # Ljava/lang/String;
    .param p7, "proxyType"    # Ljava/lang/String;
    .param p8, "proxyHost"    # Ljava/lang/String;
    .param p9, "proxyPort"    # Ljava/lang/Integer;
    .param p10, "proxyUsername"    # Ljava/lang/String;
    .param p11, "proxyPassword"    # Ljava/lang/String;
    .param p12, "userAgent"    # Ljava/lang/String;
    .param p13, "notes"    # Ljava/lang/String;
    .param p14, "group"    # Ljava/lang/String;
    .param p15, "createdAt"    # J
    .param p17, "lastLoginAt"    # Ljava/lang/Long;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p6

    const-string v4, "id"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "name"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "channelUrl"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-object v1, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->id:Ljava/lang/String;

    .line 9
    iput-object v2, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->name:Ljava/lang/String;

    .line 10
    move-wide/from16 v4, p3

    iput-wide v4, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->avatarColor:J

    .line 11
    move/from16 v6, p5

    iput-boolean v6, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->online:Z

    .line 12
    iput-object v3, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->channelUrl:Ljava/lang/String;

    .line 13
    move-object/from16 v7, p7

    iput-object v7, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyType:Ljava/lang/String;

    .line 14
    move-object/from16 v8, p8

    iput-object v8, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyHost:Ljava/lang/String;

    .line 15
    move-object/from16 v9, p9

    iput-object v9, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPort:Ljava/lang/Integer;

    .line 16
    move-object/from16 v10, p10

    iput-object v10, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyUsername:Ljava/lang/String;

    .line 17
    move-object/from16 v11, p11

    iput-object v11, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPassword:Ljava/lang/String;

    .line 18
    move-object/from16 v12, p12

    iput-object v12, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->userAgent:Ljava/lang/String;

    .line 19
    move-object/from16 v13, p13

    iput-object v13, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->notes:Ljava/lang/String;

    .line 20
    move-object/from16 v14, p14

    iput-object v14, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->group:Ljava/lang/String;

    .line 21
    move-wide/from16 v1, p15

    iput-wide v1, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->createdAt:J

    .line 22
    move-object/from16 v15, p17

    iput-object v15, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->lastLoginAt:Ljava/lang/Long;

    .line 7
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 21

    .line 7
    move/from16 v0, p18

    and-int/lit8 v1, v0, 0x20

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 13
    move-object v10, v2

    goto :goto_0

    .line 7
    :cond_0
    move-object/from16 v10, p7

    :goto_0
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_1

    .line 14
    move-object v11, v2

    goto :goto_1

    .line 7
    :cond_1
    move-object/from16 v11, p8

    :goto_1
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_2

    .line 15
    move-object v12, v2

    goto :goto_2

    .line 7
    :cond_2
    move-object/from16 v12, p9

    :goto_2
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_3

    .line 16
    move-object v13, v2

    goto :goto_3

    .line 7
    :cond_3
    move-object/from16 v13, p10

    :goto_3
    and-int/lit16 v1, v0, 0x200

    if-eqz v1, :cond_4

    .line 17
    move-object v14, v2

    goto :goto_4

    .line 7
    :cond_4
    move-object/from16 v14, p11

    :goto_4
    and-int/lit16 v1, v0, 0x400

    if-eqz v1, :cond_5

    .line 18
    move-object v15, v2

    goto :goto_5

    .line 7
    :cond_5
    move-object/from16 v15, p12

    :goto_5
    and-int/lit16 v1, v0, 0x800

    if-eqz v1, :cond_6

    .line 19
    move-object/from16 v16, v2

    goto :goto_6

    .line 7
    :cond_6
    move-object/from16 v16, p13

    :goto_6
    and-int/lit16 v1, v0, 0x1000

    if-eqz v1, :cond_7

    .line 20
    move-object/from16 v17, v2

    goto :goto_7

    .line 7
    :cond_7
    move-object/from16 v17, p14

    :goto_7
    and-int/lit16 v0, v0, 0x4000

    if-eqz v0, :cond_8

    .line 22
    move-object/from16 v20, v2

    goto :goto_8

    .line 7
    :cond_8
    move-object/from16 v20, p17

    :goto_8
    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move-wide/from16 v6, p3

    move/from16 v8, p5

    move-object/from16 v9, p6

    move-wide/from16 v18, p15

    invoke-direct/range {v3 .. v20}, Lcom/dpan/kickmultiviewer/data/AccountEntity;-><init>(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;)V

    .line 23
    return-void
.end method

.method public static synthetic copy$default(Lcom/dpan/kickmultiviewer/data/AccountEntity;Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;ILjava/lang/Object;)Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p18

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->id:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object/from16 v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->name:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-wide v4, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->avatarColor:J

    goto :goto_2

    :cond_2
    move-wide/from16 v4, p3

    :goto_2
    and-int/lit8 v6, v1, 0x8

    if-eqz v6, :cond_3

    iget-boolean v6, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->online:Z

    goto :goto_3

    :cond_3
    move/from16 v6, p5

    :goto_3
    and-int/lit8 v7, v1, 0x10

    if-eqz v7, :cond_4

    iget-object v7, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->channelUrl:Ljava/lang/String;

    goto :goto_4

    :cond_4
    move-object/from16 v7, p6

    :goto_4
    and-int/lit8 v8, v1, 0x20

    if-eqz v8, :cond_5

    iget-object v8, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyType:Ljava/lang/String;

    goto :goto_5

    :cond_5
    move-object/from16 v8, p7

    :goto_5
    and-int/lit8 v9, v1, 0x40

    if-eqz v9, :cond_6

    iget-object v9, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyHost:Ljava/lang/String;

    goto :goto_6

    :cond_6
    move-object/from16 v9, p8

    :goto_6
    and-int/lit16 v10, v1, 0x80

    if-eqz v10, :cond_7

    iget-object v10, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPort:Ljava/lang/Integer;

    goto :goto_7

    :cond_7
    move-object/from16 v10, p9

    :goto_7
    and-int/lit16 v11, v1, 0x100

    if-eqz v11, :cond_8

    iget-object v11, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyUsername:Ljava/lang/String;

    goto :goto_8

    :cond_8
    move-object/from16 v11, p10

    :goto_8
    and-int/lit16 v12, v1, 0x200

    if-eqz v12, :cond_9

    iget-object v12, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPassword:Ljava/lang/String;

    goto :goto_9

    :cond_9
    move-object/from16 v12, p11

    :goto_9
    and-int/lit16 v13, v1, 0x400

    if-eqz v13, :cond_a

    iget-object v13, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->userAgent:Ljava/lang/String;

    goto :goto_a

    :cond_a
    move-object/from16 v13, p12

    :goto_a
    and-int/lit16 v14, v1, 0x800

    if-eqz v14, :cond_b

    iget-object v14, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->notes:Ljava/lang/String;

    goto :goto_b

    :cond_b
    move-object/from16 v14, p13

    :goto_b
    and-int/lit16 v15, v1, 0x1000

    if-eqz v15, :cond_c

    iget-object v15, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->group:Ljava/lang/String;

    goto :goto_c

    :cond_c
    move-object/from16 v15, p14

    :goto_c
    move-object/from16 p1, v2

    and-int/lit16 v2, v1, 0x2000

    move-object/from16 p2, v3

    if-eqz v2, :cond_d

    iget-wide v2, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->createdAt:J

    goto :goto_d

    :cond_d
    move-wide/from16 v2, p15

    :goto_d
    and-int/lit16 v1, v1, 0x4000

    if-eqz v1, :cond_e

    iget-object v1, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->lastLoginAt:Ljava/lang/Long;

    move-object/from16 p18, v1

    goto :goto_e

    :cond_e
    move-object/from16 p18, p17

    :goto_e
    move-object/from16 p3, p2

    move-wide/from16 p16, v2

    move-wide/from16 p4, v4

    move/from16 p6, v6

    move-object/from16 p7, v7

    move-object/from16 p8, v8

    move-object/from16 p9, v9

    move-object/from16 p10, v10

    move-object/from16 p11, v11

    move-object/from16 p12, v12

    move-object/from16 p13, v13

    move-object/from16 p14, v14

    move-object/from16 p15, v15

    move-object/from16 p2, p1

    move-object/from16 p1, v0

    invoke-virtual/range {p1 .. p18}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->copy(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;)Lcom/dpan/kickmultiviewer/data/AccountEntity;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final component10()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPassword:Ljava/lang/String;

    return-object v0
.end method

.method public final component11()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->userAgent:Ljava/lang/String;

    return-object v0
.end method

.method public final component12()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->notes:Ljava/lang/String;

    return-object v0
.end method

.method public final component13()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->group:Ljava/lang/String;

    return-object v0
.end method

.method public final component14()J
    .locals 2

    iget-wide v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->createdAt:J

    return-wide v0
.end method

.method public final component15()Ljava/lang/Long;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->lastLoginAt:Ljava/lang/Long;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->avatarColor:J

    return-wide v0
.end method

.method public final component4()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->online:Z

    return v0
.end method

.method public final component5()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->channelUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyType:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyHost:Ljava/lang/String;

    return-object v0
.end method

.method public final component8()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPort:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component9()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyUsername:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;)Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .locals 19

    const-string v0, "id"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channelUrl"

    move-object/from16 v7, p6

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;

    move-wide/from16 v4, p3

    move/from16 v6, p5

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move-object/from16 v14, p13

    move-object/from16 v15, p14

    move-wide/from16 v16, p15

    move-object/from16 v18, p17

    invoke-direct/range {v1 .. v18}, Lcom/dpan/kickmultiviewer/data/AccountEntity;-><init>(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/dpan/kickmultiviewer/data/AccountEntity;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;

    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->id:Ljava/lang/String;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;->id:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->name:Ljava/lang/String;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;->name:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->avatarColor:J

    iget-wide v5, v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;->avatarColor:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_4

    return v2

    :cond_4
    iget-boolean v3, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->online:Z

    iget-boolean v4, v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;->online:Z

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->channelUrl:Ljava/lang/String;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;->channelUrl:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    return v2

    :cond_6
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyType:Ljava/lang/String;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyType:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v2

    :cond_7
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyHost:Ljava/lang/String;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyHost:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    return v2

    :cond_8
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPort:Ljava/lang/Integer;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPort:Ljava/lang/Integer;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    return v2

    :cond_9
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyUsername:Ljava/lang/String;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyUsername:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    return v2

    :cond_a
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPassword:Ljava/lang/String;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPassword:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    return v2

    :cond_b
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->userAgent:Ljava/lang/String;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;->userAgent:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    return v2

    :cond_c
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->notes:Ljava/lang/String;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;->notes:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    return v2

    :cond_d
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->group:Ljava/lang/String;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;->group:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    return v2

    :cond_e
    iget-wide v3, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->createdAt:J

    iget-wide v5, v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;->createdAt:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_f

    return v2

    :cond_f
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->lastLoginAt:Ljava/lang/Long;

    iget-object v1, v1, Lcom/dpan/kickmultiviewer/data/AccountEntity;->lastLoginAt:Ljava/lang/Long;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    return v2

    :cond_10
    return v0
.end method

.method public final getAvatarColor()J
    .locals 2

    .line 10
    iget-wide v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->avatarColor:J

    return-wide v0
.end method

.method public final getChannelUrl()Ljava/lang/String;
    .locals 1

    .line 12
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->channelUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getCreatedAt()J
    .locals 2

    .line 21
    iget-wide v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->createdAt:J

    return-wide v0
.end method

.method public final getGroup()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->group:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()Ljava/lang/String;
    .locals 1

    .line 8
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final getLastLoginAt()Ljava/lang/Long;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->lastLoginAt:Ljava/lang/Long;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 9
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getNotes()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->notes:Ljava/lang/String;

    return-object v0
.end method

.method public final getOnline()Z
    .locals 1

    .line 11
    iget-boolean v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->online:Z

    return v0
.end method

.method public final getProxyHost()Ljava/lang/String;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyHost:Ljava/lang/String;

    return-object v0
.end method

.method public final getProxyPassword()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPassword:Ljava/lang/String;

    return-object v0
.end method

.method public final getProxyPort()Ljava/lang/Integer;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPort:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getProxyType()Ljava/lang/String;
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyType:Ljava/lang/String;

    return-object v0
.end method

.method public final getProxyUsername()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyUsername:Ljava/lang/String;

    return-object v0
.end method

.method public final getUserAgent()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->userAgent:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 6

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->avatarColor:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->online:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->channelUrl:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyType:Ljava/lang/String;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyType:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyHost:Ljava/lang/String;

    if-nez v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyHost:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPort:Ljava/lang/Integer;

    if-nez v2, :cond_2

    move v2, v3

    goto :goto_2

    :cond_2
    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPort:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyUsername:Ljava/lang/String;

    if-nez v2, :cond_3

    move v2, v3

    goto :goto_3

    :cond_3
    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyUsername:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_3
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPassword:Ljava/lang/String;

    if-nez v2, :cond_4

    move v2, v3

    goto :goto_4

    :cond_4
    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPassword:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_4
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->userAgent:Ljava/lang/String;

    if-nez v2, :cond_5

    move v2, v3

    goto :goto_5

    :cond_5
    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->userAgent:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_5
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->notes:Ljava/lang/String;

    if-nez v2, :cond_6

    move v2, v3

    goto :goto_6

    :cond_6
    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->notes:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_6
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->group:Ljava/lang/String;

    if-nez v2, :cond_7

    move v2, v3

    goto :goto_7

    :cond_7
    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->group:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_7
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v4, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->createdAt:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->lastLoginAt:Ljava/lang/Long;

    if-nez v2, :cond_8

    goto :goto_8

    :cond_8
    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->lastLoginAt:Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v3

    :goto_8
    add-int/2addr v0, v3

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 19

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->id:Ljava/lang/String;

    iget-object v2, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->name:Ljava/lang/String;

    iget-wide v3, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->avatarColor:J

    iget-boolean v5, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->online:Z

    iget-object v6, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->channelUrl:Ljava/lang/String;

    iget-object v7, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyType:Ljava/lang/String;

    iget-object v8, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyHost:Ljava/lang/String;

    iget-object v9, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPort:Ljava/lang/Integer;

    iget-object v10, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyUsername:Ljava/lang/String;

    iget-object v11, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->proxyPassword:Ljava/lang/String;

    iget-object v12, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->userAgent:Ljava/lang/String;

    iget-object v13, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->notes:Ljava/lang/String;

    iget-object v14, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->group:Ljava/lang/String;

    move-object/from16 v16, v14

    iget-wide v14, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->createdAt:J

    move-wide/from16 v17, v14

    iget-object v14, v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;->lastLoginAt:Ljava/lang/Long;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "AccountEntity(id="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", avatarColor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", online="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", channelUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", proxyType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", proxyHost="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", proxyPort="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", proxyUsername="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", proxyPassword="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", userAgent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", notes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", group="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", createdAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v1, v17

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lastLoginAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

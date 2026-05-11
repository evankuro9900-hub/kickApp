.class public final Lcom/dpan/kickmultiviewer/ui/components/Surfaces;
.super Ljava/lang/Object;
.source "Common.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000c\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0013\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\u0006\u0010\u0007R\u0013\u0010\t\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\n\u0010\u0007R\u0013\u0010\u000b\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\u000c\u0010\u0007R\u0013\u0010\r\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\u000e\u0010\u0007R\u0013\u0010\u000f\u001a\u00020\u0005\u00a2\u0006\n\n\u0002\u0010\u0008\u001a\u0004\u0008\u0010\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/dpan/kickmultiviewer/ui/components/Surfaces;",
        "",
        "<init>",
        "()V",
        "card",
        "Landroidx/compose/ui/graphics/Color;",
        "getCard-0d7_KjU",
        "()J",
        "J",
        "raised",
        "getRaised-0d7_KjU",
        "outline",
        "getOutline-0d7_KjU",
        "outlineSubtle",
        "getOutlineSubtle-0d7_KjU",
        "ghostFill",
        "getGhostFill-0d7_KjU",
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

.field public static final INSTANCE:Lcom/dpan/kickmultiviewer/ui/components/Surfaces;

.field private static final card:J

.field private static final ghostFill:J

.field private static final outline:J

.field private static final outlineSubtle:J

.field private static final raised:J


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/components/Surfaces;

    invoke-direct {v0}, Lcom/dpan/kickmultiviewer/ui/components/Surfaces;-><init>()V

    sput-object v0, Lcom/dpan/kickmultiviewer/ui/components/Surfaces;->INSTANCE:Lcom/dpan/kickmultiviewer/ui/components/Surfaces;

    .line 150
    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->getInk800()J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/components/Surfaces;->card:J

    .line 151
    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->getInk700()J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/components/Surfaces;->raised:J

    .line 152
    sget-object v0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v1

    const/16 v7, 0xe

    const/4 v8, 0x0

    const v3, 0x3d75c28f    # 0.06f

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v1 .. v8}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/components/Surfaces;->outline:J

    .line 153
    sget-object v0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v1

    const v3, 0x3d23d70a    # 0.04f

    invoke-static/range {v1 .. v8}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/components/Surfaces;->outlineSubtle:J

    .line 154
    sget-object v0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v1

    invoke-static/range {v1 .. v8}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/components/Surfaces;->ghostFill:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getCard-0d7_KjU()J
    .locals 2

    .line 150
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/components/Surfaces;->card:J

    return-wide v0
.end method

.method public final getGhostFill-0d7_KjU()J
    .locals 2

    .line 154
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/components/Surfaces;->ghostFill:J

    return-wide v0
.end method

.method public final getOutline-0d7_KjU()J
    .locals 2

    .line 152
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/components/Surfaces;->outline:J

    return-wide v0
.end method

.method public final getOutlineSubtle-0d7_KjU()J
    .locals 2

    .line 153
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/components/Surfaces;->outlineSubtle:J

    return-wide v0
.end method

.method public final getRaised-0d7_KjU()J
    .locals 2

    .line 151
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/components/Surfaces;->raised:J

    return-wide v0
.end method

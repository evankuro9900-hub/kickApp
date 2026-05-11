.class public final synthetic Lkotlin/jvm/internal/KTypeParameterBase$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lkotlin/jvm/internal/KTypeParameterBase;"
    method = "javaContainingDeclaration_delegate$lambda$0"
    proto = "(Lkotlin/jvm/internal/KTypeParameterBase;)Ljava/lang/reflect/GenericDeclaration;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/internal/KTypeParameterBase;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/KTypeParameterBase;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkotlin/jvm/internal/KTypeParameterBase$$ExternalSyntheticLambda0;->f$0:Lkotlin/jvm/internal/KTypeParameterBase;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lkotlin/jvm/internal/KTypeParameterBase$$ExternalSyntheticLambda0;->f$0:Lkotlin/jvm/internal/KTypeParameterBase;

    invoke-static {v0}, Lkotlin/jvm/internal/KTypeParameterBase;->javaContainingDeclaration_delegate$lambda$0(Lkotlin/jvm/internal/KTypeParameterBase;)Ljava/lang/reflect/GenericDeclaration;

    move-result-object v0

    return-object v0
.end method

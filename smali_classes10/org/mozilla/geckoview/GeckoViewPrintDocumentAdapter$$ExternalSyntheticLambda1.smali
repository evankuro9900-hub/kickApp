.class public final synthetic Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;"
    method = "lambda$onWrite$1"
    proto = "(Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;Ljava/io/File;)Lorg/mozilla/geckoview/GeckoResult;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;

.field public final synthetic f$1:Landroid/os/ParcelFileDescriptor;

.field public final synthetic f$2:Landroid/print/PrintDocumentAdapter$WriteResultCallback;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;

    iput-object p2, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda1;->f$1:Landroid/os/ParcelFileDescriptor;

    iput-object p3, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda1;->f$2:Landroid/print/PrintDocumentAdapter$WriteResultCallback;

    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda1;->f$0:Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda1;->f$1:Landroid/os/ParcelFileDescriptor;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter$$ExternalSyntheticLambda1;->f$2:Landroid/print/PrintDocumentAdapter$WriteResultCallback;

    check-cast p1, Ljava/io/File;

    invoke-static {v0, v1, v2, p1}, Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;->$r8$lambda$e-WrbmzkoOQYZ9mY25feYHwwzm0(Lorg/mozilla/geckoview/GeckoViewPrintDocumentAdapter;Landroid/os/ParcelFileDescriptor;Landroid/print/PrintDocumentAdapter$WriteResultCallback;Ljava/io/File;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.class final Lcom/google/android/gms/internal/fido/zzby;
.super Lcom/google/android/gms/internal/fido/zzbs;
.source "com.google.android.gms:play-services-fido@@21.2.0"


# instance fields
.field private final zza:Lcom/google/android/gms/internal/fido/zzcb;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/fido/zzcb;I)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Lcom/google/android/gms/internal/fido/zzcb;->size()I

    move-result v0

    invoke-direct {p0, v0, p2}, Lcom/google/android/gms/internal/fido/zzbs;-><init>(II)V

    iput-object p1, p0, Lcom/google/android/gms/internal/fido/zzby;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    return-void
.end method


# virtual methods
.method protected final zza(I)Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/fido/zzby;->zza:Lcom/google/android/gms/internal/fido/zzcb;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/fido/zzcb;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

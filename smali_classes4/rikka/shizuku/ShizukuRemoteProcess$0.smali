.class public final synthetic Lrikka/shizuku/ShizukuRemoteProcess$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lrikka/shizuku/ShizukuRemoteProcess;"
    method = "lambda$new$0"
    proto = "()V"
.end annotation


# instance fields
.field public final synthetic f$0:Lrikka/shizuku/ShizukuRemoteProcess;


# direct methods
.method public synthetic constructor <init>(Lrikka/shizuku/ShizukuRemoteProcess;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrikka/shizuku/ShizukuRemoteProcess$0;->f$0:Lrikka/shizuku/ShizukuRemoteProcess;

    return-void
.end method


# virtual methods
.method public final binderDied()V
    .registers 2

    iget-object v0, p0, Lrikka/shizuku/ShizukuRemoteProcess$0;->f$0:Lrikka/shizuku/ShizukuRemoteProcess;

    invoke-virtual {v0}, Lrikka/shizuku/ShizukuRemoteProcess;->lambda$new$0$rikka-shizuku-ShizukuRemoteProcess()V

    return-void
.end method

###### Class rikka.shizuku.ShizukuRemoteProcess.AnonymousClass1 (rikka.shizuku.ShizukuRemoteProcess$1)

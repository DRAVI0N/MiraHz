.class public final Lcom/rrs/dravion/views/PermissionsActivity$1;
.super Ljava/lang/Object;
.source "PermissionsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/rrs/dravion/views/PermissionsActivity;


# direct methods
.method public constructor <init>(Lcom/rrs/dravion/views/PermissionsActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rrs/dravion/views/PermissionsActivity$1;->a:Lcom/rrs/dravion/views/PermissionsActivity;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/rrs/dravion/views/PermissionsActivity$1;->a:Lcom/rrs/dravion/views/PermissionsActivity;

    invoke-virtual {v0}, Lcom/rrs/dravion/views/PermissionsActivity;->refreshStatuses()V

    return-void
.end method

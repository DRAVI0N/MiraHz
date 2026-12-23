.class public Lcom/google/android/material/button/MaterialButtonToggleGroup$d;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/material/button/MaterialButtonToggleGroup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# static fields
.field public static final e:Lj2/c;


# instance fields
.field public a:Lj2/c;

.field public b:Lj2/c;

.field public c:Lj2/c;

.field public d:Lj2/c;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lj2/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lj2/a;-><init>(F)V

    sput-object v0, Lcom/google/android/material/button/MaterialButtonToggleGroup$d;->e:Lj2/c;

    return-void
.end method

.method public constructor <init>(Lj2/c;Lj2/c;Lj2/c;Lj2/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup$d;->a:Lj2/c;

    iput-object p3, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup$d;->b:Lj2/c;

    iput-object p4, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup$d;->c:Lj2/c;

    iput-object p2, p0, Lcom/google/android/material/button/MaterialButtonToggleGroup$d;->d:Lj2/c;

    return-void
.end method

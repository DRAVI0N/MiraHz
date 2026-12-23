.class public final Ly1/a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ly1/a$b;,
        Ly1/a$c;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Ly1/a;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final d:Ly1/s;

.field public final e:Ly1/s;

.field public final f:Ly1/a$c;

.field public g:Ly1/s;

.field public final h:I

.field public final i:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ly1/a$a;

    invoke-direct {v0}, Ly1/a$a;-><init>()V

    sput-object v0, Ly1/a;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ly1/s;Ly1/s;Ly1/a$c;Ly1/s;Ly1/a$a;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly1/a;->d:Ly1/s;

    iput-object p2, p0, Ly1/a;->e:Ly1/s;

    iput-object p4, p0, Ly1/a;->g:Ly1/s;

    iput-object p3, p0, Ly1/a;->f:Ly1/a$c;

    if-eqz p4, :cond_1

    .line 2
    iget-object p3, p1, Ly1/s;->d:Ljava/util/Calendar;

    iget-object p5, p4, Ly1/s;->d:Ljava/util/Calendar;

    invoke-virtual {p3, p5}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result p3

    if-gtz p3, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "start Month cannot be after current Month"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    if-eqz p4, :cond_3

    .line 4
    iget-object p3, p4, Ly1/s;->d:Ljava/util/Calendar;

    iget-object p4, p2, Ly1/s;->d:Ljava/util/Calendar;

    invoke-virtual {p3, p4}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result p3

    if-gtz p3, :cond_2

    goto :goto_1

    .line 5
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "current Month cannot be after end Month"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_1
    invoke-virtual {p1, p2}, Ly1/s;->p(Ly1/s;)I

    move-result p3

    add-int/lit8 p3, p3, 0x1

    iput p3, p0, Ly1/a;->i:I

    iget p2, p2, Ly1/s;->f:I

    iget p1, p1, Ly1/s;->f:I

    sub-int/2addr p2, p1

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Ly1/a;->h:I

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Ly1/a;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Ly1/a;

    iget-object v1, p0, Ly1/a;->d:Ly1/s;

    iget-object v3, p1, Ly1/a;->d:Ly1/s;

    invoke-virtual {v1, v3}, Ly1/s;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Ly1/a;->e:Ly1/s;

    iget-object v3, p1, Ly1/a;->e:Ly1/s;

    invoke-virtual {v1, v3}, Ly1/s;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Ly1/a;->g:Ly1/s;

    iget-object v3, p1, Ly1/a;->g:Ly1/s;

    .line 1
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2
    iget-object p0, p0, Ly1/a;->f:Ly1/a$c;

    iget-object p1, p1, Ly1/a;->f:Ly1/a$c;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    return v0
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Ly1/a;->d:Ly1/s;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Ly1/a;->e:Ly1/s;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Ly1/a;->g:Ly1/s;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-object p0, p0, Ly1/a;->f:Ly1/a$c;

    const/4 v1, 0x3

    aput-object p0, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    iget-object p2, p0, Ly1/a;->d:Ly1/s;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    iget-object p2, p0, Ly1/a;->e:Ly1/s;

    invoke-virtual {p1, p2, v0}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    iget-object p2, p0, Ly1/a;->g:Ly1/s;

    invoke-virtual {p1, p2, v0}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    iget-object p0, p0, Ly1/a;->f:Ly1/a$c;

    invoke-virtual {p1, p0, v0}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method

.class public Lcom/rrs/dravion/ui/DravionNoSwipePager;
.super Landroidx/viewpager/widget/ViewPager;
.source "DravionNoSwipePager.java"

# Fix45: pager pages switch only via dock (instant setCurrentItem).
# Swipe-dragging showed both pages overlapping (ghosting).

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    # Fix46: bundled ViewPager only defines <init>(Context, AttributeSet).
    const/4 v0, 0x0
    invoke-direct {p0, p1, v0}, Landroidx/viewpager/widget/ViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    invoke-direct {p0, p1, p2}, Landroidx/viewpager/widget/ViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3
    const/4 v0, 0x0
    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3
    const/4 v0, 0x0
    return v0
.end method

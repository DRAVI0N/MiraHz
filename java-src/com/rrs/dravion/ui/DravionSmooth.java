
package com.rrs.dravion.ui;
import android.app.Activity; import android.content.Intent; import android.app.Dialog; import android.animation.ValueAnimator; import android.content.Context; import android.content.pm.ApplicationInfo;
import android.graphics.drawable.Drawable; import android.os.Handler; import android.os.Looper;
import android.util.LruCache; import android.view.Display; import android.view.View; import android.view.ViewGroup;
import android.view.Window; import android.view.WindowManager; import android.view.animation.DecelerateInterpolator;
import android.view.inputmethod.InputMethodManager; import android.widget.EditText; import android.widget.FrameLayout;
import android.widget.ImageView; import android.widget.TextView; import android.widget.LinearLayout; import android.graphics.Typeface; import android.graphics.drawable.GradientDrawable; import java.util.*;
import java.lang.reflect.Field; import java.util.concurrent.ExecutorService; import java.util.concurrent.Executors;
/** Fix209 smoothness: own-window 120Hz, exact motion timings, in-app page host, icon cache. */
public final class DravionSmooth {
  public static final long PAGE_MS=250, TAB_MS=200, PRESS_MS=100, SHEET_MS=250;
  private static final LruCache<String,Drawable> ICONS=new LruCache<>(192);
  private static final ExecutorService ICON_POOL=Executors.newFixedThreadPool(3);
  private static final Handler MAIN=new Handler(Looper.getMainLooper());
  private static View inAppPage; private static CharSequence savedTitle; private static int savedSearchVis=-1,savedChipsVis=-1,savedServiceVis=-1;
  private DravionSmooth(){}
  public static void request120(Activity a){ if(a==null)return; try{
    Display d=a.getDisplay(); if(d==null)return; Display.Mode best=null;
    for(Display.Mode m:d.getSupportedModes()){ if(m.getRefreshRate()>=119f&&(best==null||m.getRefreshRate()>best.getRefreshRate()))best=m; }
    if(best==null)return; Window w=a.getWindow(); if(w==null)return;
    WindowManager.LayoutParams lp=w.getAttributes(); lp.preferredDisplayModeId=best.getModeId();
    try{ Field f=WindowManager.LayoutParams.class.getField("preferredRefreshRate"); f.setFloat(lp,120f);}catch(Throwable ignored){}
    w.setAttributes(lp);
  }catch(Throwable ignored){} }
  public static void pageIn(View v){ if(v==null)return; v.animate().cancel();
    float dx=Math.max(48f,v.getWidth()*0.18f); v.setAlpha(0f); v.setTranslationX(dx);
    v.animate().alpha(1f).translationX(0f).setDuration(PAGE_MS).setInterpolator(new DecelerateInterpolator()).start(); }
  public static void fadeThrough(View v){ if(v==null)return; v.animate().cancel(); v.setAlpha(0f); v.setTranslationX(0f);
    v.animate().alpha(1f).setDuration(TAB_MS).setInterpolator(new DecelerateInterpolator()).start(); }
  public static void press(View v,boolean down){ if(v==null)return; float s=down?0.97f:1f;
    v.animate().scaleX(s).scaleY(s).setDuration(PRESS_MS).setInterpolator(new DecelerateInterpolator()).start(); }
  public static void sheetIn(View v){ if(v==null)return; v.animate().cancel(); v.setAlpha(0f);
    v.setTranslationY(Math.max(64f,v.getHeight()*0.25f));
    v.animate().alpha(1f).translationY(0f).setDuration(SHEET_MS).setInterpolator(new DecelerateInterpolator()).start(); }
  public static void noAutoFocus(final EditText e){ if(e==null)return; e.setFocusable(false); e.setFocusableInTouchMode(false); e.clearFocus();
    e.setOnClickListener(v->{ e.setFocusable(true); e.setFocusableInTouchMode(true); e.requestFocus();
      InputMethodManager imm=(InputMethodManager)e.getContext().getSystemService(Context.INPUT_METHOD_SERVICE);
      if(imm!=null)imm.showSoftInput(e,InputMethodManager.SHOW_IMPLICIT); }); }
  public static void loadIcon(final ImageView iv,final String pkg,Drawable fallback){ if(iv==null||pkg==null)return;
    Drawable c=ICONS.get(pkg); iv.setTag(pkg); if(c!=null){iv.setImageDrawable(c);return;} if(fallback!=null)iv.setImageDrawable(fallback);
    final Context ctx=iv.getContext().getApplicationContext();
    ICON_POOL.execute(()->{ try{ ApplicationInfo ai=ctx.getPackageManager().getApplicationInfo(pkg,0);
      final Drawable d=ai.loadIcon(ctx.getPackageManager()); if(d==null)return; ICONS.put(pkg,d);
      MAIN.post(()->{ if(pkg.equals(iv.getTag()))iv.setImageDrawable(d); }); }catch(Throwable ignored){} }); }
  public static Drawable cachedIcon(String pkg){ return pkg==null?null:ICONS.get(pkg); }
  public static void putIcon(String pkg,Drawable d){ if(pkg!=null&&d!=null)ICONS.put(pkg,d); }
  private static View find(Activity a,String name){ int id=a.getResources().getIdentifier(name,"id",a.getPackageName()); return id==0?null:a.findViewById(id); }
  /** Show content as in-app page: header+dock fixed (existing layout children), only content slides/fades. */
  public static boolean showInAppPage(Activity a,View content,String title){ if(a==null||content==null)return false;
    try{ View root=find(a,"dr_main_root"); View header=find(a,"dr_header"); View dock=find(a,"dr_dock");
      if(!(root instanceof ViewGroup))return false; closeInAppPageNow(a);
      FrameLayout page=new FrameLayout(a); page.setTag("dr_inapp_page209");
      int bg=0; try{bg=DravionUi.color(a,"drWindow",0xFFF6F8EE);}catch(Throwable ignored){}
      if(bg!=0)page.setBackgroundColor(bg);
      page.addView(content,new FrameLayout.LayoutParams(-1,-1));
      int top=header!=null?header.getBottom()+dp(a,8):dp(a,150);
      int bottom=dock!=null?Math.max(dp(a,96),root.getHeight()-dock.getTop()+dp(a,8)):dp(a,96);
      FrameLayout.LayoutParams lp=new FrameLayout.LayoutParams(-1,-1);
      // CoordinatorLayout params via margins on generic LayoutParams
      ViewGroup.MarginLayoutParams mlp=new ViewGroup.MarginLayoutParams(-1,-1);
      mlp.topMargin=top; mlp.bottomMargin=bottom;
      int idx=((ViewGroup)root).getChildCount();
      if(header!=null)idx=((ViewGroup)root).indexOfChild(header);
      ((ViewGroup)root).addView(page,idx,mlp); inAppPage=page;
      View t=find(a,"dr_page_title"); if(t instanceof TextView){savedTitle=((TextView)t).getText(); ((TextView)t).setText(title);}
      savedSearchVis=vis(a,"dr_search_row",View.GONE); savedChipsVis=vis(a,"dr_chips_scroll",View.GONE); savedServiceVis=vis(a,"dr_service_button",View.GONE);
      pageIn(page); request120(a); return true;
    }catch(Throwable t){ return false; } }
  private static int vis(Activity a,String n,int v){ View x=find(a,n); if(x==null)return -1; int old=x.getVisibility(); x.setVisibility(v); return old; }
  private static void restoreVis(Activity a,String n,int v){ View x=find(a,n); if(x!=null&&v>=0)x.setVisibility(v); }
  public static boolean isInAppPageOpen(){ return inAppPage!=null&&inAppPage.getParent()!=null; }
  public static boolean closeInAppPage(Activity a){ if(!isInAppPageOpen())return false; final View p=inAppPage; inAppPage=null;
    restoreHeader(a); p.animate().cancel();
    p.animate().alpha(0f).translationX(Math.max(48f,p.getWidth()*0.18f)).setDuration(PAGE_MS)
      .setInterpolator(new DecelerateInterpolator()).withEndAction(()->{ ViewGroup par=(ViewGroup)p.getParent(); if(par!=null)par.removeView(p); }).start();
    return true; }
  public static void closeInAppPageNow(Activity a){ if(inAppPage!=null){ ViewGroup par=(ViewGroup)inAppPage.getParent(); if(par!=null)par.removeView(inAppPage); inAppPage=null; restoreHeader(a);} }
  private static void restoreHeader(Activity a){ if(a==null)return; View t=find(a,"dr_page_title");
    if(t instanceof TextView&&savedTitle!=null)((TextView)t).setText(savedTitle);
    restoreVis(a,"dr_search_row",savedSearchVis); restoreVis(a,"dr_chips_scroll",savedChipsVis); restoreVis(a,"dr_service_button",savedServiceVis); }
  private static String lastThemeLog;
  public static synchronized boolean shouldLogTheme(String s){ if(s!=null&&s.equals(lastThemeLog))return false; lastThemeLog=s; return true; }
  public static void sheetDialog(Dialog d){ if(d==null||d.getWindow()==null)return; try{
    final Window w=d.getWindow(); w.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
    ValueAnimator va=ValueAnimator.ofFloat(0f,0.45f); va.setDuration(SHEET_MS); va.setInterpolator(new DecelerateInterpolator());
    va.addUpdateListener(a->{ WindowManager.LayoutParams lp=w.getAttributes(); lp.dimAmount=(Float)a.getAnimatedValue(); w.setAttributes(lp); }); va.start();
    View decor=w.getDecorView(); if(decor!=null)sheetIn(decor);
  }catch(Throwable ignored){} }
  private static final ArrayList<View> DIAG_POOL=new ArrayList<>();
  public static void stashDiag(LinearLayout box){ if(box==null)return; DIAG_POOL.clear();
    for(int i=0;i<box.getChildCount();i++){ View c=box.getChildAt(i); if(c instanceof LinearLayout&&((LinearLayout)c).getChildCount()>=2)DIAG_POOL.add(c); } }
  private static String rf(Object r,String n){ try{ Object v=r.getClass().getDeclaredField(n).get(r); return v==null?"":String.valueOf(v);}catch(Throwable e){return "";} }
  private static int ri(Object r,String n){ try{ return r.getClass().getDeclaredField(n).getInt(r);}catch(Throwable e){return 0;} }
  /** Recycled diagnostics rows: reuse pooled row views, newest first, max 300. */
  private static String lastDiagSig;
  public static void renderDiag(Activity a,LinearLayout box,List<?> rows){ if(a==null||box==null||rows==null)return;
    String sig=rows.size()+"|c"+DravionUi.color(a,"colorOnBackground",0xFF000000)+"|"+"|"+(rows.isEmpty()?"":rf(rows.get(rows.size()-1),"time")+rf(rows.get(rows.size()-1),"msg"))+"|"+(rows.isEmpty()?"":rf(rows.get(0),"time"));
    if(sig.equals(lastDiagSig)&&box.getChildCount()==Math.min(300,rows.size())){DIAG_POOL.clear();return;} lastDiagSig=sig;
    int n=Math.min(300,rows.size()); int poolIdx=0;
    for(int i=0;i<n;i++){ Object r=rows.get(rows.size()-1-i);
      LinearLayout row; TextView badge,head,msg;
      if(poolIdx<DIAG_POOL.size()){ row=(LinearLayout)DIAG_POOL.get(poolIdx++);
        badge=(TextView)row.getChildAt(0); LinearLayout texts=(LinearLayout)row.getChildAt(1);
        head=(TextView)texts.getChildAt(0); msg=(TextView)texts.getChildAt(1);
      } else { row=new LinearLayout(a); row.setOrientation(LinearLayout.HORIZONTAL); row.setPadding(dp(a,4),dp(a,6),dp(a,4),dp(a,6));
        badge=new TextView(a); badge.setGravity(17); badge.setTextColor(0xFFFFFFFF); badge.setTypeface(Typeface.DEFAULT_BOLD); badge.setTextSize(13);
        LinearLayout.LayoutParams bl=new LinearLayout.LayoutParams(dp(a,36),dp(a,36)); bl.setMargins(0,0,dp(a,10),0); badge.setLayoutParams(bl); row.addView(badge);
        LinearLayout texts=new LinearLayout(a); texts.setOrientation(LinearLayout.VERTICAL);
        texts.setLayoutParams(new LinearLayout.LayoutParams(0,-2,1f));
        head=new TextView(a); head.setTextSize(12); head.setTypeface(Typeface.DEFAULT_BOLD);
        msg=new TextView(a); msg.setTextSize(13); msg.setTypeface(Typeface.MONOSPACE); msg.setTextIsSelectable(true);
        texts.addView(head); texts.addView(msg); row.addView(texts); }
      int lvl=ri(r,"level"); String[] letters={"D","I","W","E"}; int[] cols={0xFF3B6EA5,0xFF5B8C3E,0xFFB7791F,0xFFC0392B};
      int li=Math.max(0,Math.min(3,lvl)); badge.setText(letters[li]);
      GradientDrawable gd=new GradientDrawable(); gd.setShape(GradientDrawable.RECTANGLE); gd.setCornerRadius(dp(a,8)); gd.setColor(cols[li]); badge.setBackground(gd);
      head.setText(rf(r,"tag")+"  "+rf(r,"time")); msg.setText(rf(r,"msg"));
      head.setTextColor(DravionUi.color(a,"drMuted",0xFF888888)); msg.setTextColor(DravionUi.color(a,"colorOnBackground",0xFF000000)); // Fix213
      if(row.getParent()!=null)((ViewGroup)row.getParent()).removeView(row);
      box.addView(row); }
    DIAG_POOL.clear(); }
  public static boolean interceptStart(Activity a,Intent in){ if(a==null||in==null||in.getComponent()==null)return false;
    String cn=in.getComponent().getClassName(); if(cn==null)return false;
    if(cn.endsWith("DiagnosticsActivity"))return openDiagnostics(a,in.getStringExtra("dr_page_mode"));
    if(cn.endsWith("CategoryDetailActivity"))return openCategory(a,in.getSerializableExtra("category"));
    return false; }
  public static boolean openDiagnostics(Activity a,String mode){ try{
    Class<?> c=Class.forName("com.rrs.dravion.views.DiagnosticsActivity");
    View v=(View)c.getMethod("buildInApp209",Activity.class,String.class).invoke(null,a,mode==null?"diagnostics":mode);
    String title="backup".equals(mode)?"Backup":"rules".equals(mode)?"Rules":"Diagnostics";
    return v!=null&&showInAppPage(a,v,title); }catch(Throwable t){ return false; } }
  public static boolean openCategory(Activity a,Object cat){ if(cat==null)return false; try{
    Class<?> c=Class.forName("com.rrs.dravion.views.CategoryDetailActivity");
    View v=(View)c.getMethod("buildInApp209",Activity.class,Object.class).invoke(null,a,cat);
    String title="Category"; try{ int res=cat.getClass().getField("d").getInt(cat); title=a.getString(res);}catch(Throwable ignored){}
    return v!=null&&showInAppPage(a,v,title); }catch(Throwable t){ return false; } }
  public static boolean handleResult(int req,int res,Intent data){ try{
    Class<?> c=Class.forName("com.rrs.dravion.views.DiagnosticsActivity");
    Object r=c.getMethod("handleResult209",int.class,int.class,Intent.class).invoke(null,req,res,data);
    return Boolean.TRUE.equals(r); }catch(Throwable t){ return false; } }
  private static int dp(Context c,int v){ return Math.round(v*c.getResources().getDisplayMetrics().density); }
}

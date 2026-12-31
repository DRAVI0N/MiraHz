package com.rrs.dravion;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;

import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/**
 * 0.12.1: ONE category resolver for the whole app (engine + UI used to
 * keep two copies that disagreed: the UI returned null for undefined
 * apps while the engine said "Others", so the rate sheet hid the
 * category line for exactly the apps the Others rate applied to).
 *
 * Precedence, highest first:
 *   1. Manual choice the user made in the App List (always wins).
 *   2. Built-in known-apps list below (famous apps whose manifest
 *      category is missing or wrong still land correctly).
 *   3. Manifest category (ApplicationInfo.category).
 *   4. Package/label word guess, only when the manifest category is
 *      undefined (conservative whole-token matching).
 *   5. "Others".
 * Accessibility-category apps map to Others (standing user order:
 * no Accessibility category).
 */
public final class Categories {
    private Categories() {}

    public static final List<String> CATEGORIES = Collections.unmodifiableList(Arrays.asList(
            "Games", "Audio", "Video", "Image", "Social", "News", "Maps",
            "Productivity", "Others"));

    /** Manual per-app category choices (package -> category name). */
    public static SharedPreferences manualPrefs(Context c) {
        return c.getSharedPreferences("manual_categories", Context.MODE_PRIVATE);
    }

    public static String manualCategory(Context c, String pkg) {
        try {
            String v = Prefs.stringSafe(manualPrefs(c), pkg, null);
            return v != null && CATEGORIES.contains(v) ? v : null;
        } catch (Exception e) {
            return null;
        }
    }

    /** category == null clears the manual choice (back to automatic). */
    public static void setManualCategory(Context c, String pkg, String category) {
        if (category == null || !CATEGORIES.contains(category)) {
            manualPrefs(c).edit().remove(pkg).apply();
        } else {
            manualPrefs(c).edit().putString(pkg, category).apply();
        }
    }

    /**
     * Resolve from parts already in hand (no PackageManager re-query).
     * manifestCategory is ApplicationInfo.category; label may be null.
     */
    public static String resolve(String manual, String pkg, String label,
                                 int manifestCategory) {
        if (manual != null && CATEGORIES.contains(manual)) return manual;
        String known = pkg != null ? KNOWN.get(pkg) : null;
        if (known != null) return known;
        String fromManifest = fromManifest(manifestCategory);
        if (fromManifest != null) return fromManifest;
        String guessed = guess(pkg, label);
        return guessed != null ? guessed : "Others";
    }

    /** Automatic category only (what "Automatic" in the picker means). */
    public static String automatic(String pkg, String label, int manifestCategory) {
        return resolve(null, pkg, label, manifestCategory);
    }

    /** UI app-list path: uses the ApplicationInfo already loaded. */
    public static String forApp(Context c, ApplicationInfo ai, String label) {
        return resolve(manualCategory(c, ai.packageName), ai.packageName,
                label, ai.category);
    }

    /**
     * Engine path by package name. Returns null only when the package
     * is not installed and has no manual/known category, so the
     * engine keeps its old "unknown app -> Auto" behaviour.
     */
    public static String categoryName(Context c, String pkg) {
        String manual = manualCategory(c, pkg);
        if (manual != null) return manual;
        try {
            ApplicationInfo ai = c.getPackageManager().getApplicationInfo(pkg, 0);
            String label = null;
            // Label only needed for the guess step; skip the load when
            // known/manifest already decides.
            if (!KNOWN.containsKey(pkg) && fromManifest(ai.category) == null) {
                try {
                    label = c.getPackageManager().getApplicationLabel(ai).toString();
                } catch (Exception ignored) {}
            }
            return resolve(null, pkg, label, ai.category);
        } catch (Exception e) {
            return KNOWN.get(pkg);
        }
    }

    private static String fromManifest(int category) {
        switch (category) {
            case ApplicationInfo.CATEGORY_GAME: return "Games";
            case ApplicationInfo.CATEGORY_AUDIO: return "Audio";
            case ApplicationInfo.CATEGORY_VIDEO: return "Video";
            case ApplicationInfo.CATEGORY_IMAGE: return "Image";
            case ApplicationInfo.CATEGORY_SOCIAL: return "Social";
            case ApplicationInfo.CATEGORY_NEWS: return "News";
            case ApplicationInfo.CATEGORY_MAPS: return "Maps";
            case ApplicationInfo.CATEGORY_PRODUCTIVITY: return "Productivity";
            default: return null; // undefined / accessibility / unknown
        }
    }

    // ------------------------------------------------------------------
    // Word guess (manifest undefined only). Whole-token match on the
    // package segments and the label words; a token may also start or
    // end with a long keyword ("musicplayer", "camerapro"). Short or
    // ambiguous words are deliberately absent to avoid false hits.
    // ------------------------------------------------------------------
    private static final Map<String, Set<String>> GUESS = new HashMap<>();
    static {
        guessWords("Games", "game", "games", "gaming", "racing", "football",
                "cricket", "puzzle", "shooter", "battle", "arena", "quest",
                "chess", "ludo", "casino", "rummy", "slots", "arcade");
        guessWords("Audio", "music", "audio", "podcast", "podcasts", "radio",
                "player", "songs", "spotify", "equalizer", "recorder",
                "voice", "sound", "tunes", "melody");
        guessWords("Video", "video", "videos", "movie", "movies", "stream",
                "streaming", "cinema", "reels", "shorts", "ott", "series",
                "anime", "drama", "watch");
        guessWords("Image", "camera", "photo", "photos", "gallery", "image",
                "images", "editor", "wallpaper", "wallpapers", "selfie",
                "snap", "picture", "pictures", "drawing", "paint");
        guessWords("Social", "chat", "chats", "messenger", "message",
                "messages", "social", "dating", "meet", "call", "calls",
                "videochat", "community");
        guessWords("News", "news", "newspaper", "headlines", "magazine",
                "daily", "times", "journal", "press");
        guessWords("Maps", "maps", "map", "navigation", "navigator", "gps",
                "travel", "trip", "flights", "flight", "hotel", "hotels",
                "taxi", "cab", "ride", "rides", "delivery", "food",
                "weather", "compass", "location");
        guessWords("Productivity", "bank", "banking", "wallet", "payment",
                "payments", "finance", "money", "mail", "email", "calendar",
                "notes", "note", "office", "docs", "document", "documents",
                "sheet", "sheets", "slides", "browser", "chrome", "shop",
                "shopping", "store", "market", "fitness", "health",
                "workout", "education", "learn", "learning", "study",
                "school", "class", "classes", "scanner", "pdf", "files",
                "file", "manager", "calculator", "translate", "translator",
                "keyboard", "vpn", "antivirus", "cleaner", "backup",
                "password", "authenticator");
    }
    private static void guessWords(String category, String... words) {
        GUESS.put(category, new HashSet<>(Arrays.asList(words)));
    }
    // Checked in this order so a strong signal beats a weak one
    // (e.g. "videochat" is Social before Video sees "video").
    private static final String[] GUESS_ORDER = {
            "Social", "Games", "News", "Maps", "Image", "Audio", "Video",
            "Productivity"};

    static String guess(String pkg, String label) {
        Set<String> tokens = new HashSet<>();
        if (pkg != null) {
            for (String seg : pkg.toLowerCase(Locale.US).split("[._]")) {
                if (!seg.isEmpty()) tokens.add(seg);
            }
        }
        if (label != null) {
            for (String w : label.toLowerCase(Locale.US).split("[^a-z0-9]+")) {
                if (!w.isEmpty()) tokens.add(w);
            }
        }
        for (String category : GUESS_ORDER) {
            for (String token : tokens) {
                for (String kw : GUESS.get(category)) {
                    if (token.equals(kw)) return category;
                    // Long keywords may be glued inside a package
                    // segment ("musicplayer"); short ones never match
                    // partially, so "map" cannot hit "maple" style names
                    // unless the whole token is the word itself.
                    if (kw.length() >= 5 && token.length() > kw.length()
                            && (token.startsWith(kw) || token.endsWith(kw))) {
                        return category;
                    }
                }
            }
        }
        return null;
    }

    // ------------------------------------------------------------------
    // Known apps (original list, package-name based). Famous apps that
    // often ship without a manifest category, or with a wrong one.
    // ------------------------------------------------------------------
    private static final Map<String, String> KNOWN = new HashMap<>();
    static {
        // Games
        known("Games",
                "com.dts.freefireth", "com.dts.freefiremax",
                "com.tencent.ig", "com.pubg.imobile", "com.pubg.krmobile",
                "com.activision.callofduty.shooter",
                "com.activision.callofduty.warzone",
                "com.mojang.minecraftpe", "com.roblox.client",
                "com.supercell.clashofclans", "com.supercell.clashroyale",
                "com.supercell.brawlstars", "com.miHoYo.GenshinImpact",
                "com.riotgames.league.wildrift", "com.mobile.legends",
                "com.ea.gp.fifamobile", "com.konami.pesam",
                "com.garena.game.codm", "com.garena.game.kgid",
                "com.king.candycrushsaga", "com.rovio.angrybirds",
                "com.outfit7.mytalkingtomfree", "com.igg.android.lordsmobile",
                "com.lilithgame.rok.gp", "com.netease.lztgglobal",
                "com.epicgames.fortnite", "com.nianticlabs.pokemongo",
                "com.dream11.fantasycricket.football.kabaddi",
                "com.mpl.androidapp", "com.winzo.app",
                "com.sybo.subwaysurf", "com.kiloo.subwaysurf",
                "com.imangi.templerun2", "com.halfbrick.fruitninja",
                "com.miniclip.eightballpool", "com.zynga.words",
                "com.ea.game.pvzfree_row", "com.gameloft.android.ANMP.GloftA8HM",
                "com.tencent.tmgp.sgame", "com.netease.onmyoji",
                "com.bandainamcoent.dblegends_ww", "com.square_enix.android_googleplay.FFBEWW");
        // Social / chat
        known("Social",
                "com.whatsapp", "com.whatsapp.w4b", "org.telegram.messenger",
                "org.thoughtcrime.securesms", "com.facebook.katana",
                "com.facebook.orca", "com.instagram.android",
                "com.instagram.lite", "com.twitter.android",
                "com.snapchat.android", "com.discord", "com.linkedin.android",
                "com.pinterest", "com.reddit.frontpage",
                "com.zhiliaoapp.musically", "com.ss.android.ugc.trill",
                "jp.naver.line.android", "com.viber.voip",
                "com.skype.raider", "us.zoom.videomeetings",
                "com.google.android.apps.meetings",
                "com.google.android.talk", "com.truecaller",
                "com.bumble.app", "com.tinder", "co.hinge.app",
                "com.quora.android", "com.tumblr", "com.vkontakte.android",
                "com.tencent.mm", "com.tencent.mobileqq",
                "com.kakao.talk", "com.imo.android.imoim",
                "com.gbwhatsapp", "com.yowhatsapp", "com.fmwhatsapp",
                "org.telegram.messenger.web", "com.threema.app",
                "com.wire", "com.element.android", "com.beeper.android",
                "com.threads.android", "com.instagram.barcelona");
        // Video
        known("Video",
                "com.google.android.youtube", "com.google.android.apps.youtube.kids",
                "app.revanced.android.youtube", "com.netflix.mediaclient",
                "com.amazon.avod.thirdpartyclient", "com.disney.disneyplus",
                "com.hbo.hbonow", "com.hulu.plus", "com.spotify.tv.android",
                "in.startv.hotstar", "com.jio.jioplay.tv",
                "com.mxtech.videoplayer.ad", "org.videolan.vlc",
                "com.plexapp.android", "tv.twitch.android.app",
                "com.vimeo.android.videoapp", "com.dailymotion.dailymotion",
                "com.apple.atv", "com.paramountplus.app",
                "com.peacocktv.peacockandroid", "com.cbs.app",
                "com.zee5.zee5app", "com.sonyliv", "com.voot.android",
                "com.mxplay.video", "com.eros.now", "com.altbalaji.altbalaji",
                "com.mubi", "com.crunchyroll.crunchyroid",
                "com.funimation.funimationnow", "com.bilibili.app.in",
                "tv.danmaku.bili", "com.youku.phone", "com.qiyi.video",
                "com.tencent.qqlive", "com.sohu.sohuvideo");
        // Audio
        known("Audio",
                "com.spotify.music", "com.google.android.apps.youtube.music",
                "com.apple.android.music", "com.amazon.mp3",
                "deezer.android.app", "com.soundcloud.android",
                "com.shazam.android", "com.audible.application",
                "com.google.android.apps.podcasts", "fm.castbox.audiobook.radio.podcast",
                "com.pocketcasts", "au.com.shiftyjelly.pocketcasts",
                "com.bambuna.podcastaddict", "com.jio.media.jiobeats",
                "com.gaana", "com.hungama.myplay.activity",
                "com.wynk.music",
                "com.tencent.qqmusic", "com.netease.cloudmusic",
                "com.aspiro.tidal", "com.qobuz.music",
                "com.maxmpz.audioplayer", "com.google.android.music",
                "com.sec.android.app.music", "com.miui.player",
                "com.oneplus.music", "com.coloros.music");
        // Image / camera
        known("Image",
                "com.google.android.GoogleCamera", "com.android.camera",
                "com.android.camera2", "com.sec.android.app.camera",
                "com.oplus.camera", "com.coloros.camera",
                "com.miui.camera", "com.oneplus.camera",
                "com.google.android.apps.photos", "com.sec.android.gallery3d",
                "com.miui.gallery", "com.coloros.gallery3d",
                "com.oneplus.gallery", "com.adobe.lrmobile",
                "com.adobe.psmobile", "com.canva.editor",
                "com.picsart.studio", "com.vsco.cam",
                "com.niksoftware.snapseed", "com.befunky.befunkyapp",
                "com.linecorp.b612.android", "com.lemon.lvoverseas",
                "com.ss.android.ugc.aweme", "com.faceapp",
                "com.remini.android", "com.photoroom.app",
                "com.pinterest.twa", "com.imgur.mobile",
                "com.flickr.android", "com.eyeem.eyeem");
        // News
        known("News",
                "com.google.android.apps.magazines", "flipboard.app",
                "com.inshorts.app", "com.dailyhunt.app",
                "com.timesgroup.toi", "com.htmedia.hindustantimes",
                "com.ndtv.android", "in.indiatoday",
                "com.bbc.news", "uk.co.bbc.android",
                "com.cnn.mobile.android.phone", "com.foxnews.android",
                "com.nytimes.android", "com.guardian",
                "com.wsj.reader", "com.economist.lamarr",
                "com.bloomberg.android.plus", "com.reuters.news",
                "com.aljazeera.android", "com.news18.android",
                "com.aajtak.android", "com.abpnews.android",
                "com.zeenews.android", "com.indiatv.android",
                "com.firstpost.android", "com.livemint.android",
                "com.moneycontrol.android", "com.et.reader.activities");
        // Maps / travel / food
        known("Maps",
                "com.google.android.apps.maps", "com.waze",
                "net.osmand", "com.here.app.maps",
                "com.ubercab", "com.ubercab.eats", "com.grabtaxi.passenger",
                "com.gojek.app", "com.olacabs.customer",
                "in.swiggy.android", "com.application.zomato",
                "com.grab.food", "com.foodpanda.android",
                "com.deliveroo.orderapp", "com.doordash.driverapp",
                "com.airbnb.android", "com.booking",
                "com.expedia.bookings", "com.tripadvisor.tripadvisor",
                "com.makemytrip", "in.goibibo", "com.cleartrip.android",
                "com.irctc.mainapp", "com.railyatri.in.mobile",
                "com.google.earth", "com.accuweather.android",
                "com.weather.Weather", "com.theworldweather.app");
        // Productivity (mail, docs, browser, bank, shop, fitness, study)
        known("Productivity",
                "com.android.chrome", "com.chrome.beta", "org.mozilla.firefox",
                "com.opera.browser", "com.brave.browser",
                "com.microsoft.emmx", "com.sec.android.app.sbrowser",
                "com.mi.globalbrowser", "com.coloros.browser",
                "com.google.android.gm", "com.microsoft.office.outlook",
                "com.yahoo.mobile.client.android.mail",
                "com.google.android.apps.docs", "com.google.android.apps.docs.editors.sheets",
                "com.google.android.apps.docs.editors.slides",
                "com.microsoft.office.word", "com.microsoft.office.excel",
                "com.microsoft.office.powerpoint", "com.microsoft.skydrive",
                "com.google.android.apps.drive", "com.dropbox.android",
                "com.box.android", "notion.id", "com.evernote",
                "com.google.android.keep", "com.todoist",
                "com.microsoft.todos", "com.ticktick.task",
                "com.google.android.calendar", "com.samsung.android.calendar",
                "com.adobe.reader", "com.foxit.mobile.pdf.lite",
                "com.camscanner", "com.microsoft.office.officehubrow",
                "com.shopee.my", "com.shopee.sg", "com.shopee.id",
                "com.shopee.ph", "com.shopee.tw", "com.shopee.vn",
                "com.shopee.th", "com.shopee.br", "com.shopee.mx",
                "com.lazada.android", "com.alibaba.aliexpresshd",
                "com.amazon.mShop.android.shopping", "com.ebay.mobile",
                "com.flipkart.android", "com.myntra.android",
                "com.meesho.supply", "com.ajio.android",
                "com.tokopedia.tkpd", "com.bukalapak.android",
                "com.jd.jdmobile", "com.taobao.taobao",
                "com.google.android.apps.walletnfcrel",
                "com.google.android.apps.nbu.paisa.user",
                "net.one97.paytm", "com.phonepe.app",
                "in.org.npci.upiapp", "com.dreamplug.androidapp",
                "com.freecharge.android", "com.mobikwik_new",
                "com.touchngo.tngdigital", "my.com.tngdigital.ewallet",
                "com.maybank2u.life", "com.cimb.octo", "com.rhbgroup.rhbmobilebanking",
                "com.hongleongconnect.mobileconnect", "com.publicbank.pbb",
                "com.chase.sig.android", "com.bankofamerica.digitalwallet",
                "com.wf.wellsfargomobile", "com.citi.citimobile",
                "com.hsbc.hsbcnet", "com.scb.breeze.android",
                "com.dbs.sg.posbmbanking", "com.ocbc.mobile",
                "com.uob.mighty.app", "com.paypal.android.p2pmobile",
                "com.venmo", "com.squareup.cash",
                "com.google.android.apps.fitness", "com.fitbit.FitbitMobile",
                "com.samsung.android.shealth", "com.mi.health",
                "com.strava", "com.nike.plusgps", "com.myfitnesspal.android",
                "com.duolingo", "org.khanacademy.android",
                "com.udemy.android", "org.coursera.android",
                "com.byjus.thelearningapp", "com.unacademyapp",
                "com.vedantu.student", "com.google.android.apps.classroom",
                "com.microsoft.teams", "com.slack",
                "com.lastpass.lpandroid", "com.onepassword.android",
                "com.google.android.apps.authenticator2",
                "com.authy.authy", "org.mozilla.firefox_beta",
                "com.duckduckgo.mobile.android", "com.kiwibrowser.browser",
                "com.vivaldi.browser", "com.yandex.browser",
                "com.nordvpn.android", "com.expressvpn.vpn",
                "com.google.android.apps.translate",
                "com.google.android.calculator", "com.miui.calculator",
                "com.sec.android.app.popupcalculator",
                "com.google.android.deskclock", "com.android.deskclock",
                "com.google.android.apps.nbu.files",
                "com.mi.android.globalFileexplorer",
                "com.sec.android.app.myfiles", "com.coloros.filemanager",
                "com.oneplus.filemanager", "com.asus.filemanager");
    }
    private static void known(String category, String... pkgs) {
        for (String p : pkgs) KNOWN.put(p, category);
    }

    /** Count for diagnostics/checker; not user-facing. */
    public static int knownCount() { return KNOWN.size(); }
}

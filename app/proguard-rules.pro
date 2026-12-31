-keep class com.rrs.dravion.** { *; }
-keep class moe.shizuku.** { *; }
-keep class rikka.shizuku.** { *; }
-keepattributes Signature,InnerClasses,EnclosingMethod,RuntimeVisibleAnnotations,RuntimeVisibleParameterAnnotations,AnnotationDefault
-dontwarn androidx.compose.**
-dontwarn androidx.lifecycle.**
-dontwarn org.jetbrains.**
-dontwarn kotlinx.**
-dontnote **
-dontwarn androidx.**
-dontobfuscate

# 0.12.3 crash fix: the manual R8 build has no AGP default rules, so
# R8 shrank the reflectively-read CREATOR fields of every Parcelable
# (Compose ParcelableSnapshotMutableState etc.) and saved-state
# restore crashed with BadParcelableException on the phone. These
# are the standard AGP default keeps for reflective members.
-keepclassmembers class * implements android.os.Parcelable {
    public static final ** CREATOR;
}
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}
-keepclassmembers class * implements java.io.Serializable {
    static final long serialVersionUID;
    private static final java.io.ObjectStreamField[] serialPersistentFields;
    private void writeObject(java.io.ObjectOutputStream);
    private void readObject(java.io.ObjectInputStream);
    java.lang.Object writeReplace();
    java.lang.Object readResolve();
}
-keep class * extends android.view.View {
    <init>(android.content.Context, android.util.AttributeSet);
    <init>(android.content.Context, android.util.AttributeSet, int);
}

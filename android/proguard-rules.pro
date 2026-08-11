-keep class com.polar.** { *; }
-keep class dev.rexios.polar.** { *; }

# The Polar SDK's firmware-update path (SDK >= 6.5.0) uses Retrofit + the
# RxJava3 call adapter + Gson. R8 strips generic signatures and annotations
# unless told otherwise; without them Retrofit cannot match a call adapter for
# FirmwareUpdateApi's Single<Response<...>> return types and the release build
# fails with "Unable to create call adapter for class <obfuscated>".
-keepattributes Signature,InnerClasses,EnclosingMethod,*Annotation*,Exceptions

# Retrofit's official R8 rules (square/retrofit README, R8 full-mode included)
-dontwarn retrofit2.**
-dontwarn javax.annotation.**
-dontwarn kotlin.Unit
-keepclassmembers,allowshrinking,allowobfuscation interface * {
    @retrofit2.http.* <methods>;
}
-if interface * { @retrofit2.http.* <methods>; }
-keep,allowobfuscation interface <1>
-if interface * { @retrofit2.http.* <methods>; }
-keep,allowobfuscation interface * extends <1>
-keep,allowobfuscation,allowshrinking class retrofit2.Response

# RxJava3 reactive return types: keep class identity (rename ok) so the
# RxJava3CallAdapterFactory can recognise them after minification.
-keep,allowobfuscation,allowshrinking class io.reactivex.rxjava3.core.Single
-keep,allowobfuscation,allowshrinking class io.reactivex.rxjava3.core.Observable
-keep,allowobfuscation,allowshrinking class io.reactivex.rxjava3.core.Flowable
-keep,allowobfuscation,allowshrinking class io.reactivex.rxjava3.core.Completable
-keep,allowobfuscation,allowshrinking class io.reactivex.rxjava3.core.Maybe

-dontwarn okhttp3.**
-dontwarn okio.**

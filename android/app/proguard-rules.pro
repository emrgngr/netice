# Yazı tanıma eklentisi Çince, Japonca, Korece ve Devanagari tanıyıcılarına
# da başvurur; uygulama yalnız Latin alfabesini kullandığı için bunlar pakete
# eklenmez. R8'in eksik sınıf hatası vermemesi için:
-dontwarn com.google.mlkit.vision.text.chinese.**
-dontwarn com.google.mlkit.vision.text.devanagari.**
-dontwarn com.google.mlkit.vision.text.japanese.**
-dontwarn com.google.mlkit.vision.text.korean.**

# Android Gradle eklentisi 9 ile R8 "tam mod"da çalışıyor ve ML Kit'in
# başlangıçta yansıma (reflection) ile oluşturduğu bileşen kayıtçılarını
# siliyor. Sonuç: TextRecognition.getClient() içinde
# "Object.getClass() on a null object reference" hatası, fotoğraftan not
# ekleme ve fotoğraftan cevap anahtarı okuma yalnız mağaza sürümünde çöküyor.
-keep class com.google.mlkit.** { *; }
-keep class com.google.android.gms.internal.mlkit_** { *; }
-keep class com.google.firebase.components.** { *; }
-keep class * implements com.google.firebase.components.ComponentRegistrar { <init>(); }

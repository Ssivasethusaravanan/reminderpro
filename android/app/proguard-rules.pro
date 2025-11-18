# ------------------------------------------------------------------
#  kxml2 – needed by gRPC (or any library that loads XML parsers via ServiceLoader)
# ------------------------------------------------------------------
-keep class org.kxml2.** { *; }
-dontwarn org.kxml2.**

# xmlpull – often bundled with kxml2
-keep class org.xmlpull.** { *; }
-dontwarn org.xmlpull.**

# ------------------------------------------------------------------
#  Optional: keep everything that is loaded via ServiceLoader
# ------------------------------------------------------------------
-keep class * implements java.util.ServiceLoader { *; }
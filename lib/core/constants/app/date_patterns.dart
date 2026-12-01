/// Pola `DateFormat`; locale diberikan saat format agar nama bulan mengikuti bahasa aplikasi.
abstract final class DatePatterns {
  /// `24 Sep 2026 · 14:15 WIB` — data EIS selalu dalam zona Jakarta.
  static const String consolidationStamp = "d MMM yyyy · HH:mm 'WIB'";
}

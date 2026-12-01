abstract final class FontFamilies {
  /// Harus sama dengan `family` di pubspec.yaml.
  static const String plusJakartaSans = 'PlusJakartaSans';
}

/// Skala ukuran teks EIS. Minimum 12 (DESIGN.md §2); angka KPI 24–34.
abstract final class FontSizes {
  static const double caption = 12;
  static const double body = 13;
  static const double bodyLarge = 14;
  static const double title = 15;
  static const double titleLarge = 17;
  static const double metric = 20;
  static const double metricLarge = 24;
  static const double heading = 26;
  static const double display = 34;
}

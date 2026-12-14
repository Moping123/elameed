extension NumFormatter on num {
  /// 150000 -> "150,000"
  String get withThousands => toStringAsFixed(0).replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => ',',
      );
}

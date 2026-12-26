String formatPrice(double price) {
  final hasDecimals = price != price.roundToDouble();
  final text = price.toStringAsFixed(hasDecimals ? 2 : 0);

  return text.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))(?=[^.]*(\.|$))'),
    (_) => ',',
  );
}

/// flutter build apk --release
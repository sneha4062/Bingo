/// Honesty levels for every tracked metric in BINGO.
///
/// Mirrors the PostgreSQL `confidence_level` enum so local storage, API payloads,
/// Android/Windows UI badges, and analytics always agree.
enum DetectionConfidence {
  /// Directly reported by an official OS API or exact URL rule.
  confirmed('confirmed', 'Confirmed'),

  /// Derived through heuristics (e.g., AccessibilityService view transitions).
  estimated('estimated', 'Estimated'),

  /// Not technically obtainable with permitted APIs on this platform/version.
  unavailable('unavailable', 'Unavailable');

  const DetectionConfidence(this.wireValue, this.label);

  final String wireValue;
  final String label;

  static DetectionConfidence fromWire(String value) {
    return DetectionConfidence.values.firstWhere(
      (level) => level.wireValue == value,
      orElse: () => DetectionConfidence.unavailable,
    );
  }
}

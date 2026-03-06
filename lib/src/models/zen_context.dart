/// Context in which a zen quote should appear
enum ZenContext {
  /// During calculation
  calculation,

  /// When equals button is pressed
  equals,

  /// When clear button is pressed
  clear,

  /// When an error occurs
  error,

  /// Zero-related context
  zero,

  /// General context (can appear anytime)
  general,
}

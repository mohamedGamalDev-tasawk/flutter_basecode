extension ListExtensions<T> on List<T>? {
  bool get isNullOrEmpty => this == null || this!.isEmpty;
  T? get firstOrNull => isNullOrEmpty ? null : this!.first;
}

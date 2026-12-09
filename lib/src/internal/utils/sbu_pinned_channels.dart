// Pinned channels are shown first, grouped by the order of [pinnedCustomTypes].
// Channels from [main] that are already pinned are removed.
List<T> mergePinnedChannels<T>({
  required List<T> pinned,
  required List<T> main,
  required List<String> pinnedCustomTypes,
  required String Function(T channel) customTypeOf,
  required String Function(T channel) urlOf,
}) {
  final orderedPinned = <T>[
    for (final customType in pinnedCustomTypes)
      ...pinned.where((channel) => customTypeOf(channel) == customType),
  ];
  final pinnedUrls = orderedPinned.map(urlOf).toSet();

  return [
    ...orderedPinned,
    ...main.where((channel) => !pinnedUrls.contains(urlOf(channel))),
  ];
}

import 'package:flutter_test/flutter_test.dart';
import 'package:sendbird_uikit/src/internal/utils/sbu_pinned_channels.dart';

typedef _Channel = ({String url, String type});

List<String> _merge(List<_Channel> pinned, List<_Channel> main) {
  return mergePinnedChannels<_Channel>(
    pinned: pinned,
    main: main,
    pinnedCustomTypes: const ['info', 'trouble'],
    customTypeOf: (c) => c.type,
    urlOf: (c) => c.url,
  ).map((c) => c.url).toList();
}

void main() {
  const info = (url: 'info-1', type: 'info');
  const trouble = (url: 'trouble-1', type: 'trouble');
  const a = (url: 'a', type: '');
  const b = (url: 'b', type: '');

  test('puts info before trouble regardless of the pinned list order', () {
    expect(_merge([trouble, info], [a, b]), ['info-1', 'trouble-1', 'a', 'b']);
  });

  test('removes pinned channels from the main list', () {
    expect(_merge([info, trouble], [a, trouble, b, info]),
        ['info-1', 'trouble-1', 'a', 'b']);
  });

  test('pins only the channel the user has', () {
    expect(_merge([trouble], [a, b]), ['trouble-1', 'a', 'b']);
  });

  test('keeps the main list as is when nothing is pinned', () {
    expect(_merge([], [a, b]), ['a', 'b']);
  });
}

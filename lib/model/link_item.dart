class LinkItem {
  const LinkItem({required this.label, required this.url, this.type = 'web'});

  final String label;
  final String url;

  /// playstore | appstore | cv | web
  final String type;

  factory LinkItem.fromJson(Map<String, dynamic> j) => LinkItem(
    label: j['label'] as String,
    url: j['url'] as String,
    type: (j['type'] as String?) ?? 'web',
  );
}

List<String> readStrings(dynamic v) =>
    (v as List?)?.map((e) => e as String).toList() ?? const [];

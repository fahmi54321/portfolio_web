import 'package:portfolio_web/model/link_item.dart';

enum ProjectTier { featured, other, personal }

class Project {
  const Project({
    required this.id,
    required this.tier,
    required this.name,
    required this.client,
    required this.platform,
    required this.period,
    required this.roleType,
    required this.role,
    required this.summary,
    required this.contributions,
    required this.features,
    required this.tags,
    required this.images,
    required this.aspect,
    required this.placeholders,
    required this.placeholderHints,
    required this.links,
    required this.todo,
    this.flutter,
    this.language,
    this.state,
    this.architecture,
    this.model,
  });

  final String id;
  final ProjectTier tier;
  final String name;
  final String client;

  /// Flutter | Flutter Web | Android Native
  final String platform;
  final String period;

  /// pj | mandiri | anggota
  final String roleType;
  final String role;
  final String summary;
  final List<String> contributions;
  final List<String> features;
  final List<String> tags;
  final List<String> images;

  /// Rasio lebar/tinggi screenshot pertama.
  final double aspect;
  final int placeholders;
  final List<String> placeholderHints;
  final List<LinkItem> links;
  final List<String> todo;
  final String? flutter;
  final String? language;
  final String? state;
  final String? architecture;
  final String? model;

  bool get hasImages => images.isNotEmpty;
  bool get isNative => platform == 'Android Native';

  String get roleLabel => switch (roleType) {
    'pj' => 'Penanggung jawab',
    'mandiri' => 'Mandiri',
    _ => 'Tim',
  };

  factory Project.fromJson(Map<String, dynamic> j) => Project(
    id: j['id'] as String,
    tier: ProjectTier.values.firstWhere((t) => t.name == j['tier']),
    name: j['name'] as String,
    client: (j['client'] as String?) ?? '',
    platform: (j['platform'] as String?) ?? 'Flutter',
    period: (j['period'] as String?) ?? '',
    roleType: (j['roleType'] as String?) ?? 'anggota',
    role: (j['role'] as String?) ?? '',
    summary: (j['summary'] as String?) ?? '',
    contributions: readStrings(j['contributions']),
    features: readStrings(j['features']),
    tags: readStrings(j['tags']),
    images: readStrings(j['images']),
    aspect: ((j['aspect'] as num?) ?? 0.5).toDouble(),
    placeholders: (j['placeholders'] as int?) ?? 0,
    placeholderHints: readStrings(j['placeholderHints']),
    links: ((j['links'] as List?) ?? const [])
        .map((e) => LinkItem.fromJson(e as Map<String, dynamic>))
        .toList(),
    todo: readStrings(j['todo']),
    flutter: j['flutter'] as String?,
    language: j['language'] as String?,
    state: j['state'] as String?,
    architecture: j['architecture'] as String?,
    model: j['model'] as String?,
  );
}

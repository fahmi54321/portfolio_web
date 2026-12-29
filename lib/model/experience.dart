import 'package:portfolio_web/model/link_item.dart';

class Position {
  const Position({
    required this.role,
    required this.period,
    required this.kind,
    required this.current,
    required this.subtitle,
    required this.bullets,
  });

  final String role;
  final String period;

  /// role | placement
  final String kind;
  final bool current;
  final String subtitle;
  final List<String> bullets;

  bool get isPlacement => kind == 'placement';

  factory Position.fromJson(Map<String, dynamic> j) => Position(
    role: j['role'] as String,
    period: j['period'] as String,
    kind: j['kind'] as String,
    current: (j['current'] as bool?) ?? false,
    subtitle: (j['subtitle'] as String?) ?? '',
    bullets: readStrings(j['bullets']),
  );
}

class Education {
  const Education({
    required this.degree,
    required this.school,
    required this.period,
  });
  final String degree;
  final String school;
  final String period;

  factory Education.fromJson(Map<String, dynamic> j) => Education(
    degree: j['degree'] as String,
    school: j['school'] as String,
    period: j['period'] as String,
  );
}

class LanguageSkill {
  const LanguageSkill({required this.name, required this.level});
  final String name;
  final String level;

  factory LanguageSkill.fromJson(Map<String, dynamic> j) =>
      LanguageSkill(name: j['name'] as String, level: j['level'] as String);
}

class Experience {
  const Experience({
    required this.company,
    required this.context,
    required this.positions,
    required this.education,
    required this.languages,
    required this.publication,
  });

  final String company;
  final String context;
  final List<Position> positions;
  final List<Education> education;
  final List<LanguageSkill> languages;
  final String publication;

  factory Experience.fromJson(Map<String, dynamic> j) => Experience(
    company: j['company'] as String,
    context: j['context'] as String,
    positions: (j['positions'] as List)
        .map((e) => Position.fromJson(e as Map<String, dynamic>))
        .toList(),
    education: (j['education'] as List)
        .map((e) => Education.fromJson(e as Map<String, dynamic>))
        .toList(),
    languages: (j['languages'] as List)
        .map((e) => LanguageSkill.fromJson(e as Map<String, dynamic>))
        .toList(),
    publication: j['publication'] as String,
  );
}

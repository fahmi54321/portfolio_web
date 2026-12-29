import 'package:portfolio_web/model/link_item.dart';

class SkillGroup {
  const SkillGroup({required this.name, required this.items});
  final String name;
  final List<String> items;

  factory SkillGroup.fromJson(Map<String, dynamic> j) =>
      SkillGroup(name: j['name'] as String, items: readStrings(j['items']));
}

class SkillTier {
  const SkillTier({
    required this.id,
    required this.title,
    required this.caption,
    required this.groups,
  });

  /// core | used | basic
  final String id;
  final String title;
  final String caption;
  final List<SkillGroup> groups;

  factory SkillTier.fromJson(Map<String, dynamic> j) => SkillTier(
    id: j['id'] as String,
    title: j['title'] as String,
    caption: j['caption'] as String,
    groups: (j['groups'] as List)
        .map((e) => SkillGroup.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

class Skills {
  const Skills({
    required this.tiers,
    required this.marquee,
    required this.todo,
  });
  final List<SkillTier> tiers;
  final List<String> marquee;
  final List<String> todo;

  SkillTier tier(String id) => tiers.firstWhere((t) => t.id == id);

  factory Skills.fromJson(Map<String, dynamic> j) => Skills(
    tiers: (j['tiers'] as List)
        .map((e) => SkillTier.fromJson(e as Map<String, dynamic>))
        .toList(),
    marquee: readStrings(j['marquee']),
    todo: readStrings(j['todo']),
  );
}

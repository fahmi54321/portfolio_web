import 'package:portfolio_web/model/link_item.dart';

class EbookPart {
  const EbookPart({
    required this.label,
    required this.description,
    required this.cover,
    required this.url,
  });
  final String label;
  final String description;
  final String cover;
  final String url;

  factory EbookPart.fromJson(Map<String, dynamic> j) => EbookPart(
    label: j['label'] as String,
    description: j['description'] as String,
    cover: j['cover'] as String,
    url: j['url'] as String,
  );
}

class EbookSeries {
  const EbookSeries({
    required this.id,
    required this.title,
    required this.description,
    required this.parts,
    required this.todo,
  });
  final String id;
  final String title;
  final String description;
  final List<EbookPart> parts;
  final List<String> todo;

  factory EbookSeries.fromJson(Map<String, dynamic> j) => EbookSeries(
    id: j['id'] as String,
    title: j['title'] as String,
    description: j['description'] as String,
    parts: (j['parts'] as List)
        .map((e) => EbookPart.fromJson(e as Map<String, dynamic>))
        .toList(),
    todo: readStrings(j['todo']),
  );
}

class Ebooks {
  const Ebooks({
    required this.intro,
    required this.store,
    required this.series,
    required this.todo,
  });
  final String intro;
  final LinkItem store;
  final List<EbookSeries> series;
  final List<String> todo;

  int get totalParts => series.fold(0, (a, s) => a + s.parts.length);

  factory Ebooks.fromJson(Map<String, dynamic> j) => Ebooks(
    intro: j['intro'] as String,
    store: LinkItem.fromJson(j['store'] as Map<String, dynamic>),
    series: (j['series'] as List)
        .map((e) => EbookSeries.fromJson(e as Map<String, dynamic>))
        .toList(),
    todo: readStrings(j['todo']),
  );
}

import 'package:portfolio_web/model/link_item.dart';

class Certificate {
  const Certificate({
    required this.title,
    required this.issuer,
    required this.group,
    this.image,
    this.url,
    this.featured = false,
  });
  final String title;
  final String issuer;
  final String group;
  final String? image;
  final String? url;
  final bool featured;

  factory Certificate.fromJson(Map<String, dynamic> j) => Certificate(
    title: j['title'] as String,
    issuer: j['issuer'] as String,
    group: j['group'] as String,
    image: j['image'] as String?,
    url: j['url'] as String?,
    featured: (j['featured'] as bool?) ?? false,
  );
}

class CertificateGroup {
  const CertificateGroup({required this.name, required this.items});
  final String name;
  final List<Certificate> items;

  factory CertificateGroup.fromJson(Map<String, dynamic> j) => CertificateGroup(
    name: j['name'] as String,
    items: (j['items'] as List)
        .map((e) => Certificate.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

class Certificates {
  const Certificates({
    required this.intro,
    required this.folder,
    required this.groups,
    required this.todo,
  });
  final String intro;
  final LinkItem folder;
  final List<CertificateGroup> groups;
  final List<String> todo;

  List<Certificate> get all => groups.expand((g) => g.items).toList();
  List<Certificate> get featured => all.where((c) => c.featured).toList();

  factory Certificates.fromJson(Map<String, dynamic> j) => Certificates(
    intro: j['intro'] as String,
    folder: LinkItem.fromJson(j['folder'] as Map<String, dynamic>),
    groups: (j['groups'] as List)
        .map((e) => CertificateGroup.fromJson(e as Map<String, dynamic>))
        .toList(),
    todo: readStrings(j['todo']),
  );
}

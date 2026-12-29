import 'package:portfolio_web/model/link_item.dart';

class ContactItem {
  const ContactItem({
    required this.label,
    required this.icon,
    required this.value,
    required this.url,
  });
  final String label;
  final String icon;
  final String value;
  final String url;

  factory ContactItem.fromJson(Map<String, dynamic> j) => ContactItem(
    label: j['label'] as String,
    icon: j['icon'] as String,
    value: j['value'] as String,
    url: j['url'] as String,
  );
}

class OfferItem {
  const OfferItem({
    required this.icon,
    required this.title,
    required this.text,
  });
  final String icon;
  final String title;
  final String text;

  factory OfferItem.fromJson(Map<String, dynamic> j) => OfferItem(
    icon: j['icon'] as String,
    title: j['title'] as String,
    text: j['text'] as String,
  );
}

class Profile {
  const Profile({
    required this.name,
    required this.title,
    required this.headline,
    required this.roles,
    required this.photo,
    required this.tagline,
    required this.about,
    required this.careerStart,
    required this.whatIDo,
    required this.learning,
    required this.contacts,
    required this.cvLinks,
    required this.todo,
  });

  final String name;
  final String title;
  final String headline;
  final List<String> roles;
  final String photo;
  final String tagline;
  final List<String> about;
  final DateTime careerStart;
  final List<OfferItem> whatIDo;
  final String learning;
  final List<ContactItem> contacts;
  final List<LinkItem> cvLinks;
  final List<String> todo;

  ContactItem? contact(String label) {
    for (final c in contacts) {
      if (c.label == label) return c;
    }
    return null;
  }

  /// Lama berkarier dalam tahun (dibulatkan ke 0.5 terdekat ke bawah agar tidak melebih-lebihkan).
  double yearsOfExperience([DateTime? now]) {
    final n = now ?? DateTime.now();
    final months =
        (n.year - careerStart.year) * 12 + n.month - careerStart.month;
    return (months / 6).floor() / 2;
  }

  factory Profile.fromJson(Map<String, dynamic> j) => Profile(
    name: j['name'] as String,
    title: j['title'] as String,
    headline: j['headline'] as String,
    roles: readStrings(j['roles']),
    photo: j['photo'] as String,
    tagline: j['tagline'] as String,
    about: readStrings(j['about']),
    careerStart: DateTime.parse('${j['careerStart']}-01'),
    whatIDo: (j['whatIDo'] as List)
        .map((e) => OfferItem.fromJson(e as Map<String, dynamic>))
        .toList(),
    learning: j['learning'] as String,
    contacts: (j['contacts'] as List)
        .map((e) => ContactItem.fromJson(e as Map<String, dynamic>))
        .toList(),
    cvLinks: (j['cvLinks'] as List)
        .map((e) => LinkItem.fromJson(e as Map<String, dynamic>))
        .toList(),
    todo: readStrings(j['todo']),
  );
}

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/model/certificate.dart';
import 'package:portfolio_web/model/ebook.dart';
import 'package:portfolio_web/model/experience.dart';
import 'package:portfolio_web/model/profile.dart';
import 'package:portfolio_web/model/project.dart';
import 'package:portfolio_web/model/skills.dart';
import 'package:portfolio_web/resource/app_lang.dart';

const _files = [
  'profile',
  'experience',
  'skills',
  'projects',
  'ebooks',
  'certificates',
];

dynamic _read(AppLang lang, String name) =>
    jsonDecode(File('assets/data/${lang.code}/$name.json').readAsStringSync());

/// Bentuk (kunci + tipe) JSON; teks boleh berbeda antarbahasa, struktur tidak.
String _shape(dynamic x) {
  if (x is Map) {
    final keys = x.keys.map((e) => e as String).toList()..sort();
    return '{${keys.map((k) => '$k:${_shape(x[k])}').join(',')}}';
  }
  if (x is List) return '[${x.map(_shape).join(',')}]';
  return x == null ? 'null' : x.runtimeType.toString();
}

void main() {
  for (final lang in AppLang.values) {
    group('data ${lang.code}', () {
      test('semua JSON dapat diparse ke model', () {
        expect(Profile.fromJson(_read(lang, 'profile')).name, isNotEmpty);
        expect(
          Experience.fromJson(_read(lang, 'experience')).positions,
          isNotEmpty,
        );
        expect(Skills.fromJson(_read(lang, 'skills')).tiers.length, 3);
        expect(Ebooks.fromJson(_read(lang, 'ebooks')).totalParts, 26);
        expect(
          Certificates.fromJson(_read(lang, 'certificates')).all.length,
          14,
        );
      });

      test('proyek: id unik dan semua gambar ada di disk', () {
        final projects = (_read(lang, 'projects') as List)
            .map((e) => Project.fromJson(e as Map<String, dynamic>))
            .toList();
        expect(projects.map((p) => p.id).toSet().length, projects.length);
        expect(projects.where((p) => p.tier == ProjectTier.featured).length, 9);
        for (final p in projects) {
          for (final img in p.images) {
            expect(File(img).existsSync(), isTrue, reason: '${p.id}: $img');
          }
        }
      });

      test('gambar e-book dan sertifikat ada di disk', () {
        for (final s in Ebooks.fromJson(_read(lang, 'ebooks')).series) {
          for (final p in s.parts) {
            expect(File(p.cover).existsSync(), isTrue, reason: p.cover);
          }
        }
        for (final c in Certificates.fromJson(
          _read(lang, 'certificates'),
        ).all) {
          if (c.image != null) {
            expect(File(c.image!).existsSync(), isTrue, reason: c.image);
          }
        }
      });
    });
  }

  test('struktur data en sama dengan id (tidak ada field yang terlewat)', () {
    for (final f in _files) {
      expect(
        _shape(_read(AppLang.en, f)),
        _shape(_read(AppLang.id, f)),
        reason: '$f.json en berbeda struktur dari id',
      );
    }
  });

  test('field non-teks proyek identik antarbahasa', () {
    final id = _read(AppLang.id, 'projects') as List;
    final en = _read(AppLang.en, 'projects') as List;
    for (var i = 0; i < id.length; i++) {
      for (final k in [
        'id',
        'tier',
        'platform',
        'roleType',
        'flutter',
        'images',
        'links',
        'aspect',
        'placeholders',
        'language',
        'model',
      ]) {
        expect(en[i][k], id[i][k], reason: '${id[i]['id']}.$k');
      }
    }
  });

  test('kontak profil memakai label yang sama (dicari lewat label)', () {
    final labels = [
      for (final l in AppLang.values)
        Profile.fromJson(_read(l, 'profile')).contacts.map((c) => c.label),
    ];
    expect(labels[0].toList(), labels[1].toList());
  });
}

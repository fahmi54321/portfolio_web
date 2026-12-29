import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/model/certificate.dart';
import 'package:portfolio_web/model/ebook.dart';
import 'package:portfolio_web/model/experience.dart';
import 'package:portfolio_web/model/profile.dart';
import 'package:portfolio_web/model/project.dart';
import 'package:portfolio_web/model/skills.dart';

dynamic _read(String name) =>
    jsonDecode(File('assets/data/$name').readAsStringSync());

void main() {
  test('semua JSON data dapat diparse ke model', () {
    expect(Profile.fromJson(_read('profile.json')).name, isNotEmpty);
    expect(Experience.fromJson(_read('experience.json')).positions, isNotEmpty);
    expect(Skills.fromJson(_read('skills.json')).tiers.length, 3);
    expect(Ebooks.fromJson(_read('ebooks.json')).totalParts, 26);
    expect(Certificates.fromJson(_read('certificates.json')).all.length, 14);
  });

  test('proyek: id unik dan semua gambar ada di disk', () {
    final projects = (_read('projects.json') as List)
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
    for (final s in Ebooks.fromJson(_read('ebooks.json')).series) {
      for (final p in s.parts) {
        expect(File(p.cover).existsSync(), isTrue, reason: p.cover);
      }
    }
    for (final c in Certificates.fromJson(_read('certificates.json')).all) {
      if (c.image != null) {
        expect(File(c.image!).existsSync(), isTrue, reason: c.image);
      }
    }
  });
}

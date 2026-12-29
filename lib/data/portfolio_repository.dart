import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:portfolio_web/data/portfolio_data.dart';
import 'package:portfolio_web/model/certificate.dart';
import 'package:portfolio_web/model/ebook.dart';
import 'package:portfolio_web/model/experience.dart';
import 'package:portfolio_web/model/profile.dart';
import 'package:portfolio_web/model/project.dart';
import 'package:portfolio_web/model/skills.dart';
import 'package:portfolio_web/resource/app_lang.dart';
import 'package:portfolio_web/resource/asset_source.dart';

/// Membaca JSON dari bundle aset. Tidak ada jaringan, tidak ada backend.
class PortfolioRepository {
  PortfolioRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;
  final AssetBundle _bundle;

  Future<dynamic> _json(String path) async =>
      jsonDecode(await _bundle.loadString(path));

  Future<PortfolioData> load(AppLang lang) async {
    final l = lang.code;
    final r = await Future.wait([
      _json(AssetSource.dataProfile(l)),
      _json(AssetSource.dataExperience(l)),
      _json(AssetSource.dataSkills(l)),
      _json(AssetSource.dataProjects(l)),
      _json(AssetSource.dataEbooks(l)),
      _json(AssetSource.dataCertificates(l)),
    ]);
    return PortfolioData(
      profile: Profile.fromJson(r[0] as Map<String, dynamic>),
      experience: Experience.fromJson(r[1] as Map<String, dynamic>),
      skills: Skills.fromJson(r[2] as Map<String, dynamic>),
      projects: (r[3] as List)
          .map((e) => Project.fromJson(e as Map<String, dynamic>))
          .toList(),
      ebooks: Ebooks.fromJson(r[4] as Map<String, dynamic>),
      certificates: Certificates.fromJson(r[5] as Map<String, dynamic>),
    );
  }
}

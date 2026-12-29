import 'package:portfolio_web/resource/app_lang.dart';

/// Seluruh teks antarmuka (bukan konten portofolio, itu ada di `assets/data/{bahasa}/`).
/// Pakai lewat `context.s` (lihat locale_provider.dart).
class AppStrings {
  const AppStrings({
    required this.siteTitle,
    required this.navHome,
    required this.navResume,
    required this.navPortfolio,
    required this.navEbook,
    required this.navCert,
    required this.madeWith,
    required this.openMenu,
    required this.closeMenu,
    required this.homeLabel,
    required this.contactMe,
    required this.backToTop,
    required this.switchLanguage,
    required this.loadFailed,
    required this.notFound,
    required this.backHome,
    required this.projectNotFound,
    required this.heroHello,
    required this.heroIm,
    required this.viewProjects,
    required this.statYears,
    required this.statProjects,
    required this.statEbookParts,
    required this.statCerts,
    required this.aboutLabel,
    required this.aboutTitle,
    required this.whatLabel,
    required this.whatTitle,
    required this.learningNow,
    required this.portfolioLabel,
    required this.featuredTitle,
    required this.featuredSubtitle,
    required this.viewAllProjects,
    required this.techLabel,
    required this.techTitle,
    required this.techSubtitle,
    required this.ctaKicker,
    required this.ctaTitle,
    required this.ctaBody,
    required this.portfolioTitle,
    required this.portfolioSubtitle,
    required this.filterAll,
    required this.countFeatured,
    required this.countOthers,
    required this.countPersonal,
    required this.featuredHeading,
    required this.featuredHint,
    required this.othersHeading,
    required this.othersHint,
    required this.personalHeading,
    required this.personalHint,
    required this.roleOwner,
    required this.screenshotMissing,
    required this.detailSummary,
    required this.detailContributions,
    required this.detailFeatures,
    required this.detailTech,
    required this.tierFeatured,
    required this.tierOther,
    required this.tierPersonal,
    required this.allProjects,
    required this.nextLabel,
    required this.previousLabel,
    required this.zoomScreenshot,
    required this.infoTitle,
    required this.infoClient,
    required this.infoPeriod,
    required this.infoRole,
    required this.infoPlatform,
    required this.infoLanguage,
    required this.infoFlutter,
    required this.infoState,
    required this.infoArchitecture,
    required this.infoModel,
    required this.resumeLabel,
    required this.resumeTitle,
    required this.education,
    required this.languages,
    required this.publications,
    required this.selectedCerts,
    required this.allCerts,
    required this.skillLabel,
    required this.skillTitle,
    required this.eduDateTodo,
    required this.placement,
    required this.currentRole,
    required this.certLabel,
    required this.certImageMissing,
    required this.ebookLabel,
    required this.seriesWord,
    required this.hideParts,
    required this.close,
    required this.closeEsc,
    required this.lightboxHint,
    required this.lightboxPrev,
    required this.lightboxNext,
    required this.todoTitle,
    required String Function(int) ebookPartsOf,
    required String Function(int) partsCount,
    required String Function(int) showParts,
    required String Function(int, int) certCount,
    required String Function(int, int) ebookCount,
    required String Function(String) zoomCert,
    required String Function(String) openDetail,
    required String Function(String) photoOf,
  }) : _ebookPartsOf = ebookPartsOf,
       _partsCount = partsCount,
       _showParts = showParts,
       _certCount = certCount,
       _ebookCount = ebookCount,
       _zoomCert = zoomCert,
       _openDetail = openDetail,
       _photoOf = photoOf;

  final String siteTitle;
  final String navHome;
  final String navResume;
  final String navPortfolio;
  final String navEbook;
  final String navCert;
  final String madeWith;
  final String openMenu;
  final String closeMenu;
  final String homeLabel;
  final String contactMe;
  final String backToTop;
  final String switchLanguage;
  final String loadFailed;
  final String notFound;
  final String backHome;
  final String projectNotFound;
  final String heroHello;
  final String heroIm;
  final String viewProjects;
  final String statYears;
  final String statProjects;
  final String statEbookParts;
  final String statCerts;
  final String aboutLabel;
  final String aboutTitle;
  final String whatLabel;
  final String whatTitle;
  final String learningNow;
  final String portfolioLabel;
  final String featuredTitle;
  final String featuredSubtitle;
  final String viewAllProjects;
  final String techLabel;
  final String techTitle;
  final String techSubtitle;
  final String ctaKicker;
  final String ctaTitle;
  final String ctaBody;
  final String portfolioTitle;
  final String portfolioSubtitle;
  final String filterAll;
  final String countFeatured;
  final String countOthers;
  final String countPersonal;
  final String featuredHeading;
  final String featuredHint;
  final String othersHeading;
  final String othersHint;
  final String personalHeading;
  final String personalHint;
  final String roleOwner;
  final String screenshotMissing;
  final String detailSummary;
  final String detailContributions;
  final String detailFeatures;
  final String detailTech;
  final String tierFeatured;
  final String tierOther;
  final String tierPersonal;
  final String allProjects;
  final String nextLabel;
  final String previousLabel;
  final String zoomScreenshot;
  final String infoTitle;
  final String infoClient;
  final String infoPeriod;
  final String infoRole;
  final String infoPlatform;
  final String infoLanguage;
  final String infoFlutter;
  final String infoState;
  final String infoArchitecture;
  final String infoModel;
  final String resumeLabel;
  final String resumeTitle;
  final String education;
  final String languages;
  final String publications;
  final String selectedCerts;
  final String allCerts;
  final String skillLabel;
  final String skillTitle;
  final String eduDateTodo;
  final String placement;
  final String currentRole;
  final String certLabel;
  final String certImageMissing;
  final String ebookLabel;
  final String seriesWord;
  final String hideParts;
  final String close;
  final String closeEsc;
  final String lightboxHint;
  final String lightboxPrev;
  final String lightboxNext;
  final String todoTitle;

  final String Function(int) _ebookPartsOf;
  final String Function(int) _partsCount;
  final String Function(int) _showParts;
  final String Function(int, int) _certCount;
  final String Function(int, int) _ebookCount;
  final String Function(String) _zoomCert;
  final String Function(String) _openDetail;
  final String Function(String) _photoOf;

  String ebookPartsOf(int n) => _ebookPartsOf(n);
  String partsCount(int n) => _partsCount(n);
  String showParts(int n) => _showParts(n);
  String certCount(int certs, int topics) => _certCount(certs, topics);
  String ebookCount(int series, int parts) => _ebookCount(series, parts);
  String zoomCert(String title) => _zoomCert(title);
  String openDetail(String name) => _openDetail(name);
  String photoOf(String name) => _photoOf(name);

  static AppStrings of(AppLang lang) => lang == AppLang.en ? en : id;

  /// Tampilkan catatan TODO/konfirmasi dari data JSON:
  /// flutter run -d chrome --dart-define=SHOW_TODO=true
  static const bool showTodo = bool.fromEnvironment('SHOW_TODO');

  static final AppStrings id = AppStrings(
    siteTitle: 'Fahmi Abdul Aziz | Mobile Developer',
    navHome: 'Saya',
    navResume: 'Resume',
    navPortfolio: 'Portofolio',
    navEbook: 'Ebook',
    navCert: 'Sertifikasi',
    madeWith: 'Dibuat dengan Flutter Web',
    openMenu: 'Buka menu',
    closeMenu: 'Tutup menu',
    homeLabel: 'Beranda',
    contactMe: 'Hubungi saya',
    backToTop: 'Kembali ke atas',
    switchLanguage: 'Ganti bahasa',
    loadFailed: 'Gagal memuat data portofolio.',
    notFound: 'Halaman tidak ditemukan.',
    backHome: 'Kembali ke beranda',
    projectNotFound: 'Proyek tidak ditemukan.',
    heroHello: 'HALO, SAYA',
    heroIm: 'Saya ',
    viewProjects: 'Lihat proyek',
    statYears: 'Tahun pengalaman',
    statProjects: 'Proyek aplikasi',
    statEbookParts: 'Bagian e-book',
    statCerts: 'Sertifikat',
    aboutLabel: 'Tentang saya',
    aboutTitle: 'Dari fitur pertama sampai production support',
    whatLabel: 'Yang saya lakukan',
    whatTitle: 'Tiga fokus kerja saya',
    learningNow: 'Sedang dipelajari: ',
    portfolioLabel: 'Portofolio',
    featuredTitle: 'Proyek unggulan',
    featuredSubtitle:
        'Sebagian proyek yang paling menggambarkan pekerjaan saya. Klik kartu untuk melihat peran dan kontribusinya.',
    viewAllProjects: 'Lihat semua proyek',
    techLabel: 'Teknologi',
    techTitle: 'Yang saya gunakan, sesuai tingkat penguasaan',
    techSubtitle:
        'Dibedakan agar jujur: yang dipakai sehari-hari di pekerjaan, yang pernah dipakai di proyek tertentu, dan yang masih dasar.',
    ctaKicker: 'MARI BERKOLABORASI',
    ctaTitle: 'Punya aplikasi mobile yang ingin dibangun atau dirawat?',
    ctaBody:
        'Saya terbuka untuk peluang sebagai Flutter Developer atau Android Developer. Hubungi saya lewat email atau WhatsApp.',
    portfolioTitle: 'Proyek yang pernah saya kerjakan',
    portfolioSubtitle:
        'Aplikasi mobile untuk BUMN dan instansi pemerintah: dari proyek unggulan (studi kasus) hingga proyek ringkas dan proyek pribadi. Pilih salah satu untuk melihat peran, kontribusi, dan teknologinya.',
    filterAll: 'Semua',
    countFeatured: 'unggulan',
    countOthers: 'proyek lain',
    countPersonal: 'proyek pribadi',
    featuredHeading: 'Proyek Unggulan',
    featuredHint:
        'Dijelaskan lengkap: peran, kontribusi, fitur, dan teknologi.',
    othersHeading: 'Proyek Lainnya',
    othersHint: 'Ringkas: klien, periode, peran, dan teknologi.',
    personalHeading: 'Proyek Pribadi dan Pembelajaran',
    personalHint:
        'Aplikasi demo Machine Learning dan Deep Learning. Dipisahkan dari proyek klien agar tidak terbaca sebagai pengalaman kerja.',
    roleOwner: 'Penanggung jawab',
    screenshotMissing: 'Screenshot belum tersedia',
    detailSummary: 'Ringkasan',
    detailContributions: 'Kontribusi saya',
    detailFeatures: 'Fitur utama',
    detailTech: 'Teknologi',
    tierFeatured: 'Proyek unggulan',
    tierOther: 'Proyek lain',
    tierPersonal: 'Proyek pribadi',
    allProjects: 'Semua proyek',
    nextLabel: 'BERIKUTNYA',
    previousLabel: 'SEBELUMNYA',
    zoomScreenshot: 'Perbesar screenshot',
    infoTitle: 'INFORMASI PROYEK',
    infoClient: 'Klien',
    infoPeriod: 'Periode',
    infoRole: 'Peran',
    infoPlatform: 'Platform',
    infoLanguage: 'Bahasa',
    infoFlutter: 'Versi Flutter',
    infoState: 'State management',
    infoArchitecture: 'Arsitektur',
    infoModel: 'Model',
    resumeLabel: 'Resume',
    resumeTitle: 'Pengalaman kerja',
    education: 'Pendidikan',
    languages: 'Bahasa',
    publications: 'Publikasi teknis',
    selectedCerts: 'Sertifikasi pilihan',
    allCerts: 'Semua sertifikat',
    skillLabel: 'Skill',
    skillTitle: 'Skill dan teknologi',
    eduDateTodo: 'Tanggal pendidikan (Jan 2018 – Okt 2021) belum dikonfirmasi.',
    placement: 'Penempatan',
    currentRole: 'Saat ini',
    certLabel: 'Sertifikasi',
    certImageMissing: 'Gambar sertifikat belum tersedia',
    ebookLabel: 'Ebook',
    seriesWord: 'SERI',
    hideParts: 'Sembunyikan bagian',
    close: 'Tutup',
    closeEsc: 'Tutup (Esc)',
    lightboxHint: 'Klik di luar gambar atau tekan Esc untuk menutup',
    lightboxPrev: 'Sebelumnya',
    lightboxNext: 'Berikutnya',
    todoTitle: 'TODO / KONFIRMASI',
    ebookPartsOf: (n) => '$n bagian e-book',
    partsCount: (n) => '$n bagian',
    showParts: (n) => 'Lihat $n bagian',
    certCount: (c, t) => '$c sertifikat, $t topik',
    ebookCount: (s, p) => '$s seri, $p bagian',
    zoomCert: (t) => 'Perbesar sertifikat $t',
    openDetail: (n) => 'Buka detail $n',
    photoOf: (n) => 'Foto $n',
  );

  static final AppStrings en = AppStrings(
    siteTitle: 'Fahmi Abdul Aziz | Mobile Developer',
    navHome: 'Home',
    navResume: 'Resume',
    navPortfolio: 'Portfolio',
    navEbook: 'E-books',
    navCert: 'Certifications',
    madeWith: 'Built with Flutter Web',
    openMenu: 'Open menu',
    closeMenu: 'Close menu',
    homeLabel: 'Home',
    contactMe: 'Contact me',
    backToTop: 'Back to top',
    switchLanguage: 'Switch language',
    loadFailed: 'Failed to load portfolio data.',
    notFound: 'Page not found.',
    backHome: 'Back to home',
    projectNotFound: 'Project not found.',
    heroHello: "HELLO, I'M",
    heroIm: "I'm a ",
    viewProjects: 'View projects',
    statYears: 'Years of experience',
    statProjects: 'App projects',
    statEbookParts: 'E-book parts',
    statCerts: 'Certificates',
    aboutLabel: 'About me',
    aboutTitle: 'From the first feature to production support',
    whatLabel: 'What I do',
    whatTitle: 'My three areas of focus',
    learningNow: 'Currently learning: ',
    portfolioLabel: 'Portfolio',
    featuredTitle: 'Featured projects',
    featuredSubtitle:
        'A selection of the projects that best represent my work. Click a card to see my role and contributions.',
    viewAllProjects: 'View all projects',
    techLabel: 'Technologies',
    techTitle: 'What I use, by level of proficiency',
    techSubtitle:
        'Separated to be honest: what I use day to day at work, what I have used on specific projects, and what is still basic.',
    ctaKicker: "LET'S WORK TOGETHER",
    ctaTitle: 'Have a mobile app you want built or maintained?',
    ctaBody:
        'I am open to opportunities as a Flutter Developer or Android Developer. Reach me by email or WhatsApp.',
    portfolioTitle: 'Projects I have worked on',
    portfolioSubtitle:
        'Mobile apps for state-owned enterprises and government agencies: from featured projects (case studies) to brief project entries and personal projects. Pick one to see its role, contributions, and technologies.',
    filterAll: 'All',
    countFeatured: 'featured',
    countOthers: 'other projects',
    countPersonal: 'personal projects',
    featuredHeading: 'Featured Projects',
    featuredHint:
        'Described in full: role, contributions, features, and technologies.',
    othersHeading: 'Other Projects',
    othersHint: 'In brief: client, period, role, and technologies.',
    personalHeading: 'Personal and Learning Projects',
    personalHint:
        'Machine Learning and Deep Learning demo apps. Kept separate from client projects so they are not read as work experience.',
    roleOwner: 'Project owner',
    screenshotMissing: 'Screenshot not available yet',
    detailSummary: 'Summary',
    detailContributions: 'My contributions',
    detailFeatures: 'Key features',
    detailTech: 'Technologies',
    tierFeatured: 'Featured project',
    tierOther: 'Other project',
    tierPersonal: 'Personal project',
    allProjects: 'All projects',
    nextLabel: 'NEXT',
    previousLabel: 'PREVIOUS',
    zoomScreenshot: 'Enlarge screenshot',
    infoTitle: 'PROJECT INFORMATION',
    infoClient: 'Client',
    infoPeriod: 'Period',
    infoRole: 'Role',
    infoPlatform: 'Platform',
    infoLanguage: 'Language',
    infoFlutter: 'Flutter version',
    infoState: 'State management',
    infoArchitecture: 'Architecture',
    infoModel: 'Model',
    resumeLabel: 'Resume',
    resumeTitle: 'Work experience',
    education: 'Education',
    languages: 'Languages',
    publications: 'Technical publications',
    selectedCerts: 'Selected certifications',
    allCerts: 'All certificates',
    skillLabel: 'Skills',
    skillTitle: 'Skills and technologies',
    eduDateTodo:
        'Education dates (Jan 2018 – Oct 2021) have not been confirmed.',
    placement: 'Placement',
    currentRole: 'Current',
    certLabel: 'Certifications',
    certImageMissing: 'Certificate image not available yet',
    ebookLabel: 'E-books',
    seriesWord: 'SERIES',
    hideParts: 'Hide parts',
    close: 'Close',
    closeEsc: 'Close (Esc)',
    lightboxHint: 'Click outside the image or press Esc to close',
    lightboxPrev: 'Previous',
    lightboxNext: 'Next',
    todoTitle: 'TODO / CONFIRM',
    ebookPartsOf: (n) => '$n e-book parts',
    partsCount: (n) => '$n parts',
    showParts: (n) => 'View $n parts',
    certCount: (c, t) => '$c certificates, $t topics',
    ebookCount: (s, p) => '$s series, $p parts',
    zoomCert: (t) => 'Enlarge certificate $t',
    openDetail: (n) => 'Open details for $n',
    photoOf: (n) => 'Photo of $n',
  );
}

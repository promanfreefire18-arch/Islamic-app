import 'package:flutter/material.dart';

void main() => runApp(const MusfiqIslamicApp());

const Color pageGreen = Color(0xFFE8F0E9);
const Color deepGreen = Color(0xFF214B35);
const Color cardGreen = Color(0xFFF5F8F5);

class MusfiqIslamicApp extends StatefulWidget {
  const MusfiqIslamicApp({super.key});

  @override
  State<MusfiqIslamicApp> createState() => _MusfiqIslamicAppState();
}

class _MusfiqIslamicAppState extends State<MusfiqIslamicApp> {
  Locale locale = const Locale('en');

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Musfiq Islamic App',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: pageGreen,
        colorScheme: ColorScheme.fromSeed(seedColor: deepGreen),
        appBarTheme: const AppBarTheme(
          backgroundColor: pageGreen,
          foregroundColor: deepGreen,
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardTheme(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      home: AppShell(
        locale: locale,
        onLocaleChanged: (value) => setState(() => locale = value),
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  final Locale locale;
  final ValueChanged<Locale> onLocaleChanged;

  const AppShell({
    super.key,
    required this.locale,
    required this.onLocaleChanged,
  });

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int selectedIndex = 0;

  String tr(String en, String bn, String ar) {
    switch (widget.locale.languageCode) {
      case 'bn':
        return bn;
      case 'ar':
        return ar;
      default:
        return en;
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(tr: tr, onOpen: (i) => setState(() => selectedIndex = i)),
      QuranPage(tr: tr),
      PrayerPage(tr: tr),
      CalendarPage(tr: tr),
      DuaPage(tr: tr),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Musfiq Islamic',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: tr('Language', 'ভাষা', 'اللغة'),
            onPressed: () => _showLanguagePicker(context),
            icon: const Icon(Icons.translate_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: pageGreen,
        selectedIndex: selectedIndex,
        onDestinationSelected: (i) => setState(() => selectedIndex = i),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_outlined), label: tr('Home', 'হোম', 'الرئيسية')),
          NavigationDestination(icon: const Icon(Icons.menu_book_outlined), label: tr('Quran', 'কুরআন', 'القرآن')),
          NavigationDestination(icon: const Icon(Icons.access_time), label: tr('Prayer', 'নামাজ', 'الصلاة')),
          NavigationDestination(icon: const Icon(Icons.calendar_month_outlined), label: tr('Calendar', 'ক্যালেন্ডার', 'التقويم')),
          NavigationDestination(icon: const Icon(Icons.favorite_border), label: tr('Dua', 'দোয়া', 'الدعاء')),
        ],
      ),
    );
  }

  void _showLanguagePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Choose language / ভাষা নির্বাচন', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: deepGreen)),
              const SizedBox(height: 12),
              _languageTile(context, 'বাংলা', const Locale('bn')),
              _languageTile(context, 'English', const Locale('en')),
              _languageTile(context, 'العربية', const Locale('ar')),
            ],
          ),
        ),
      ),
    );
  }

  Widget _languageTile(BuildContext context, String label, Locale value) {
    return ListTile(
      title: Text(label),
      trailing: widget.locale == value ? const Icon(Icons.check_circle, color: deepGreen) : null,
      onTap: () {
        widget.onLocaleChanged(value);
        Navigator.pop(context);
      },
    );
  }
}

class HomePage extends StatelessWidget {
  final String Function(String, String, String) tr;
  final ValueChanged<int> onOpen;
  const HomePage({super.key, required this.tr, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(color: deepGreen, borderRadius: BorderRadius.circular(22)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(tr('Assalamu Alaikum', 'আসসালামু আলাইকুম', 'السلام عليكم'),
                style: const TextStyle(color: Colors.white70, fontSize: 14)),
              const SizedBox(height: 10),
              Text(tr('Welcome to Musfiq Islamic', 'Musfiq Islamic-এ স্বাগতম', 'مرحباً بك في Musfiq Islamic'),
                style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(tr('A simple companion for your daily worship.', 'প্রতিদিনের ইবাদতের সহজ সঙ্গী।', 'رفيق بسيط لعبادتك اليومية.'),
                style: const TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Text(tr('Explore', 'এক্সপ্লোর করুন', 'استكشف'),
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: deepGreen)),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.25,
          children: [
            FeatureTile(icon: Icons.menu_book_rounded, title: tr('Holy Quran', 'পবিত্র কুরআন', 'القرآن الكريم'), onTap: () => onOpen(1)),
            FeatureTile(icon: Icons.mosque_rounded, title: tr('Prayer & Azan', 'নামাজ ও আজান', 'الصلاة والأذان'), onTap: () => onOpen(2)),
            FeatureTile(icon: Icons.calendar_month_rounded, title: tr('Islamic Calendar', 'ইসলামিক ক্যালেন্ডার', 'التقويم الهجري'), onTap: () => onOpen(3)),
            FeatureTile(icon: Icons.volunteer_activism_rounded, title: tr('Dua & Dhikr', 'দোয়া ও যিকির', 'الدعاء والذكر'), onTap: () => onOpen(4)),
          ],
        ),
        const SizedBox(height: 18),
        Card(
          child: ListTile(
            leading: const Icon(Icons.info_outline, color: deepGreen),
            title: Text(tr('Made to be simple and ad-free', 'সহজ ও বিজ্ঞাপনমুক্তভাবে তৈরি', 'مصمم ليكون بسيطاً وبدون إعلانات')),
            subtitle: Text(tr('No ads or paid subscription.', 'কোনো বিজ্ঞাপন বা পেইড সাবস্ক্রিপশন নেই।', 'لا إعلانات ولا اشتراك مدفوع.')),
          ),
        ),
      ],
    );
  }
}

class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  const FeatureTile({super.key, required this.icon, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 30, color: deepGreen),
              const SizedBox(height: 12),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700, color: deepGreen)),
            ],
          ),
        ),
      ),
    );
  }
}

class QuranPage extends StatelessWidget {
  final String Function(String, String, String) tr;
  const QuranPage({super.key, required this.tr});

  @override
  Widget build(BuildContext context) => InfoPage(
    title: tr('Holy Quran', 'পবিত্র কুরআন', 'القرآن الكريم'),
    intro: tr('Read, understand and listen to the Quran.', 'কুরআন পড়ুন, বুঝুন ও শুনুন।', 'اقرأ القرآن وافهمه واستمع إليه.'),
    items: [
      tr('Arabic text — verified Quran text will be added', 'আরবি মূল পাঠ — যাচাইকৃত কুরআনের পাঠ যুক্ত করা হবে', 'النص العربي — ستتم إضافة نص قرآني موثوق'),
      tr('Easy pronunciation guide', 'সহজ বাংলা উচ্চারণ', 'دليل نطق مبسط'),
      tr('Translation and explanation', 'অনুবাদ ও ব্যাখ্যা', 'الترجمة والتفسير'),
      tr('Verse audio playback', 'প্রতিটি আয়াতের অডিও', 'تشغيل صوت الآيات'),
    ],
    note: tr('Quran text, translations and recitations must be sourced and checked before release.', 'প্রকাশের আগে কুরআনের পাঠ, অনুবাদ ও তিলাওয়াত নির্ভরযোগ্য উৎস থেকে যাচাই করে যুক্ত করতে হবে।', 'يجب التحقق من النص والترجمات والتلاوات من مصادر موثوقة قبل النشر.'),
  );
}

class PrayerPage extends StatelessWidget {
  final String Function(String, String, String) tr;
  const PrayerPage({super.key, required this.tr});

  @override
  Widget build(BuildContext context) => InfoPage(
    title: tr('Prayer Times & Azan', 'নামাজের সময় ও আজান', 'مواقيت الصلاة والأذان'),
    intro: tr('Prayer schedule for your location.', 'আপনার অবস্থান অনুযায়ী নামাজের সময়সূচি।', 'مواقيت الصلاة حسب موقعك.'),
    items: [
      tr('Fajr', 'ফজর', 'الفجر'),
      tr('Dhuhr', 'যোহর', 'الظهر'),
      tr('Asr', 'আসর', 'العصر'),
      tr('Maghrib', 'মাগরিব', 'المغرب'),
      tr('Isha', 'এশা', 'العشاء'),
    ],
    note: tr('Prayer times and Azan notifications are not active in this starter build. They require location permission, a verified calculation method and notification setup.', 'এই প্রাথমিক সংস্করণে নামাজের সময় ও আজান নোটিফিকেশন এখনো চালু নয়। এর জন্য লোকেশন অনুমতি, যাচাইকৃত হিসাব পদ্ধতি ও নোটিফিকেশন সেটআপ লাগবে।', 'مواقيت الصلاة والتنبيهات غير مفعلة في هذه النسخة الأولية.'),
  );
}

class CalendarPage extends StatelessWidget {
  final String Function(String, String, String) tr;
  const CalendarPage({super.key, required this.tr});

  @override
  Widget build(BuildContext context) => InfoPage(
    title: tr('Islamic Calendar', 'ইসলামিক ক্যালেন্ডার', 'التقويم الهجري'),
    intro: tr('Hijri months and Ramadan planner.', 'হিজরি মাস ও রমজান পরিকল্পনা।', 'الأشهر الهجرية ومخطط رمضان.'),
    items: [
      tr('Hijri month view', 'আরবি মাসের ক্যালেন্ডার', 'عرض الأشهر الهجرية'),
      tr('Ramadan timetable', 'রমজানের সময়সূচি', 'جدول رمضان'),
      tr('Sehri and Iftar times', 'সেহরি ও ইফতারের সময়', 'مواقيت السحور والإفطار'),
      tr('Important Islamic dates', 'গুরুত্বপূর্ণ ইসলামিক দিন', 'المناسبات الإسلامية'),
    ],
    note: tr('Hijri dates can vary by local moon sighting. Local authority announcements should be followed.', 'চাঁদ দেখার কারণে হিজরি তারিখে পার্থক্য হতে পারে। স্থানীয় কর্তৃপক্ষের ঘোষণা অনুসরণ করতে হবে।', 'قد تختلف التواريخ الهجرية حسب رؤية الهلال المحلية.'),
  );
}

class DuaPage extends StatelessWidget {
  final String Function(String, String, String) tr;
  const DuaPage({super.key, required this.tr});

  @override
  Widget build(BuildContext context) => InfoPage(
    title: tr('Dua & Dhikr', 'দোয়া ও যিকির', 'الدعاء والذكر'),
    intro: tr('Daily supplications and remembrance.', 'প্রতিদিনের দোয়া ও যিকির।', 'أدعية وأذكار يومية.'),
    items: [
      tr('Morning and evening adhkar', 'সকাল ও সন্ধ্যার যিকির', 'أذكار الصباح والمساء'),
      tr('Before sleeping', 'ঘুমানোর আগে', 'قبل النوم'),
      tr('Before and after meals', 'খাওয়ার আগে ও পরে', 'قبل الطعام وبعده'),
      tr('Daily duas', 'দৈনন্দিন দোয়া', 'أدعية يومية'),
    ],
    note: tr('Verified Arabic text, transliteration and translation will be added from trusted references.', 'বিশ্বস্ত সূত্র থেকে যাচাইকৃত আরবি, উচ্চারণ ও অনুবাদ যুক্ত করা হবে।', 'ستتم إضافة النص العربي والنقل الصوتي والترجمة من مراجع موثوقة.'),
  );
}

class InfoPage extends StatelessWidget {
  final String title;
  final String intro;
  final List<String> items;
  final String note;
  const InfoPage({super.key, required this.title, required this.intro, required this.items, required this.note});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: deepGreen)),
      const SizedBox(height: 8),
      Text(intro, style: const TextStyle(color: Colors.black87)),
      const SizedBox(height: 16),
      ...items.map((item) => Card(
        child: ListTile(
          leading: const Icon(Icons.check_circle_outline, color: deepGreen),
          title: Text(item),
        ),
      )),
      const SizedBox(height: 12),
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: const Color(0xFFDCE9DE), borderRadius: BorderRadius.circular(14)),
        child: Text(note, style: const TextStyle(color: deepGreen, height: 1.45)),
      ),
    ],
  );
}

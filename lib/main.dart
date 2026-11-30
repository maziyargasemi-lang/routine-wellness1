
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const RoutineApp());
}

const Color olive = Color(0xFF687D58);
const Color darkOlive = Color(0xFF344A35);
const Color cream = Color(0xFFF7F5EF);
const Color softGreen = Color(0xFFE7EDE3);
const Color lightCard = Color(0xFFFFFFFF);

class RoutineApp extends StatelessWidget {
  const RoutineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'روتین | سبک زندگی سالم',
      debugShowCheckedModeBanner: false,
      locale: const Locale('fa'),
      supportedLocales: const [
        Locale('fa'),
        Locale('en'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: olive,
          primary: olive,
          surface: cream,
        ),
        fontFamily: 'Roboto',
      ),
      home: const RoutineNavigation(),
    );
  }
}

class RoutineNavigation extends StatefulWidget {
  const RoutineNavigation({super.key});

  @override
  State<RoutineNavigation> createState() => _RoutineNavigationState();
}

class _RoutineNavigationState extends State<RoutineNavigation> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    HomePage(),
    WorkoutPage(),
    NutritionPage(),
    HabitsPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: IndexedStack(
            index: currentIndex,
            children: pages,
          ),
        ),
        bottomNavigationBar: NavigationBar(
          backgroundColor: Colors.white,
          indicatorColor: softGreen,
          selectedIndex: currentIndex,
          onDestinationSelected: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'خانه',
            ),
            NavigationDestination(
              icon: Icon(Icons.fitness_center_outlined),
              selectedIcon: Icon(Icons.fitness_center),
              label: 'ورزش',
            ),
            NavigationDestination(
              icon: Icon(Icons.restaurant_outlined),
              selectedIcon: Icon(Icons.restaurant),
              label: 'تغذیه',
            ),
            NavigationDestination(
              icon: Icon(Icons.check_circle_outline),
              selectedIcon: Icon(Icons.check_circle),
              label: 'عادت‌ها',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'پروفایل',
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- HOME ----------------

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'سلام، به روتین خوش اومدی 🌱',
                    style: TextStyle(
                      color: olive,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'امروز برای خودت وقت بذار',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: darkOlive,
                    ),
                  ),
                ],
              ),
            ),
            const CircleAvatar(
              radius: 25,
              backgroundColor: softGreen,
              child: Icon(
                Icons.spa_outlined,
                color: darkOlive,
                size: 28,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const WelcomeCard(),
        const SizedBox(height: 26),
        const SectionHeader(
          title: 'زندگی سالم از همین امروز',
          subtitle: 'قدم‌های کوچیک',
        ),
        const SizedBox(height: 14),
        const Row(
          children: [
            Expanded(
              child: DashboardCard(
                icon: Icons.fitness_center,
                title: 'ورزش',
                value: '۱۵ دقیقه',
                subtitle: 'تحرک امروز',
                color: Color(0xFFE7EDE3),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: DashboardCard(
                icon: Icons.restaurant_menu,
                title: 'تغذیه',
                value: '۳ وعده',
                subtitle: 'تغذیه متعادل',
                color: Color(0xFFF1E8D8),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Row(
          children: [
            Expanded(
              child: DashboardCard(
                icon: Icons.water_drop_outlined,
                title: 'آب',
                value: '۸ لیوان',
                subtitle: 'هدف پیشنهادی',
                color: Color(0xFFDCEBF0),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: DashboardCard(
                icon: Icons.bedtime_outlined,
                title: 'خواب',
                value: '۸ ساعت',
                subtitle: 'استراحت کافی',
                color: Color(0xFFECE4F1),
              ),
            ),
          ],
        ),
        const SizedBox(height: 26),
        const SectionHeader(
          title: 'یادآوری‌های روزانه',
          subtitle: 'مراقبت از خود',
        ),
        const SizedBox(height: 12),
        const ReminderCard(
          icon: Icons.directions_walk,
          title: 'کمی قدم بزن',
          subtitle: 'چند دقیقه حرکت بهت حس بهتری می‌ده.',
        ),
        const ReminderCard(
          icon: Icons.water_drop_outlined,
          title: 'آب نوشیدن رو فراموش نکن',
          subtitle: 'در طول روز به اندازه نیاز بدنت آب بنوش.',
        ),
        const ReminderCard(
          icon: Icons.nightlight_outlined,
          title: 'به خواب خودت اهمیت بده',
          subtitle: 'یک خواب منظم به بازیابی انرژی کمک می‌کنه.',
        ),
        const SizedBox(height: 20),
        const MotivationCard(),
      ],
    );
  }
}

class WelcomeCard extends StatelessWidget {
  const WelcomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: darkOlive,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'شروع یک روز بهتر',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'قدم‌های کوچک،\nتغییرهای بزرگ ✨',
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              height: 1.5,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.13),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Text(
              'هر روز، یک قدم سالم‌تر',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const SectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: darkOlive,
          ),
        ),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 11,
            color: olive,
          ),
        ),
      ],
    );
  }
}

class DashboardCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;
  final Color color;

  const DashboardCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 26, color: darkOlive),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              color: darkOlive,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: darkOlive,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 11,
              color: olive,
            ),
          ),
        ],
      ),
    );
  }
}

class ReminderCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const ReminderCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: lightCard,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: softGreen,
            child: Icon(icon, color: darkOlive),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: darkOlive,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: olive,
                    fontSize: 11,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MotivationCard extends StatelessWidget {
  const MotivationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: softGreen,
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.favorite_outline, color: darkOlive, size: 28),
          SizedBox(height: 10),
          Text(
            'یادت باشه',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: darkOlive,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'لازم نیست کامل باشی؛ فقط کافیه هر روز کمی برای سلامتی خودت تلاش کنی.',
            style: TextStyle(
              color: darkOlive,
              height: 1.8,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- WORKOUT ----------------

class WorkoutPage extends StatelessWidget {
  const WorkoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ContentPage(
      title: 'ورزش',
      description: 'بدنت رو با حرکت‌های کوچیک قوی‌تر کن.',
      icon: Icons.fitness_center,
      items: [
        'تمرین‌های روزانه',
        'ورزش بدون تجهیزات',
        'تمرین قدرتی',
        'حرکات کششی',
        'آمادگی جسمانی',
      ],
    );
  }
}

// ---------------- NUTRITION ----------------

class NutritionPage extends StatelessWidget {
  const NutritionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ContentPage(
      title: 'تغذیه سالم',
      description: 'انتخاب‌های بهتر، انرژی بیشتر.',
      icon: Icons.restaurant_menu,
      items: [
        'صبحانه سالم',
        'ناهار متعادل',
        'شام سبک',
        'میان‌وعده‌های سالم',
        'دستور پخت',
      ],
    );
  }
}

// ---------------- HABITS ----------------

class HabitsPage extends StatelessWidget {
  const HabitsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ContentPage(
      title: 'عادت‌های سالم',
      description: 'هر روز یک قدم به سبک زندگی بهتر نزدیک شو.',
      icon: Icons.check_circle_outline,
      items: [
        'آب خوردن',
        'پیاده‌روی',
        'خواب منظم',
        'مطالعه',
        'آرامش و مدیتیشن',
      ],
    );
  }
}

// ---------------- PROFILE ----------------

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ContentPage(
      title: 'پروفایل من',
      description: 'مسیر سلامتی تو، با انتخاب‌های خودت.',
      icon: Icons.person_outline,
      items: [
        'اطلاعات شخصی',
        'اهداف سلامتی',
        'گزارش پیشرفت',
        'اشتراک پرمیوم',
        'تنظیمات',
      ],
    );
  }
}

// ---------------- GENERIC CONTENT PAGE ----------------

class ContentPage extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final List<String> items;

  const ContentPage({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 12),
        Icon(icon, size: 44, color: olive),
        const SizedBox(height: 14),
        Text(
          title,
          style: const TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: darkOlive,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          style: const TextStyle(
            color: olive,
            fontSize: 14,
            height: 1.7,
          ),
        ),
        const SizedBox(height: 24),
        ...items.map(
          (item) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: lightCard,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Icon(Icons.circle_outlined, color: olive, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item,
                    style: const TextStyle(
                      color: darkOlive,
                      fontSize: 15,
                    ),
                  ),
                ),
                const Icon(Icons.chevron_left, color: olive),
              ],
            ),
          ),
        ),
      ],
    );
  }
}


import 'package:flutter/material.dart';

void main() {
  runApp(const RoutineApp());
}

const Color olive = Color(0xFF657B54);
const Color darkOlive = Color(0xFF354936);
const Color cream = Color(0xFFF7F5ED);
const Color softGreen = Color(0xFFE7EDE2);

class RoutineApp extends StatelessWidget {
  const RoutineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'روتین',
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
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int selectedIndex = 0;
  int glasses = 0;

  final List<Widget> pages = const [
    HomePage(),
    WorkoutPage(),
    NutritionPage(),
    HabitsPage(),
    ProfilePage(),
  ];

  final List<String> titles = [
    'روتین',
    'ورزش',
    'تغذیه',
    'عادت‌ها',
    'پروفایل',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: pages[selectedIndex],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: softGreen,
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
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
            label: 'من',
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'سلام، به روتین خوش اومدی 🌱',
                    style: TextStyle(color: olive, fontSize: 14),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'امروز برای خودت وقت بذار',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: darkOlive,
                    ),
                  ),
                ],
              ),
              CircleAvatar(
                radius: 25,
                backgroundColor: softGreen,
                child: Icon(Icons.spa, color: darkOlive, size: 28),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: darkOlive,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'شروع یک روز بهتر',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 8),
                const Text(
                  'قدم‌های کوچک،\nتغییرهای بزرگ ✨',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    height: 1.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.13),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Text(
                    'به خودت قول بده امروز رو بهتر بسازی',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const SectionTitle(title: 'برنامه امروز', subtitle: 'یک شروع ساده'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: SummaryCard(
                  icon: Icons.fitness_center,
                  title: 'ورزش',
                  value: '۱۵ دقیقه',
                  subtitle: 'حرکت کن',
                  color: const Color(0xFFE7EDE2),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SummaryCard(
                  icon: Icons.restaurant_menu,
                  title: 'تغذیه',
                  value: '۳ وعده',
                  subtitle: 'متعادل بخور',
                  color: const Color(0xFFF1E8D8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: SummaryCard(
                  icon: Icons.water_drop_outlined,
                  title: 'آب',
                  value: '۸ لیوان',
                  subtitle: 'هدف روزانه',
                  color: const Color(0xFFDCEBF0),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SummaryCard(
                  icon: Icons.bedtime_outlined,
                  title: 'خواب',
                  value: '۸ ساعت',
                  subtitle: 'استراحت کافی',
                  color: const Color(0xFFECE4F1),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const SectionTitle(title: 'یادآوری امروز', subtitle: 'به خودت اهمیت بده'),
          const SizedBox(height: 12),
          const ReminderTile(
            icon: Icons.directions_walk,
            title: 'کمی قدم بزن',
            subtitle: 'حتی ۱۰ دقیقه حرکت هم مفیده',
          ),
          const ReminderTile(
            icon: Icons.local_drink_outlined,
            title: 'آب بنوش',
            subtitle: 'در طول روز آب خوردن رو فراموش نکن',
          ),
          const ReminderTile(
            icon: Icons.nightlight_outlined,
            title: 'به موقع بخواب',
            subtitle: 'یک خواب خوب بهت انرژی می‌ده',
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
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
                SizedBox(height: 6),
                Text(
                  'لازم نیست کامل باشی؛ فقط کافیه هر روز کمی برای سلامتی خودت تلاش کنی.',
                  style: TextStyle(color: darkOlive, height: 1.8),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;

  const SectionTitle({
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
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: darkOlive,
          ),
        ),
        Text(subtitle, style: const TextStyle(fontSize: 11, color: olive)),
      ],
    );
  }
}

class SummaryCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;
  final Color color;

  const SummaryCard({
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
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: darkOlive, size: 25),
          const SizedBox(height: 14),
          Text(title, style: const TextStyle(color: darkOlive, fontSize: 13)),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              color: darkOlive,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(subtitle, style: const TextStyle(color: olive, fontSize: 11)),
        ],
      ),
    );
  }
}

class ReminderTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const ReminderTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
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
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: olive, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class WorkoutPage extends StatelessWidget {
  const WorkoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SimpleSectionPage(
      title: 'ورزش',
      description: 'بدنت رو با حرکت‌های کوچیک قوی‌تر کن.',
      icon: Icons.fitness_center,
      items: const [
        'تمرین‌های روزانه',
        'ورزش بدون تجهیزات',
        'تمرین قدرتی',
        'حرکات کششی',
        'آمادگی جسمانی',
      ],
    );
  }
}

class NutritionPage extends StatelessWidget {
  const NutritionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SimpleSectionPage(
      title: 'تغذیه سالم',
      description: 'انتخاب‌های بهتر، انرژی بیشتر.',
      icon: Icons.restaurant_menu,
      items: const [
        'صبحانه سالم',
        'ناهار متعادل',
        'شام سبک',
        'میان‌وعده‌های سالم',
        'دستور پخت',
      ],
    );
  }
}

class HabitsPage extends StatelessWidget {
  const HabitsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SimpleSectionPage(
      title: 'عادت‌های سالم',
      description: 'هر روز یک قدم به سبک زندگی بهتر نزدیک شو.',
      icon: Icons.check_circle_outline,
      items: const [
        'آب خوردن',
        'پیاده‌روی',
        'خواب منظم',
        'مطالعه',
        'آرامش و مدیتیشن',
      ],
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SimpleSectionPage(
      title: 'پروفایل من',
      description: 'مسیر سلامتی تو، با انتخاب‌های خودت.',
      icon: Icons.person_outline,
      items: const [
        'اطلاعات شخصی',
        'اهداف سلامتی',
        'گزارش پیشرفت',
        'اشتراک پرمیوم',
        'تنظیمات',
      ],
    );
  }
}

class SimpleSectionPage extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final List<String> items;

  const SimpleSectionPage({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          Icon(icon, size: 42, color: olive),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: darkOlive,
            ),
          ),
          const SizedBox(height: 8),
          Text(description, style: const TextStyle(color: olive, fontSize: 14)),
          const SizedBox(height: 24),
          ...items.map(
            (item) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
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
      ),
    );
  }
}

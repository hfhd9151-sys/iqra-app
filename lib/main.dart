import 'package:flutter/material.dart';

void main() {
  runApp(const IqraApp());
}

const Color darkGreen = Color(0xFF123D32);
const Color gold = Color(0xFFC5A45D);
const Color ivory = Color(0xFFF8F6EF);

class IqraApp extends StatelessWidget {
  const IqraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'اقرأ',
      theme: ThemeData(
        scaffoldBackgroundColor: ivory,
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(
          seedColor: darkGreen,
          primary: darkGreen,
        ),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: MainScreen(),
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<String> titles = [
    'الرئيسية',
    'الكتب',
    'المجلات',
    'مكتبتي',
    'حسابي',
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(),
      const BooksPage(),
      const MagazinesPage(),
      const LibraryPage(),
      const AccountPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: ivory,
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.menu_book_rounded,
                color: darkGreen, size: 29),
            const SizedBox(width: 9),
            const Text(
              'اقرأ',
              style: TextStyle(
                color: darkGreen,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: darkGreen),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none,
                color: darkGreen),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: Color(0xFFEAE6DC)),
          ),
        ),
        child: NavigationBar(
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFFE8EFEA),
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) {
            setState(() => selectedIndex = index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: darkGreen),
              label: 'الرئيسية',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              label: 'الكتب',
            ),
            NavigationDestination(
              icon: Icon(Icons.auto_stories_outlined),
              label: 'المجلات',
            ),
            NavigationDestination(
              icon: Icon(Icons.bookmark_border),
              label: 'مكتبتي',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              label: 'حسابي',
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(23),
          decoration: BoxDecoration(
            color: darkGreen,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'مرحباً بك في اقرأ',
                style: TextStyle(
                  color: gold,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'رحلتك إلى المعرفة\nتبدأ من هنا.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  height: 1.6,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 18),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: gold,
                  foregroundColor: darkGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('اكتشف المكتبة'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const SectionTitle(title: 'أحدث الكتب'),
        const SizedBox(height: 14),
        SizedBox(
          height: 190,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              BookCard(title: 'رحلة المعرفة', category: 'ثقافة'),
              BookCard(title: 'طريق النجاح', category: 'تطوير الذات'),
              BookCard(title: 'حكايات التاريخ', category: 'تاريخ'),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const SectionTitle(title: 'أحدث المجلات'),
        const SizedBox(height: 14),
        const MagazineCard(
          title: 'مجلة اقرأ',
          subtitle: 'العدد الجديد • ديسمبر 2026',
        ),
        const SizedBox(height: 15),
        const MagazineCard(
          title: 'مجلة المعرفة',
          subtitle: 'موضوعات ثقافية وعلمية',
        ),
      ],
    );
  }
}

class BooksPage extends StatelessWidget {
  const BooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SectionTitle(title: 'مكتبة الكتب'),
        const SizedBox(height: 15),
        TextField(
          decoration: InputDecoration(
            hintText: 'ابحث عن كتاب أو مؤلف...',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 22),
        const Wrap(
          spacing: 9,
          runSpacing: 9,
          children: [
            CategoryChip(title: 'الكل'),
            CategoryChip(title: 'شعر'),
            CategoryChip(title: 'تاريخ'),
            CategoryChip(title: 'علوم'),
            CategoryChip(title: 'روايات'),
            CategoryChip(title: 'تطوير الذات'),
          ],
        ),
        const SizedBox(height: 25),
        const BookCard(
          title: 'رحلة المعرفة',
          category: 'ثقافة ومعرفة',
        ),
        const BookCard(
          title: 'طريق النجاح',
          category: 'تطوير الذات',
        ),
        const BookCard(
          title: 'حكايات التاريخ',
          category: 'تاريخ',
        ),
      ],
    );
  }
}

class MagazinesPage extends StatelessWidget {
  const MagazinesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        SectionTitle(title: 'المجلات والإصدارات'),
        SizedBox(height: 20),
        MagazineCard(
          title: 'مجلة اقرأ',
          subtitle: 'الإصدار الشهري الجديد',
        ),
        MagazineCard(
          title: 'مجلة المعرفة',
          subtitle: 'العلوم والثقافة',
        ),
        MagazineCard(
          title: 'مجلة التاريخ',
          subtitle: 'رحلة في صفحات الماضي',
        ),
      ],
    );
  }
}

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        SectionTitle(title: 'مكتبتي'),
        SizedBox(height: 15),
        EmptyBox(
          icon: Icons.menu_book_rounded,
          title: 'مكتبتك بانتظارك',
          subtitle: 'ستظهر هنا الكتب التي تقرؤها والمحفوظة لديك.',
        ),
      ],
    );
  }
}

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SectionTitle(title: 'حسابي'),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: darkGreen,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Column(
            children: [
              CircleAvatar(
                radius: 34,
                backgroundColor: gold,
                child: Icon(Icons.person, size: 38, color: darkGreen),
              ),
              SizedBox(height: 12),
              Text(
                'مرحباً بك',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'عضوية اقرأ',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const AccountTile(
          icon: Icons.person_outline,
          title: 'الملف الشخصي',
        ),
        const AccountTile(
          icon: Icons.workspace_premium_outlined,
          title: 'الاشتراك والعضوية',
        ),
        const AccountTile(
          icon: Icons.settings_outlined,
          title: 'الإعدادات',
        ),
        const AccountTile(
          icon: Icons.help_outline,
          title: 'المساعدة والدعم',
        ),
      ],
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: darkGreen,
        fontSize: 21,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class BookCard extends StatelessWidget {
  final String title;
  final String category;

  const BookCard({
    super.key,
    required this.title,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 135,
      margin: const EdgeInsets.only(left: 12, bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFECE7DB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFE8EEE8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                color: darkGreen,
                size: 48,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              color: darkGreen,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            category,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class MagazineCard extends StatelessWidget {
  final String title;
  final String subtitle;

  const MagazineCard({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 75,
            decoration: BoxDecoration(
              color: darkGreen,
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(
              Icons.auto_stories,
              color: gold,
              size: 30,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: darkGreen,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios,
              size: 16, color: gold),
        ],
      ),
    );
  }
}

class CategoryChip extends StatelessWidget {
  final String title;
  const CategoryChip({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(title),
      backgroundColor: Colors.white,
      side: const BorderSide(color: Color(0xFFE5DFD1)),
      labelStyle: const TextStyle(color: darkGreen),
    );
  }
}

class EmptyBox extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const EmptyBox({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(icon, size: 55, color: gold),
          const SizedBox(height: 15),
          Text(
            title,
            style: const TextStyle(
              color: darkGreen,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class AccountTile extends StatelessWidget {
  final IconData icon;
  final String title;

  const AccountTile({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: darkGreen),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 15),
      onTap: () {},
    );
  }
}

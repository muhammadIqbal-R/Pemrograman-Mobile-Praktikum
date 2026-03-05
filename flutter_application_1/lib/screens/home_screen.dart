import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'donasi_screen.dart';
import 'riwayat_screen.dart';
import 'artikel_screen.dart';
import 'konsultasi_screen.dart';
import 'notifikasi_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<_MenuItemData> _menuItems = [
    _MenuItemData(icon: Icons.ac_unit_rounded, label: 'Donasi'),
    _MenuItemData(icon: Icons.person_outline_rounded, label: 'Riwayat'),
    _MenuItemData(icon: Icons.medication_rounded, label: 'Artikel'),
    _MenuItemData(icon: Icons.local_hospital_outlined, label: 'Konsultasi'),
  ];

  final List<_ArticleData> _articles = [
    _ArticleData(
      author: 'Kristo Emanuel',
      authorAvatar: null,
      title: '3 Nutrisi Penting yang Dibutuhkan Oleh Bayi',
      excerpt: 'Itu adalah faktor penting yang harus dipenuhi oleh para pelari...',
      date: '12 Mar',
      readTime: '5 min',
      imageUrl: null,
    ),
    _ArticleData(
      author: 'dr. Sari Dewi',
      authorAvatar: null,
      title: 'Manfaat Olahraga Pagi untuk Kesehatan Jantung',
      excerpt: 'Olahraga pagi secara rutin terbukti dapat meningkatkan kesehatan kardiovaskular...',
      date: '10 Mar',
      readTime: '4 min',
      imageUrl: null,
    ),
  ];

  void _onMenuTap(String label) {
    switch (label) {
      case 'Donasi':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const DonasiScreen()),
        );
        break;
      case 'Riwayat':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const RiwayatScreen()),
        );
        break;
      case 'Artikel':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ArtikelScreen()),
        );
        break;
      case 'Konsultasi':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const KonsultasiScreen()),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    _buildHeader(),
                    const SizedBox(height: 20),
                    _buildSearchBar(),
                    const SizedBox(height: 28),
                    _buildMenuGrid(),
                    const SizedBox(height: 28),
                    const Text(
                      'Top Artikel',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._articles.map((article) => _buildArticleCard(article)),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            _buildBottomNav(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Halo,', style: TextStyle(fontSize: 14, color: AppColors.primary)),
              Text('Hi User', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const NotifikasiScreen()),
          ),
          child: Container(
            width: 40, height: 40,
            decoration: const BoxDecoration(shape: BoxShape.circle),
            child: const Icon(Icons.notifications_outlined, color: AppColors.textPrimary, size: 26),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: 44, height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primary.withOpacity(0.15),
            border: Border.all(color: AppColors.primary, width: 2),
          ),
          child: ClipOval(
            child: Image.asset(
              'assets/images/avatar.png', fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const Icon(Icons.person, color: AppColors.primary, size: 24),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 50,
      decoration: BoxDecoration(color: AppColors.inputBackground, borderRadius: BorderRadius.circular(14)),
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'Search',
          hintStyle: TextStyle(color: AppColors.textSecondary, fontSize: 15),
          prefixIcon: Icon(Icons.search, color: AppColors.textSecondary, size: 22),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  Widget _buildMenuGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 20,
      mainAxisSpacing: 8,
      childAspectRatio: 1.1,
      children: _menuItems.map((item) => _buildMenuItem(item)).toList(),
    );
  }

  Widget _buildMenuItem(_MenuItemData item) {
    return GestureDetector(
      onTap: () => _onMenuTap(item.label),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 76, height: 76,
            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            child: Icon(item.icon, color: Colors.white, size: 32),
          ),
          const SizedBox(height: 10),
          Text(item.label, style: const TextStyle(fontSize: 14, color: AppColors.textPrimary)),
        ],
      ),
    );
  }

  Widget _buildArticleCard(_ArticleData article) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32, height: 32,
                decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.primary.withOpacity(0.15)),
                child: ClipOval(
                  child: Image.asset('assets/images/avatar_author.png', fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.person, color: AppColors.primary, size: 18)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(child: Text(article.author, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textPrimary))),
              const Icon(Icons.more_horiz, color: AppColors.textSecondary, size: 20),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(article.title, maxLines: 2, overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary, height: 1.3)),
                    const SizedBox(height: 6),
                    Text(article.excerpt, maxLines: 2, overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, height: 1.4)),
                    const SizedBox(height: 8),
                    Row(children: [
                      Text(article.date, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                      const SizedBox(width: 6),
                      const Text('·', style: TextStyle(color: AppColors.textSecondary)),
                      const SizedBox(width: 6),
                      Text(article.readTime, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                    ]),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Container(
                width: 90, height: 90,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: AppColors.inputBackground),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset('assets/images/article_thumb.png', fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.image_outlined, color: AppColors.textSecondary, size: 32)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    final items = [
      _NavItemData(icon: Icons.home_rounded, label: 'Beranda'),
      _NavItemData(icon: Icons.calendar_today_outlined, label: 'Jadwal'),
      _NavItemData(icon: Icons.chat_bubble_outline_rounded, label: 'Chat'),
      _NavItemData(icon: Icons.person_outline_rounded, label: 'Profil'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 12, offset: const Offset(0, -2))],
      ),
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final item = items[index];
          final isActive = _currentIndex == index;
          return GestureDetector(
            onTap: () => setState(() => _currentIndex = index),
            behavior: HitTestBehavior.opaque,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: isActive
                  ? const EdgeInsets.symmetric(horizontal: 16, vertical: 8)
                  : const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary.withOpacity(0.12) : Colors.transparent,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  Icon(item.icon, color: isActive ? AppColors.primary : AppColors.textSecondary, size: 22),
                  if (isActive) ...[
                    const SizedBox(width: 6),
                    Text(item.label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary)),
                  ],
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _MenuItemData {
  final IconData icon;
  final String label;
  _MenuItemData({required this.icon, required this.label});
}

class _ArticleData {
  final String author;
  final String? authorAvatar;
  final String title;
  final String excerpt;
  final String date;
  final String readTime;
  final String? imageUrl;
  _ArticleData({required this.author, this.authorAvatar, required this.title, required this.excerpt, required this.date, required this.readTime, this.imageUrl});
}

class _NavItemData {
  final IconData icon;
  final String label;
  _NavItemData({required this.icon, required this.label});
}
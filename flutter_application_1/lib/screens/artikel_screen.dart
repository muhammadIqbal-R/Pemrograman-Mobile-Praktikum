import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class ArtikelScreen extends StatefulWidget {
  const ArtikelScreen({super.key});

  @override
  State<ArtikelScreen> createState() => _ArtikelScreenState();
}

class _ArtikelScreenState extends State<ArtikelScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedKategori = 'Pilih Kategori';
  String _selectedTag = 'Gaya Hidup';

  final List<String> _tags = ['Gaya Hidup', 'Nutrisi', 'Olahraga', 'Mental', 'Anak'];

  final List<_ArticleData> _articles = [
    _ArticleData(
      author: 'Kristo Emanuel',
      title: '3 Nutrisi Penting yang Dibutuhkan Oleh Bayi',
      excerpt: 'Itu adalah faktor penting yang harus dipenuhi oleh para pelari...',
      date: '12 Mar',
      readTime: '5 min',
      imagePath: 'assets/images/article_1.png',
    ),
    _ArticleData(
      author: 'Hans Folix',
      title: 'Gymnasium bukan cuman sekedar badan bagus',
      excerpt: 'Itu adalah faktor penting yang harus dipenuhi oleh para pemi...',
      date: '12 Mar',
      readTime: '5 min',
      imagePath: 'assets/images/article_2.png',
    ),
    _ArticleData(
      author: 'Hans Folix',
      title: 'Gymnasium bukan cuman sekedar badan bagus',
      excerpt: 'Itu adalah faktor penting yang harus dipenuhi oleh para pemi...',
      date: '12 Mar',
      readTime: '5 min',
      imagePath: 'assets/images/article_2.png',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // ─── Title ───────────────────────────────────────────────
              const Text(
                'Artikel',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 16),

              // ─── Search Bar ──────────────────────────────────────────
              Container(
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.inputBackground,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    hintText: 'Search',
                    hintStyle: TextStyle(
                        color: AppColors.textSecondary, fontSize: 15),
                    prefixIcon: Icon(Icons.search,
                        color: AppColors.textSecondary, size: 22),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 13),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // ─── Filter Row ──────────────────────────────────────────
              Row(
                children: [
                  // Dropdown kategori
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: AppColors.inputBackground,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedKategori,
                        isDense: true,
                        icon: const Icon(Icons.keyboard_arrow_down,
                            size: 18, color: AppColors.textPrimary),
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                        items: ['Pilih Kategori', 'Kesehatan', 'Gaya Hidup', 'Nutrisi']
                            .map((e) =>
                                DropdownMenuItem(value: e, child: Text(e)))
                            .toList(),
                        onChanged: (val) =>
                            setState(() => _selectedKategori = val!),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Tag chips (scrollable)
                  Expanded(
                    child: SizedBox(
                      height: 36,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _tags.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final tag = _tags[index];
                          final isSelected = _selectedTag == tag;
                          return GestureDetector(
                            onTap: () =>
                                setState(() => _selectedTag = tag),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.inputBackground,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                tag,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: isSelected
                                      ? Colors.white
                                      : AppColors.textPrimary,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // ─── Articles List ───────────────────────────────────────
              Expanded(
                child: ListView.separated(
                  itemCount: _articles.length,
                  separatorBuilder: (_, __) => const Divider(
                    color: AppColors.divider,
                    height: 1,
                    thickness: 1,
                  ),
                  itemBuilder: (context, index) =>
                      _buildArticleCard(_articles[index]),
                ),
              ),
            ],
          ),
        ),
      ),

      // ─── FAB ────────────────────────────────────────────────────────────
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Tambah artikel baru
        },
        backgroundColor: Colors.black87,
        shape: const CircleBorder(),
        child: const Icon(Icons.edit, color: Colors.white, size: 22),
      ),
    );
  }

  Widget _buildArticleCard(_ArticleData article) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ─── Author row ──────────────────────────────────────────────
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary.withOpacity(0.15),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/avatar_author.png',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.person,
                      color: AppColors.primary,
                      size: 18,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  article.author,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  // TODO: Opsi artikel
                },
                child: const Icon(Icons.more_horiz,
                    color: AppColors.textSecondary, size: 20),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // ─── Content row ─────────────────────────────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      article.title,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      article.excerpt,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          article.date,
                          style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary),
                        ),
                        const SizedBox(width: 6),
                        const Text('·',
                            style:
                                TextStyle(color: AppColors.textSecondary)),
                        const SizedBox(width: 6),
                        Text(
                          article.readTime,
                          style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 14),

              // Thumbnail
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColors.inputBackground,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    article.imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.image_outlined,
                      color: AppColors.textSecondary,
                      size: 32,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ArticleData {
  final String author;
  final String title;
  final String excerpt;
  final String date;
  final String readTime;
  final String imagePath;

  _ArticleData({
    required this.author,
    required this.title,
    required this.excerpt,
    required this.date,
    required this.readTime,
    required this.imagePath,
  });
}
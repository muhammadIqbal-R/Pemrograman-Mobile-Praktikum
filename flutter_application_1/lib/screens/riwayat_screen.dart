import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'detail_konsultasi_screen.dart';

class RiwayatScreen extends StatefulWidget {
  const RiwayatScreen({super.key});

  @override
  State<RiwayatScreen> createState() => _RiwayatScreenState();
}

class _RiwayatScreenState extends State<RiwayatScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'Tersedia';
  String _selectedKategori = 'Semua';

  final List<_RiwayatData> _riwayatList = [
    _RiwayatData(
      doctorName: 'Dr. Lebron James',
      specialist: 'Spesialis Jantung',
      schedule: '08.30 – 09.00',
      status: 'Selesai',
      imagePath: 'assets/images/doctor_1.png',
    ),
    _RiwayatData(
      doctorName: 'Dr. Tirta',
      specialist: 'Dokter Umum',
      schedule: '08.00 – 12.00',
      status: 'Dalam Proses',
      imagePath: 'assets/images/doctor_2.png',
    ),
    _RiwayatData(
      doctorName: 'Dr. Anisa Putri',
      specialist: 'Spesialis Anak',
      schedule: '13.00 – 14.00',
      status: 'Dibatalkan',
      imagePath: 'assets/images/doctor_3.png',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Selesai':
        return Colors.green;
      case 'Dalam Proses':
        return Colors.blue;
      case 'Dibatalkan':
        return Colors.redAccent;
      default:
        return AppColors.textSecondary;
    }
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

              // ─── Title ──────────────────────────────────────────────
              const Text(
                'Riwayat',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 16),

              // ─── Search Bar ─────────────────────────────────────────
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

              // ─── Filter Row ─────────────────────────────────────────
              Row(
                children: [
                  _buildDropdown(
                    value: _selectedFilter,
                    items: ['Tersedia', 'Semua', 'Terbaru'],
                    onChanged: (val) =>
                        setState(() => _selectedFilter = val!),
                  ),
                  const SizedBox(width: 10),
                  _buildDropdown(
                    value: _selectedKategori,
                    items: ['Semua', 'Selesai', 'Dalam Proses', 'Dibatalkan'],
                    onChanged: (val) =>
                        setState(() => _selectedKategori = val!),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ─── Section title ──────────────────────────────────────
              const Text(
                'Riwayat Konsultasi',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 14),

              // ─── List Riwayat ───────────────────────────────────────
              Expanded(
                child: ListView.separated(
                  itemCount: _riwayatList.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14),
                  itemBuilder: (context, index) =>
                      _buildRiwayatCard(_riwayatList[index]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(20),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isDense: true,
          icon: const Icon(Icons.keyboard_arrow_down,
              size: 18, color: AppColors.textPrimary),
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildRiwayatCard(_RiwayatData data) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ─── Avatar ──────────────────────────────────────────────
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 2.5),
              color: Colors.white,
            ),
            child: ClipOval(
              child: Image.asset(
                data.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.person,
                  color: AppColors.primary,
                  size: 36,
                ),
              ),
            ),
          ),

          const SizedBox(width: 14),

          // ─── Info ────────────────────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.doctorName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  data.specialist,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  data.schedule,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                // Status badge
                Text(
                  data.status,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _statusColor(data.status),
                  ),
                ),
                const SizedBox(height: 10),

                // ─── Button Lihat Detail ────────────────────────────
                SizedBox(
                  height: 36,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailKonsultasiScreen(
                            doctorName: data.doctorName,
                            specialist: data.specialist,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding:
                          const EdgeInsets.symmetric(horizontal: 24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Lihat Detail',
                      style: TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w600),
                    ),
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

class _RiwayatData {
  final String doctorName;
  final String specialist;
  final String schedule;
  final String status;
  final String imagePath;

  _RiwayatData({
    required this.doctorName,
    required this.specialist,
    required this.schedule,
    required this.status,
    required this.imagePath,
  });
}
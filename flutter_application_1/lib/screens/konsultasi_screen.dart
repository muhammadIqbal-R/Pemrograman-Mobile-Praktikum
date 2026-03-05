import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'detail_konsultasi_screen.dart';

class KonsultasiScreen extends StatefulWidget {
  const KonsultasiScreen({super.key});

  @override
  State<KonsultasiScreen> createState() => _KonsultasiScreenState();
}

class _KonsultasiScreenState extends State<KonsultasiScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedAvailability = 'Tersedia Hari Ini';
  String _selectedSpecialist = 'Semua';

  final List<_DoctorData> _doctors = [
    _DoctorData(
      name: 'Dr. Lebron James',
      specialist: 'Spesialis Jantung',
      schedule: '08.00 - 12.00',
      imagePath: 'assets/images/doctor_1.png',
    ),
    _DoctorData(
      name: 'Dr. Tirta',
      specialist: 'Dokter Umum',
      schedule: '08.00 - 12.00',
      imagePath: 'assets/images/doctor_2.png',
    ),
    _DoctorData(
      name: 'Dr. Anisa Putri',
      specialist: 'Spesialis Anak',
      schedule: '13.00 - 17.00',
      imagePath: 'assets/images/doctor_3.png',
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
                'Konsultasi',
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
                    hintText: 'Cari',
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
                  _buildDropdown(
                    value: _selectedAvailability,
                    items: ['Tersedia Hari Ini', 'Semua Jadwal'],
                    onChanged: (val) =>
                        setState(() => _selectedAvailability = val!),
                  ),
                  const SizedBox(width: 10),
                  _buildDropdown(
                    value: _selectedSpecialist,
                    items: ['Semua', 'Spesialis Jantung', 'Dokter Umum', 'Spesialis Anak'],
                    onChanged: (val) =>
                        setState(() => _selectedSpecialist = val!),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // ─── Subtitle ────────────────────────────────────────────
              const Text(
                'Pilih dokter yang ingin anda temui',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 14),

              // ─── Doctor List ─────────────────────────────────────────
              Expanded(
                child: ListView.separated(
                  itemCount: _doctors.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14),
                  itemBuilder: (context, index) =>
                      _buildDoctorCard(_doctors[index]),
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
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

  Widget _buildDoctorCard(_DoctorData doctor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ─── Avatar ────────────────────────────────────────────────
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
                doctor.imagePath,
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

          // ─── Info ──────────────────────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctor.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  doctor.specialist,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  doctor.schedule,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 10),

                // ─── Button Konsultasi ────────────────────────────────
                SizedBox(
                  height: 36,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => DetailKonsultasiScreen(doctorName: doctor.name, specialist: doctor.specialist)));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Konsultasi',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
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

class _DoctorData {
  final String name;
  final String specialist;
  final String schedule;
  final String imagePath;

  _DoctorData({
    required this.name,
    required this.specialist,
    required this.schedule,
    required this.imagePath,
  });
}
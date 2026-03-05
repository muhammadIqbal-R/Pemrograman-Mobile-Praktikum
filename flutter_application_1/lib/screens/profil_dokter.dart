import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'success_screen.dart';

class ProfilDokterScreen extends StatefulWidget {
  final String doctorName;
  final String specialist;
  final String imagePath;

  const ProfilDokterScreen({
    super.key,
    required this.doctorName,
    required this.specialist,
    required this.imagePath,
  });

  @override
  State<ProfilDokterScreen> createState() => _ProfilDokterScreenState();
}

class _ProfilDokterScreenState extends State<ProfilDokterScreen> {
  String? _selectedJadwal;

  final List<String> _jadwalOptions = [
    '08.00 - 09.00 WIB',
    '09.00 - 10.00 WIB',
    '10.00 - 11.00 WIB',
    '13.00 - 14.00 WIB',
    '14.00 - 15.00 WIB',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios,
              color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Profil Dokter',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        titleSpacing: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 16),

            // ─── Foto Dokter ─────────────────────────────────────────
            Container(
              width: 180,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: AppColors.inputBackground,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  widget.imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.person,
                    color: AppColors.primary,
                    size: 80,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ─── Nama Dokter ─────────────────────────────────────────
            Text(
              widget.doctorName,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),

            const SizedBox(height: 10),

            // ─── Rating & Badge ──────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
                const SizedBox(width: 4),
                const Text(
                  '4,8',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(width: 16),
                const Icon(Icons.verified_rounded,
                    color: AppColors.primary, size: 20),
                const SizedBox(width: 4),
                const Text(
                  'Rekomendasi',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ─── Bio ─────────────────────────────────────────────────
            Text(
              'Dokter ${_firstName(widget.doctorName)} adalah dokter muda yang peduli pada edukasi dan layanan kesehatan modern. Ia berkomitmen memberikan konsultasi yang akurat, mudah diakses, dan berbasis bukti medis.',
              textAlign: TextAlign.justify,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textPrimary,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 20),

            // ─── Pengalaman ──────────────────────────────────────────
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.inputBackground,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.work_outline_rounded,
                        size: 16, color: AppColors.textSecondary),
                    SizedBox(width: 6),
                    Text(
                      '6 Tahun',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ─── Info List ───────────────────────────────────────────
            _buildInfoItem(
              icon: Icons.school_outlined,
              title: 'Alumni',
              subtitle: 'Universitas Gajah Mada',
            ),
            const SizedBox(height: 16),
            _buildInfoItem(
              icon: Icons.map_outlined,
              title: 'Praktik di',
              subtitle: 'Rumah Sakit Ngawi Selatan',
            ),
            const SizedBox(height: 16),
            _buildInfoItem(
              icon: Icons.badge_outlined,
              title: 'Nomer STR',
              subtitle: '20300184905202309528',
            ),

            const SizedBox(height: 28),

            // ─── Pilih Jadwal ────────────────────────────────────────
            Align(
              alignment: Alignment.centerLeft,
              child: const Text(
                'Pilih Jadwal',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () => _showJadwalPicker(context),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: _selectedJadwal != null
                        ? AppColors.primary
                        : const Color(0xFFDDE8EA),
                    width: _selectedJadwal != null ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        _selectedJadwal ?? 'Select',
                        style: TextStyle(
                          fontSize: 14,
                          color: _selectedJadwal != null
                              ? AppColors.textPrimary
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const Icon(Icons.calendar_today_outlined,
                        size: 18, color: AppColors.textSecondary),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 28),

            // ─── Tombol Kirim ────────────────────────────────────────
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _selectedJadwal == null
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SuccessScreen(
                              title: 'Berhasil',
                              message: 'Jangan lupa untuk konsultasi sesuai jadwal ya.',
                              onButtonPressed: () {
                                Navigator.popUntil(context, (route) => route.isFirst);
                              },
                            ),
                          ),
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  disabledBackgroundColor:
                      AppColors.primary.withOpacity(0.5),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Kirim',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // ─── Helper: ambil nama pertama dari nama lengkap ───────────────────────
  String _firstName(String fullName) {
    final parts = fullName.replaceAll('Dr.', '').replaceAll('dr.', '').trim().split(' ');
    return parts.isNotEmpty ? parts[0] : fullName;
  }

  // ─── Info row item ──────────────────────────────────────────────────────
  Widget _buildInfoItem({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.inputBackground,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 20, color: AppColors.textPrimary),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ─── Bottom sheet jadwal ────────────────────────────────────────────────
  void _showJadwalPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: AppColors.divider,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Pilih Jadwal',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              ..._jadwalOptions.map((jadwal) => ListTile(
                    title: Text(jadwal),
                    trailing: _selectedJadwal == jadwal
                        ? const Icon(Icons.check_rounded,
                            color: AppColors.primary)
                        : null,
                    onTap: () {
                      setState(() => _selectedJadwal = jadwal);
                      Navigator.pop(ctx);
                    },
                  )),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }
}
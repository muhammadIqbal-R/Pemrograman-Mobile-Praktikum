import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class NotifikasiScreen extends StatefulWidget {
  const NotifikasiScreen({super.key});

  @override
  State<NotifikasiScreen> createState() => _NotifikasiScreenState();
}

class _NotifikasiScreenState extends State<NotifikasiScreen> {
  final List<_NotifData> _notifikasi = [
    _NotifData(
      doctorName: 'Dr. Lebron James',
      message: 'Konsultasi Pada 00:00-02:00.',
    ),
    _NotifData(
      doctorName: 'Dr. Lebron James',
      message: 'Konsultasi Pada 02:00-04:00.',
    ),
    _NotifData(
      doctorName: 'Dr. Lebron James',
      message: 'Minum Obat pada 00:00-02:00. Obatnya diminum mas🙏🙏',
    ),
  ];

  void _dismiss(int index) {
    setState(() => _notifikasi.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios,
              color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notifikasi',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        titleSpacing: 0,
      ),
      body: _notifikasi.isEmpty
          ? _buildEmpty()
          : ListView.separated(
              itemCount: _notifikasi.length,
              separatorBuilder: (_, __) => const Divider(
                color: AppColors.divider,
                height: 1,
                thickness: 1,
              ),
              itemBuilder: (context, index) =>
                  _buildNotifItem(_notifikasi[index], index),
            ),
    );
  }

  Widget _buildNotifItem(_NotifData notif, int index) {
    return Container(
      color: AppColors.background,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ─── Info icon ──────────────────────────────────────────
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(Icons.info_outline_rounded,
                size: 20, color: AppColors.textPrimary),
          ),
          const SizedBox(width: 12),

          // ─── Content ────────────────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notif.doctorName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  notif.message,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textPrimary,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 32,
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: navigasi ke detail konsultasi/chat
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Lihat',
                      style: TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ─── Dismiss button ──────────────────────────────────────
          GestureDetector(
            onTap: () => _dismiss(index),
            child: const Padding(
              padding: EdgeInsets.only(left: 8),
              child: Icon(Icons.close,
                  size: 18, color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.notifications_off_outlined,
              size: 60, color: AppColors.textSecondary),
          SizedBox(height: 14),
          Text(
            'Tidak ada notifikasi',
            style: TextStyle(
              fontSize: 15,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _NotifData {
  final String doctorName;
  final String message;

  _NotifData({required this.doctorName, required this.message});
}
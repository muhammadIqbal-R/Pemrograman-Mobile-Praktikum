import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/primary_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isLoading = false;
  bool _agreeTerms = false;
  bool _agreeProcessing = false;

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onBuatAkun() async {
    if (!_agreeTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap setujui Syarat & Ketentuan terlebih dahulu'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }
    if (!_agreeProcessing) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap setujui pemrosesan data pribadi terlebih dahulu'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);

      // TODO: Implementasi logika registrasi (API call, dsb.)
      await Future.delayed(const Duration(seconds: 2)); // simulasi request

      setState(() => _isLoading = false);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Akun berhasil dibuat!'),
            backgroundColor: AppColors.primary,
          ),
        );
        Navigator.pop(context); // kembali ke login
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Buat Akun',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        titleSpacing: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                // ─── Nama Lengkap ────────────────────────────────────────
                _buildLabel('Nama Lengkap'),
                const SizedBox(height: 8),
                CustomTextField(
                  hintText: '',
                  controller: _namaController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Nama lengkap tidak boleh kosong';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // ─── Email ───────────────────────────────────────────────
                _buildLabel('Email'),
                const SizedBox(height: 8),
                CustomTextField(
                  hintText: '',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email tidak boleh kosong';
                    }
                    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                        .hasMatch(value)) {
                      return 'Format email tidak valid';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // ─── Kata Sandi ──────────────────────────────────────────
                _buildLabel('Kata Sandi'),
                const SizedBox(height: 8),
                CustomTextField(
                  hintText: '',
                  controller: _passwordController,
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Kata sandi tidak boleh kosong';
                    }
                    if (value.length < 8) {
                      return 'Kata sandi minimal 8 karakter';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // ─── Konfirmasi Kata Sandi ───────────────────────────────
                _buildLabel('Konfirmasi Kata Sandi'),
                const SizedBox(height: 8),
                CustomTextField(
                  hintText: '',
                  controller: _confirmPasswordController,
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Konfirmasi kata sandi tidak boleh kosong';
                    }
                    if (value != _passwordController.text) {
                      return 'Kata sandi tidak cocok';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 6),

                // ─── Info minimal karakter ───────────────────────────────
                Row(
                  children: const [
                    Icon(Icons.info_outline, size: 14, color: AppColors.textSecondary),
                    SizedBox(width: 6),
                    Text(
                      'Minimal 8 karakter harus dimasukkan.',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // ─── Checkbox Syarat & Ketentuan ─────────────────────────
                _buildCheckboxItem(
                  value: _agreeTerms,
                  onChanged: (val) => setState(() => _agreeTerms = val ?? false),
                  child: RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 13, color: AppColors.textPrimary),
                      children: [
                        const TextSpan(
                          text: 'Dengan melanjutkan, saya menyatakan telah membaca dan menyetujui ',
                        ),
                        WidgetSpan(
                          child: GestureDetector(
                            onTap: () {
                              // TODO: Buka halaman Syarat & Ketentuan
                            },
                            child: const Text(
                              'Syarat & Ketentuan',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.textLink,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        const TextSpan(text: ' serta '),
                        WidgetSpan(
                          child: GestureDetector(
                            onTap: () {
                              // TODO: Buka halaman Kebijakan Privasi
                            },
                            child: const Text(
                              'Kebijakan Privasi',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.textLink,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        const TextSpan(text: ' aplikasi ini.'),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // ─── Checkbox Pemrosesan Data ────────────────────────────
                _buildCheckboxItem(
                  value: _agreeProcessing,
                  onChanged: (val) => setState(() => _agreeProcessing = val ?? false),
                  child: RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 13, color: AppColors.textPrimary),
                      children: [
                        const TextSpan(
                          text:
                              'Saya menyetujui pemrosesan data pribadi saya untuk layanan konsultasi medis jarak jauh dan bersedia menerima informasi terkait layanan kesehatan sesuai ',
                        ),
                        WidgetSpan(
                          child: GestureDetector(
                            onTap: () {
                              // TODO: Buka halaman Pernyataan Persetujuan
                            },
                            child: const Text(
                              'Pernyataan Persetujuan',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.textLink,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        const TextSpan(text: '.'),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // ─── Tombol Buat Akun ────────────────────────────────────
                PrimaryButton(
                  text: 'Buat Akun',
                  onPressed: _onBuatAkun,
                  isLoading: _isLoading,
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildCheckboxItem({
    required bool value,
    required ValueChanged<bool?> onChanged,
    required Widget child,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 20,
          height: 20,
          child: Checkbox(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            side: const BorderSide(color: AppColors.textSecondary, width: 1.5),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(child: child),
      ],
    );
  }
}
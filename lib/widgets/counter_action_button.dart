import 'package:material_ui/material_ui.dart';

/// Tombol aksi utama untuk operasi Increment (+1) dan Decrement (-1).
class CounterActionButton extends StatelessWidget {
  const CounterActionButton({
    super.key,
    required this.stepLabel,
    required this.actionLabel,
    required this.backgroundColor,
    required this.onPressed,
  });

  /// Label perubahan angka, misalnya "+1" atau "-1".
  final String stepLabel;

  /// Nama aksi tombol, misalnya "Increment" atau "Decrement".
  final String actionLabel;

  /// Warna latar tombol agar Increment dan Decrement mudah dibedakan.
  final Color backgroundColor;

  /// Callback yang dipanggil saat tombol ditekan.
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(76),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            stepLabel,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            actionLabel,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.92),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

/// Komponen badge untuk menampilkan klasifikasi bilangan (GENAP atau GANJIL).
class ClassificationBadge extends StatelessWidget {
  const ClassificationBadge({
    super.key,
    required this.isEven,
    required this.label,
  });

  /// Bernilai true jika angka saat ini genap, false jika ganjil.
  final bool isEven;

  /// Teks status klasifikasi ("GENAP" atau "GANJIL").
  final String label;

  @override
  Widget build(BuildContext context) {
    // Palet warna berbeda agar status GENAP dan GANJIL langsung mudah dikenali.
    final Color backgroundColor = isEven
        ? const Color(0xFFDBEAFE) // Biru muda lembut untuk GENAP
        : const Color(0xFFFEF3C7); // Amber lembut untuk GANJIL

    final Color borderColor = isEven
        ? const Color(0xFF93C5FD)
        : const Color(0xFFFCD34D);

    final Color foregroundColor = isEven
        ? const Color(0xFF1D4ED8) // Biru tua tegas
        : const Color(0xFFB45309); // Amber tua kontras

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: borderColor, width: 1.2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: foregroundColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            key: const Key('classification_text'),
            style: TextStyle(
              color: foregroundColor,
              fontSize: 14,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

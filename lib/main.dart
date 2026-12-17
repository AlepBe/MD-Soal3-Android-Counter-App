import 'package:material_ui/material_ui.dart';

import 'widgets/classification_badge.dart';
import 'widgets/counter_action_button.dart';

void main() {
  runApp(const CounterApp());
}

/// Root widget aplikasi Android Counter App berbasis Material 3.
class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  // Palet warna utama: Navy, Biru, Putih, dan Abu-abu muda.
  static const Color navyColor = Color(0xFF0F172A);
  static const Color primaryBlueColor = Color(0xFF2563EB);
  static const Color backgroundLightColor = Color(0xFFF4F6FA);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Android Counter App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: backgroundLightColor,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryBlueColor,
          primary: primaryBlueColor,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: backgroundLightColor,
          foregroundColor: navyColor,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
        ),
      ),
      home: const CounterHomePage(),
    );
  }
}

/// Halaman utama Counter App yang mengelola state menggunakan setState().
class CounterHomePage extends StatefulWidget {
  const CounterHomePage({super.key});

  @override
  State<CounterHomePage> createState() => _CounterHomePageState();
}

class _CounterHomePageState extends State<CounterHomePage> {
  // Nilai awal counter wajib dimulai dari 0.
  int _counter = 0;

  /// Menambah nilai counter sebanyak 1.
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  /// Mengurangi nilai counter sebanyak 1 (mendukung bilangan negatif).
  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  /// Mengembalikan nilai counter ke 0.
  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  /// Memeriksa apakah bilangan habis dibagi 2.
  /// Menggunakan operasi modulo `_counter % 2 == 0` yang akurat untuk
  /// bilangan positif, nol (0), maupun bilangan negatif (-1, -2, dst.).
  bool get _isEvenNumber => _counter % 2 == 0;

  /// Mengembalikan teks klasifikasi "GENAP" atau "GANJIL" berdasarkan nilai saat ini.
  String get _classificationLabel => _isEvenNumber ? 'GENAP' : 'GANJIL';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: CounterApp.navyColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.tag_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'Counter App',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w700,
                color: CounterApp.navyColor,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: (constraints.maxHeight - 32).clamp(
                    0.0,
                    double.infinity,
                  ),
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Kartu utama penampil nilai counter dan badge klasifikasi.
                        _buildCounterCard(),
                        const SizedBox(height: 28),

                        // Baris tombol aksi utama: Decrement (-1) dan Increment (+1).
                        Row(
                          children: [
                            Expanded(
                              child: CounterActionButton(
                                key: const Key('decrement_button'),
                                stepLabel: '-1',
                                actionLabel: 'Decrement',
                                backgroundColor: CounterApp.navyColor,
                                onPressed: _decrementCounter,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: CounterActionButton(
                                key: const Key('increment_button'),
                                stepLabel: '+1',
                                actionLabel: 'Increment',
                                backgroundColor: CounterApp.primaryBlueColor,
                                onPressed: _incrementCounter,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        // Tombol Reset dengan desain netral.
                        _buildResetButton(),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// Membangun kartu utama dengan label "Current Count", angka dominan, dan badge status.
  Widget _buildCounterCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: const Color(0xFFE2E8F0),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: CounterApp.navyColor.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Current Count',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF64748B),
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 12),

          // Angka counter sebagai elemen visual paling dominan.
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '$_counter',
              key: const Key('counter_value_text'),
              style: const TextStyle(
                fontSize: 88,
                fontWeight: FontWeight.w800,
                color: CounterApp.navyColor,
                height: 1.05,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
          ),
          const SizedBox(height: 22),

          // Badge status GENAP / GANJIL.
          ClassificationBadge(
            isEven: _isEvenNumber,
            label: _classificationLabel,
          ),
          const SizedBox(height: 12),

          // Keterangan ringkas klasifikasi bilangan saat ini.
          Text(
            _isEvenNumber
                ? 'Bilangan habis dibagi 2'
                : 'Bilangan tidak habis dibagi 2',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  /// Membangun tombol Reset bergaya netral untuk mengembalikan nilai ke 0.
  Widget _buildResetButton() {
    return OutlinedButton.icon(
      key: const Key('reset_button'),
      onPressed: _resetCounter,
      icon: const Icon(Icons.refresh_rounded, size: 20),
      label: const Text(
        'Reset',
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
      ),
      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFF334155),
        backgroundColor: Colors.white,
        minimumSize: const Size.fromHeight(54),
        side: const BorderSide(
          color: Color(0xFFCBD5E1),
          width: 1.3,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}

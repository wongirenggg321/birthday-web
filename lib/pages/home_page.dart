import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    // Inisialisasi Animasi Masuk
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1), // Muncul sedikit dari bawah
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutQuart,
    ));

    // Jalankan animasi
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final titleStyle = GoogleFonts.nunito(
      fontSize: 28,
      fontWeight: FontWeight.w900,
      color: const Color(0xFF1A3A7A),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF4F9FF),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SafeArea(
            child: Stack(
              children: [
                // Ikon Musik di Pojok Kanan Atas
                Positioned(
                  top: 20,
                  right: 20,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF1A3A7A), width: 2),
                      color: Colors.white,
                    ),
                    child: const Icon(
                      Icons.music_note_rounded,
                      color: Color(0xFF1A3A7A),
                      size: 24,
                    ),
                  ),
                ),

                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // GIF Asset
                      Image.asset(
                        'assets/images/2.gif',
                        height: 120,
                        gaplessPlayback: true,
                      ),

                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("hi, pretty ", style: titleStyle),
                          const Text("🫶🏼👋🏻", style: TextStyle(fontSize: 24)),
                        ],
                      ),

                      const SizedBox(height: 30),

                      // TOMBOL DENGAN EFEK WAVE (RIPPLE)
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/question');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A3A7A),
                          foregroundColor: Colors.white, // Warna Wave
                          splashFactory: InkRipple.splashFactory, // Efek Wave menyebar
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          "tap disini <3",
                          style: GoogleFonts.nunito(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
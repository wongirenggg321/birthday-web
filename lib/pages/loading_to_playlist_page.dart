import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoadingToPlaylistPage extends StatefulWidget {
  const LoadingToPlaylistPage({super.key});

  @override
  State<LoadingToPlaylistPage> createState() => _LoadingToPlaylistPageState();
}

class _LoadingToPlaylistPageState extends State<LoadingToPlaylistPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _floatingAnimation;

  @override
  void initState() {
    super.initState();

    // 1. Animasi melayang (naik turun) untuk ikon musik
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _floatingAnimation = Tween<double>(begin: 0, end: -15).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // 2. Berpindah ke halaman Playlist setelah 3.5 detik
    Future.delayed(const Duration(milliseconds: 3500), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/playlist');
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Warna biru gelap sesuai gambar contoh
    const blueTheme = Color(0xFF1A3A7A); 

    return Scaffold(
      backgroundColor: const Color(0xFFF4F9FF),
      body: SafeArea(
        child: Stack(
          children: [
            // Ikon musik bulat di pojok kanan atas
            Positioned(
              top: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: blueTheme, width: 2),
                ),
                child: const Icon(Icons.music_note_rounded, color: blueTheme, size: 20),
              ),
            ),

            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // --- AREA IKON MUSIK (MELAYANG) ---
                  AnimatedBuilder(
                    animation: _floatingAnimation,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(0, _floatingAnimation.value),
                        child: Column(
                          children: [
                            // Ikon Not Balok Warna-warni sesuai gambar
                            // Menggunakan Image.network agar warnanya sama persis dengan contoh
                            Image.network(
                              'https://cdn-icons-png.flaticon.com/512/461/461238.png', 
                              height: 140,
                              fit: BoxFit.contain,
                            ),
                            const SizedBox(height: 25),
                            
                            // Teks "our song 🎵" (Warna Biru Gelap & Bold)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "our song",
                                  style: GoogleFonts.nunito(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w900,
                                    color: blueTheme,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text("🎵", style: TextStyle(fontSize: 20)),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 50),

                  // --- TEKS LOADING BERKEDIP ---
                  const BlinkingText(
                    text: "opening our playlist...",
                    color: Color(0xFF5C719E), // Biru yang sedikit lebih soft
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BlinkingText extends StatefulWidget {
  final String text;
  final Color color;
  const BlinkingText({super.key, required this.text, required this.color});

  @override
  State<BlinkingText> createState() => _BlinkingTextState();
}

class _BlinkingTextState extends State<BlinkingText>
    with SingleTickerProviderStateMixin {
  late AnimationController _blinkController;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _blinkController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);

    _opacityAnimation = Tween<double>(begin: 0.3, end: 1.0).animate(_blinkController);
  }

  @override
  void dispose() {
    _blinkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacityAnimation,
      child: Text(
        widget.text,
        style: GoogleFonts.nunito(
          fontSize: 18,
          fontWeight: FontWeight.w700, // Sedikit lebih tipis dari judul
          color: widget.color,
        ),
      ),
    );
  }
}
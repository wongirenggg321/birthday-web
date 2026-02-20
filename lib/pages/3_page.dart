import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FinalPage extends StatefulWidget {
  const FinalPage({super.key});

  @override
  State<FinalPage> createState() => _FinalPageState();
}

class _FinalPageState extends State<FinalPage> {
  bool _startEntrance = false;

  @override
  void initState() {
    super.initState();
    // Animasi masuk dijalankan sekali setelah delay kecil
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        setState(() {
          _startEntrance = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const blueTheme = Color(0xFF1A3A7A);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F9FF),
      body: SafeArea(
        child: Stack(
          children: [
            // Icon Musik tetap di pojok
            Positioned(
              top: 20,
              right: 20,
              child: _buildMusicIcon(blueTheme),
            ),

            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  /// ======================
                  /// GIF + TEXT (DIAM SETELAH 1X JALAN)
                  /// ======================
                  RepaintBoundary(
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 1000),
                      opacity: _startEntrance ? 1 : 0,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 1000),
                        curve: Curves.easeOutCubic,
                        transform: Matrix4.translationValues(
                          0,
                          _startEntrance ? 0 : 50,
                          0,
                        ),
                        child: Column(
                          children: [
                            Image.asset(
                              'assets/images/6.gif',
                              height: 150,
                              gaplessPlayback: true,
                            ),
                            const SizedBox(height: 30),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 40),
                              child: Text(
                                "Happy birthday to my most beautiful, loving, and caring girlfriend 🤍",
                                textAlign: TextAlign.center,
                                style: GoogleFonts.nunito(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                  color: blueTheme,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              "I love youu so muchh juraa!!!",
                              style: GoogleFonts.nunito(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: blueTheme.withOpacity(0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 60),

                  /// ======================
                  /// WAVE BUTTON (IDLE/LOOPING)
                  /// ======================
                  FinalWaveButton(blueTheme: blueTheme),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMusicIcon(Color color) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 2),
      ),
      child: Icon(
        Icons.music_note_rounded,
        color: color,
        size: 20,
      ),
    );
  }
}

class FinalWaveButton extends StatefulWidget {
  final Color blueTheme;
  const FinalWaveButton({super.key, required this.blueTheme});

  @override
  State<FinalWaveButton> createState() => _FinalWaveButtonState();
}

class _FinalWaveButtonState extends State<FinalWaveButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Ukuran tombol diperpanjang sedikit agar teks nyaman
    const double btnWidth = 260;
    const double btnHeight = 60;

    return SizedBox(
      width: btnWidth + 60, // Ruang ekstra untuk wave
      height: btnHeight + 40,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.scale(
                scale: 1 + (_controller.value * 0.3),
                child: Opacity(
                  opacity: 1 - _controller.value,
                  child: Container(
                    width: btnWidth,
                    height: btnHeight,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(35),
                      border: Border.all(
                        color: widget.blueTheme,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          ElevatedButton(
            onPressed: () {
              // Aksi kembali atau selesai
              Navigator.pushNamed(
                context,
                '/transisi',
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: widget.blueTheme,
              foregroundColor: Colors.white,
              elevation: 0,
              minimumSize: const Size(btnWidth, btnHeight),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(35),
                side: const BorderSide(color: Colors.white, width: 2),
              ),
            ),
            child: Text(
              "i have something for you 💌",
              style: GoogleFonts.nunito(
                fontSize: 16,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
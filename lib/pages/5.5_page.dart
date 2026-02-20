import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MemoryPage5 extends StatefulWidget {
  const MemoryPage5({super.key});

  @override
  State<MemoryPage5> createState() => _MemoryPage3State();
}

class _MemoryPage3State extends State<MemoryPage5> {
  bool _startEntrance = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) setState(() => _startEntrance = true);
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
            Positioned(
              top: 20,
              right: 20,
              child: _buildMusicIcon(blueTheme),
            ),

            Center(
              child: Column(
                children: [
                  // Konsisten menggunakan flex 7 agar posisi tetap di bawah
                  const Spacer(flex: 7), 

                  /// ===========================
                  /// FOTO + TEKS (POSISI BAWAH)
                  /// ===========================
                  RepaintBoundary(
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 1000),
                      opacity: _startEntrance ? 1 : 0,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 1000),
                        curve: Curves.easeOutCubic,
                        transform: Matrix4.translationValues(
                          0,
                          _startEntrance ? 0 : 40,
                          0,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // FRAME FOTO (Gambar Ketiga)
                            Container(
                              width: MediaQuery.of(context).size.width * 0.85,
                              height: 250, 
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                image: const DecorationImage(
                                  image: AssetImage('assets/images/jawa5.jpg'),
                                  fit: BoxFit.cover,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: blueTheme.withOpacity(0.15),
                                    blurRadius: 25,
                                    spreadRadius: 2,
                                    offset: const Offset(0, 10),
                                  )
                                ],
                              ),
                            ),
                            const SizedBox(height: 30),
                            
                            // TEKS UTAMA (Besar & Bold)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 40),
                              child: Text(
                                "you deserve the world and i'll always love you",
                                textAlign: TextAlign.center,
                                style: GoogleFonts.nunito(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w900,
                                  color: blueTheme,
                                  height: 1.2,
                                  letterSpacing: -0.5,
                                ),
                              ),
                            ),
                            
                            const SizedBox(height: 15),

                            // TEKS SUB-PESAN (Lebih Kecil)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 45),
                              child: Text(
                                "you never gave up on me and for that im forever grateful, thankful to have girlfriend like you",
                                textAlign: TextAlign.center,
                                style: GoogleFonts.nunito(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: blueTheme.withOpacity(0.8),
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  /// ======================
                  /// TOMBOL "klik ini <3"
                  /// ======================
                  const MemoryWaveButton3(blueTheme: blueTheme),

                  const Spacer(flex: 2), 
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
      child: Icon(Icons.music_note_rounded, color: color, size: 20),
    );
  }
}

class MemoryWaveButton3 extends StatefulWidget {
  final Color blueTheme;
  const MemoryWaveButton3({super.key, required this.blueTheme});

  @override
  State<MemoryWaveButton3> createState() => _MemoryWaveButton3State();
}

class _MemoryWaveButton3State extends State<MemoryWaveButton3>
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
    return SizedBox(
      width: 250,
      height: 100,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Container(
                width: 170 + (40 * _controller.value),
                height: 55 + (20 * _controller.value),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(35),
                  border: Border.all(
                    color: widget.blueTheme.withOpacity(1 - _controller.value),
                    width: 2,
                  ),
                ),
              );
            },
          ),
          SizedBox(
            width: 180,
            height: 60,
            child: ElevatedButton(
              onPressed: () {
                // Sekarang lanjut ke halaman Final Letter
                Navigator.pushNamed(context, '/loading');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.blueTheme,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(35),
                ),
                elevation: 0,
              ),
              child: Text(
                "klik ini <3",
                style: GoogleFonts.nunito(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
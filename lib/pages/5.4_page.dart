import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MemoryPage4 extends StatefulWidget {
  const MemoryPage4({super.key});

  @override
  State<MemoryPage4> createState() => _MemoryPage2State();
}

class _MemoryPage2State extends State<MemoryPage4> {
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
            // Ikon Musik tetap di pojok kanan atas
            Positioned(
              top: 20,
              right: 20,
              child: _buildMusicIcon(blueTheme),
            ),

            Center(
              child: Column(
                children: [
                  // Spacer besar untuk mendorong konten ke bawah layar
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
                            // FRAME FOTO (Sesuai Gambar Baru)
                            Container(
                              width: MediaQuery.of(context).size.width * 0.85,
                              height: 250, // Tinggi disesuaikan agar proporsional dengan gambar landscape
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                image: const DecorationImage(
                                  image: AssetImage('assets/images/jawa4.jpg'),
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
                            const SizedBox(height: 35),
                            
                            // TEKS RATA TENGAH
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 40),
                              child: Text(
                                "I hope we keep creating memories, big and small, together",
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
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 45),

                  /// ======================
                  /// TOMBOL "klik ini <3"
                  /// ======================
                  const MemoryWaveButton2(blueTheme: blueTheme),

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

class MemoryWaveButton2 extends StatefulWidget {
  final Color blueTheme;
  const MemoryWaveButton2({super.key, required this.blueTheme});

  @override
  State<MemoryWaveButton2> createState() => _MemoryWaveButton2State();
}

class _MemoryWaveButton2State extends State<MemoryWaveButton2>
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
                // Lanjut ke page transisi Capoo terakhir
                Navigator.pushNamed(context, '/memory5');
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
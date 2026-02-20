import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TransitionPage extends StatefulWidget {
  const TransitionPage({super.key});

  @override
  State<TransitionPage> createState() => _TransitionPageState();
}

class _TransitionPageState extends State<TransitionPage> {
  bool _startEntrance = false;

  @override
  void initState() {
    super.initState();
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
            Positioned(
              top: 20,
              right: 20,
              child: _buildMusicIcon(blueTheme),
            ),
            Center(
              child: Column(
                children: [
                  // Mendorong konten jauh ke bawah
                  const Spacer(flex: 6), 

                  /// ======================
                  /// GIF + TEXT (DIAM)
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
                          _startEntrance ? 0 : 40,
                          0,
                        ),
                        child: Column(
                          children: [
                            Image.asset(
                              'assets/images/7.gif',
                              height: 150,
                              gaplessPlayback: true,
                            ),
                            const SizedBox(height: 35),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 35),
                              child: Text(
                                "okayy last one, i made something for your birthday, read it slowly okayyy",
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

                  const SizedBox(height: 40),

                  /// ======================
                  /// CIRCLE WAVE BUTTON
                  /// ======================
                  const CircleWaveButton(blueTheme: blueTheme),

                  // Ruang sedikit di bawah agar tidak terlalu mepet navigasi HP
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

class CircleWaveButton extends StatefulWidget {
  final Color blueTheme;
  const CircleWaveButton({super.key, required this.blueTheme});

  @override
  State<CircleWaveButton> createState() => _CircleWaveButtonState();
}

class _CircleWaveButtonState extends State<CircleWaveButton>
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
      width: 120,
      height: 120,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Container(
                width: 65 + (50 * _controller.value),
                height: 65 + (50 * _controller.value),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: widget.blueTheme.withOpacity(1 - _controller.value),
                    width: 2.5,
                  ),
                ),
              );
            },
          ),
          SizedBox(
            width: 70,
            height: 70,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/memory');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.blueTheme,
                foregroundColor: Colors.white,
                shape: const CircleBorder(),
                elevation: 0,
              ),
              child: Text(
                "<3",
                style: GoogleFonts.nunito(
                  fontSize: 15,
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
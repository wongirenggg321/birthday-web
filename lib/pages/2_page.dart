import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BirthdayPage extends StatefulWidget {
  const BirthdayPage({super.key});

  @override
  State<BirthdayPage> createState() => _BirthdayPageState();
}

class _BirthdayPageState extends State<BirthdayPage> {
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
            Positioned(top: 20, right: 20, child: _buildMusicIcon(blueTheme)),

            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  /// ======================
                  /// GIF + TEXT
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
                              'assets/images/5.gif',
                              height: 150,
                              gaplessPlayback: true,
                            ),

                            const SizedBox(height: 30),

                            Text(
                              "Today, this pretty girl turns 22!",

                              style: GoogleFonts.nunito(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: blueTheme,
                              ),
                            ),

                            const SizedBox(height: 10),

                            Text(
                              "happy birthday, my love 🤍",

                              style: GoogleFonts.nunito(
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                color: blueTheme,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 60),

                  /// ======================
                  /// WAVE BUTTON
                  /// ======================
                  WaveButton(blueTheme: blueTheme),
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

/// =======================================
///
/// WAVE BUTTON FINAL (NO LAYOUT SHIFT)
///
/// =======================================

class WaveButton extends StatefulWidget {
  final Color blueTheme;

  const WaveButton({super.key, required this.blueTheme});

  @override
  State<WaveButton> createState() => _WaveButtonState();
}

class _WaveButtonState extends State<WaveButton>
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
      width: 180,
      height: 60,

      child: Stack(
        alignment: Alignment.center,

        children: [
          AnimatedBuilder(
            animation: _controller,

            builder: (context, child) {
              return Transform.scale(
                scale: 1 + (_controller.value * 0.4),

                child: Opacity(
                  opacity: 1 - _controller.value,

                  child: Container(
                    width: 180,
                    height: 60,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(35),

                      border: Border.all(color: widget.blueTheme, width: 2),
                    ),
                  ),
                ),
              );
            },
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/final');
            },

            style: ElevatedButton.styleFrom(
              backgroundColor: widget.blueTheme,

              foregroundColor: Colors.white,

              elevation: 0,

              minimumSize: const Size(180, 60),

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(35),

                side: const BorderSide(color: Colors.white, width: 2),
              ),
            ),

            child: Text(
              "open it <3",

              style: GoogleFonts.nunito(
                fontSize: 18,

                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BirthdayLetterPage extends StatefulWidget {
  const BirthdayLetterPage({super.key});

  @override
  State<BirthdayLetterPage> createState() => _BirthdayLetterPageState();
}

class _BirthdayLetterPageState extends State<BirthdayLetterPage>
    with SingleTickerProviderStateMixin {
  // Variabel untuk Typing Animation
  final String fullText =
      "Happy birthday, my love 🤍🤍\n\n"
      "On your special day. I just want to remind you how  grateful I am to have you in my life. Thank you for being the amazing person you are—kind, loving, and always making everything feel a little warmer just by being around.\n\n"
      "I hope this new year of your life brings you happiness, peace, and all the good things you've been wishing for. May every step you take feel lighter, and may you always be surrounded by love and people who truly care about you. You deserve so much more than you realize\n\n"
      "I'm thankful I get to celebrate you, today and hopefully many days after this. I look forward to creating more memories with you, growing together, and loving you in all the simple ways that matter most. Happy birthday.";
  
  String displayedText = "";
  int currentIndex = 0;
  Timer? typingTimer;

  // Variabel untuk Falling Animation
  late AnimationController _particleController;
  final List<Particle> particles = List.generate(25, (index) => Particle());

  @override
  void initState() {
    super.initState();
    startTyping();
    
    // Inisialisasi controller untuk animasi berjatuhan tanpa henti
    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  void startTyping() {
    typingTimer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (currentIndex < fullText.length) {
        setState(() {
          displayedText += fullText[currentIndex];
          currentIndex++;
        });
      } else {
        typingTimer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    typingTimer?.cancel();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF1A3A7A);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F9FF),
      body: Stack(
        children: [
          // --- LAYER 1: ANIMASI BERJATUHAN ---
          AnimatedBuilder(
            animation: _particleController,
            builder: (context, child) {
              return Stack(
                children: particles.map((p) {
                  p.update();
                  return Positioned(
                    top: p.y,
                    left: p.x,
                    child: Transform.rotate(
                      angle: p.rotation,
                      child: Text(
                        p.type == 0 ? "💙" : "💫", // Love dan Bintang
                        style: TextStyle(fontSize: p.size),
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),

          // --- LAYER 2: KONTEN TEKS ---
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  // Tombol Musik Pojok Kanan
                  Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: primaryBlue, width: 2),
                      ),
                      child: const Icon(Icons.music_note_rounded, color: primaryBlue, size: 20),
                    ),
                  ),
                  const SizedBox(height: 40),
                  
                  // Judul
                  Text(
                    "Happy birthday, my love 🤍🤍",
                    style: GoogleFonts.nunito(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Kotak Surat dengan Garis Biru di Samping
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.only(left: 20),
                      decoration: const BoxDecoration(
                        border: Border(
                          left: BorderSide(color: primaryBlue, width: 3),
                        ),
                      ),
                      child: SingleChildScrollView(
                        child: Text(
                          displayedText,
                          style: GoogleFonts.nunito(
                            fontSize: 17,
                            height: 1.6,
                            fontWeight: FontWeight.w600,
                            color: primaryBlue.withOpacity(0.8),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- LOGIKA PARTIKEL BERJATUHAN ---
class Particle {
  double x = 0;
  double y = 0;
  double speed = 0;
  double size = 0;
  double rotation = 0;
  int type = 0; // 0 untuk Love, 1 untuk Bintang

  Particle() {
    reset();
    // Inisialisasi posisi acak di awal agar tidak muncul barengan dari atas
    y = Random().nextDouble() * 800;
  }

  void reset() {
    x = Random().nextDouble() * 400; // Lebar layar perkiraan
    y = -50; // Mulai dari atas layar
    speed = 2 + Random().nextDouble() * 3;
    size = 15 + Random().nextDouble() * 15;
    rotation = Random().nextDouble() * pi;
    type = Random().nextInt(2);
  }

  void update() {
    y += speed;
    rotation += 0.02;
    // Jika sudah lewat bawah layar, reset ke atas
    if (y > 900) {
      reset();
    }
  }
}
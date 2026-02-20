import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:audioplayers/audioplayers.dart';
import '../main.dart';

class PasscodePage extends StatefulWidget {
  const PasscodePage({super.key});

  @override
  State<PasscodePage> createState() => _PasscodePageState();
}

class _PasscodePageState extends State<PasscodePage> with TickerProviderStateMixin {
  final String correctPin = "210221"; 
  String enteredPin = "";
  bool isWrong = false;
  bool isAudioUnlocked = false; // Cek apakah audio sudah "bangun"

  // Animasi (Tetap seperti kode kamu sebelumnya)
  late AnimationController _entranceController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..forward();
    _fadeAnimation = CurvedAnimation(parent: _entranceController, curve: Curves.easeIn);
  }

  void _onNumberPress(String number) async {
    // TRIK MASTER WEB: "Bangunkan" Audio Context pada klik pertama
    if (!isAudioUnlocked) {
      try {
        // Putar musik dengan volume 0 agar browser memberi izin
        await globalAudioPlayer.setVolume(0);
        await globalAudioPlayer.play(AssetSource('audios/audio.mp3'));
        isAudioUnlocked = true;
      } catch (e) {
        print("Membangunkan audio gagal: $e");
      }
    }

    if (enteredPin.length < 6) {
      setState(() {
        isWrong = false;
        enteredPin += number;
      });
    }

    if (enteredPin.length == 6) {
      if (enteredPin == correctPin) {
        // PIN BENAR: Naikkan volume dan lanjut ke Home
        await globalAudioPlayer.setVolume(1.0); // Sekarang musik terdengar!
        
        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) Navigator.pushReplacementNamed(context, '/home');
        });
      } else {
        setState(() => isWrong = true);
        Future.delayed(const Duration(milliseconds: 600), () {
          if (mounted) setState(() { enteredPin = ""; isWrong = false; });
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F9FF),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/1.gif', height: 150),
              const SizedBox(height: 20),
              Text('Hi love, ayo tebak passwordnya!', 
                style: GoogleFonts.nunito(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A3A7A))),
              const SizedBox(height: 30),
              
              // Indikator PIN
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(6, (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  width: 14, height: 14,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: index < enteredPin.length 
                        ? (isWrong ? Colors.red : const Color(0xFF1A3A7A)) 
                        : Colors.grey[300],
                  ),
                )),
              ),
              const SizedBox(height: 40),
              _buildNumpad(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNumpad() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      constraints: const BoxConstraints(maxWidth: 400),
      child: GridView.count(
        shrinkWrap: true,
        crossAxisCount: 3,
        mainAxisSpacing: 15, crossAxisSpacing: 15,
        childAspectRatio: 1.4,
        children: [
          for (var i = 1; i <= 9; i++) _numBtn(i.toString()),
          const SizedBox.shrink(),
          _numBtn("0"),
          IconButton(
            onPressed: () {
              if (enteredPin.isNotEmpty) {
                setState(() => enteredPin = enteredPin.substring(0, enteredPin.length - 1));
              }
            },
            icon: const Icon(Icons.backspace_outlined, size: 28),
          ),
        ],
      ),
    );
  }

  Widget _numBtn(String label) {
    return ElevatedButton(
      onPressed: () => _onNumberPress(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1A3A7A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      child: Text(label, style: GoogleFonts.nunito(fontSize: 24, fontWeight: FontWeight.bold)),
    );
  }
}
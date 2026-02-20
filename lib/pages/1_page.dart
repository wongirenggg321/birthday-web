import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionPage extends StatefulWidget {
  const QuestionPage({super.key});

  @override
  State<QuestionPage> createState() => _QuestionPageState();
}

class _QuestionPageState extends State<QuestionPage> {
  @override
  Widget build(BuildContext context) {
    final titleStyle = GoogleFonts.nunito(
      fontSize: 22,
      fontWeight: FontWeight.w900,
      color: const Color(0xFF1A3A7A),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF4F9FF),
      body: SafeArea(
        child: Stack(
          children: [
            // Ikon Musik di Pojok Kanan Atas
            Positioned(
              top: 20,
              right: 20,
              child: _buildMusicIcon(),
            ),

            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Karakter Capoo dengan Lightstick
                  Image.asset(
                      'assets/images/3.gif',
                      height: 150,
                    ),
                  
                  const SizedBox(height: 30),

                  // Teks Pertanyaan
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      "are you readyy to open thisss?",
                      textAlign: TextAlign.center,
                      style: titleStyle,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Row Tombol: Yess & Noo
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Tombol Yess
                      _buildDecisionButton(
                        label: "yess",
                        isPrimary: true,
                        onPressed: () {
                          // Ganti ke route playlist kamu
                          Navigator.pushNamed(context, '/birthday'); 
                        },
                      ),
                      
                      const SizedBox(width: 15),

                      // Tombol Noo
                      _buildDecisionButton(
                        label: "noo",
                        isPrimary: false,
                        onPressed: () => _showNoPopUp(context),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi untuk menampilkan Pop-up saat klik NO
  void _showNoPopUp(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false, // User harus klik tombol di dalam dialog
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            padding: const EdgeInsets.all(20),
            constraints: const BoxConstraints(maxWidth: 300),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // GIF Capoo Sedih
                Image.asset(
                      'assets/images/4.gif',
                      height: 150,
                    ),
                const SizedBox(height: 20),
                Text(
                  "ihhh kok noo sih? 🥺",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.nunito(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1A3A7A),
                  ),
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    "Kembaliii",
                    style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w800,
                      color: Colors.pinkAccent,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMusicIcon() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF1A3A7A), width: 2),
        color: Colors.white,
      ),
      child: const Icon(Icons.music_note_rounded, color: Color(0xFF1A3A7A), size: 22),
    );
  }

  Widget _buildDecisionButton({
    required String label, 
    required bool isPrimary, 
    required VoidCallback onPressed
  }) {
    return Container(
      width: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary ? const Color(0xFF1A3A7A) : Colors.white,
          foregroundColor: isPrimary ? Colors.white : const Color(0xFF1A3A7A),
          elevation: 0,
          side: isPrimary ? BorderSide.none : const BorderSide(color: Color(0xFF1A3A7A), width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
        child: Text(
          label,
          style: GoogleFonts.nunito(fontWeight: FontWeight.w800, fontSize: 16),
        ),
      ),
    );
  }
}
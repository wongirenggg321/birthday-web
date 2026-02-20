import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:audioplayers/audioplayers.dart'; // Import audioplayers

// Import semua halaman kamu
import 'package:birthday_app/pages/1_page.dart';
import 'package:birthday_app/pages/2_page.dart';
import 'package:birthday_app/pages/3_page.dart';
import 'package:birthday_app/pages/4_page.dart';
import 'package:birthday_app/pages/5.2_page.dart';
import 'package:birthday_app/pages/5.3_page.dart';
import 'package:birthday_app/pages/5.4_page.dart';
import 'package:birthday_app/pages/5.5_page.dart';
import 'package:birthday_app/pages/5_page.dart';
import 'package:birthday_app/pages/birthday_letter.dart';
import 'package:birthday_app/pages/loading_to_playlist_page.dart';
import 'package:birthday_app/pages/playlist_page_api.dart';
import 'pages/passcode_page.dart';
import 'pages/home_page.dart';

// GLOBAL AUDIO PLAYER - Didefinisikan di luar agar tidak mati saat pindah page
final AudioPlayer globalAudioPlayer = AudioPlayer();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Hanya setting dasar
  await globalAudioPlayer.setReleaseMode(ReleaseMode.loop);
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'For My Love',
      theme: ThemeData(
        useMaterial3: true,
        textTheme: GoogleFonts.plusJakartaSansTextTheme(),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const PasscodePage(),
        '/home': (context) => const HomePage(),
        '/question': (context) => const QuestionPage(),
        '/birthday': (context) => const BirthdayPage(),
        '/final': (context) => const FinalPage(),
        '/transisi': (context) => const TransitionPage(),
        '/memory': (context) => const MemoryPage(),
        '/memory2': (context) => const MemoryPage2(),
        '/memory3': (context) => const MemoryPage3(),
        '/memory4': (context) => const MemoryPage4(),
        '/memory5': (context) => const MemoryPage5(),
        '/loading': (context) => const LoadingToPlaylistPage(),
        '/playlist': (context) => const PlaylistPageAPI(),
        '/letter': (context) => const BirthdayLetterPage(),
      },
    );
  }
}
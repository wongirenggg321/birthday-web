import 'package:birthday_app/pages/services/spotify_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PlaylistPageAPI extends StatefulWidget {
  const PlaylistPageAPI({super.key});

  @override
  State<PlaylistPageAPI> createState() => _PlaylistPageAPIState();
}

class _PlaylistPageAPIState extends State<PlaylistPageAPI> with SingleTickerProviderStateMixin {
  final SpotifyService _spotifyService = SpotifyService();
  Map<String, dynamic>? playlistData;
  bool isLoading = true;

  // PERBAIKAN: Gunakan nullable (?) untuk menghindari LateInitializationError
  AnimationController? _entranceController;
  Animation<double>? _fadeAnimation;

  @override
  void initState() {
    super.initState();
    
    _entranceController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _entranceController!, 
      curve: Curves.easeIn
    );

    _loadData();
  }

  void _loadData() async {
    final data = await _spotifyService.getPlaylist("dummy_id");
    
    if (mounted) {
      setState(() {
        playlistData = data;
        isLoading = false;
      });
      _entranceController?.forward();
    }
  }

  @override
  void dispose() {
    _entranceController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const blueTheme = Color(0xFF1A3A7A);
    const playerBgColor = Color(0xFF5D424A);

    if (isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFFF4F9FF),
        body: Center(child: CircularProgressIndicator(color: blueTheme)),
      );
    }

    // PERBAIKAN: Gunakan null-aware operators agar tidak TypeError
    final tracks = playlistData?['tracks']?['items'] as List? ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F9FF),
      body: _fadeAnimation == null 
        ? const SizedBox() 
        : FadeTransition(
            opacity: _fadeAnimation!,
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // --- KOTAK PLAYER ---
                      Container(
                        width: MediaQuery.of(context).size.width * 0.9,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: playerBgColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.network(
                                    playlistData!['images'][0]['url'], 
                                    width: 80, height: 80, fit: BoxFit.cover
                                  ),
                                ),
                                const SizedBox(width: 15),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(playlistData!['name'], 
                                        style: GoogleFonts.nunito(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                                      Text(playlistData!['owner']['display_name'], 
                                        style: const TextStyle(color: Colors.white70, fontSize: 13)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const Divider(color: Colors.white24, height: 30),
                            // List Lagu
                            for (var item in tracks)
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: const Icon(Icons.music_note, color: Colors.white54),
                                title: Text(item['track']['name'], 
                                  style: const TextStyle(color: Colors.white, fontSize: 14)),
                                subtitle: Text(item['track']['artists'][0]['name'], 
                                  style: const TextStyle(color: Colors.white60, fontSize: 12)),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                      ElevatedButton(
                        onPressed: () => Navigator.pushNamed(context, '/letter'),
                        style: ElevatedButton.styleFrom(backgroundColor: blueTheme),
                        child: const Text("Buka Surat 💌", style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
    );
  }
}
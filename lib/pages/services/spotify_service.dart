import 'dart:async';

class SpotifyService {
  // Fungsi ini sekarang tidak butuh internet/API Key, jadi pasti berhasil
  Future<Map<String, dynamic>?> getPlaylist(String playlistId) async {
    // Simulasi loading 1 detik
    await Future.delayed(const Duration(seconds: 1));

    return {
      'name': 'Special Birthday Playlist 🤍',
      'owner': {'display_name': 'For My Love'},
      'images': [
        {
          'url': 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=500' // Cover Album
        }
      ],
      'tracks': {
        'items': [
          {
            'track': {
              'name': 'Perfect',
              'artists': [{'name': 'Ed Sheeran'}],
              'duration_ms': 263000,
            }
          },
          {
            'track': {
              'name': 'Double Take',
              'artists': [{'name': 'dhruv'}],
              'duration_ms': 171000,
            }
          },
          {
            'track': {
              'name': 'Line Without a Hook',
              'artists': [{'name': 'Ricky Montgomery'}],
              'duration_ms': 249000,
            }
          },
        ]
      }
    };
  }
}
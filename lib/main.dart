import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  final List<Map<String, String>> songs = [
    {'title': 'Pusong Bato', 'artist': 'Patrick Benablo'},
    {'title': 'Always', 'artist': 'Kyle Elle'},
    {'title': 'Ere', 'artist': 'Jessher Tan'},
    {'title': 'Dating Tayo', 'artist': 'Kyle Elle'},
  ];

// Function that shows a SnackBar when a song is tapped
  void showSongSelected(BuildContext context, String title, String artist) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('You selected $title by $artist.'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

// Function that shows a SnackBar when the Play button is pressed
  void playSong(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Now playing $title!'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Music Playlist App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.greenAccent,
      ),
      home: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            '🎧 Pabigatin SSongs',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
          ),
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1DB954), Color(0xFF121212)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: ListView.builder(
            padding: const EdgeInsets.only(top: 100, bottom: 20),
            itemCount: songs.length,
            itemBuilder: (context, index) {
              final song = songs[index];
              return SongItem(
                title: song['title']!,
                artist: song['artist']!,
                onPlay: (context) => playSong(context, song['title']!),
                onSelect: (context) =>
                    showSongSelected(context, song['title']!, song['artist']!),
              );
            },
          ),
        ),
      ),
    );
  }
}

//custom widget for song item

class SongItem extends StatelessWidget {
  final String title;
  final String artist;
  final Function(BuildContext) onPlay;
  final Function(BuildContext) onSelect;

  const SongItem({
    super.key,
    required this.title,
    required this.artist,
    required this.onPlay,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.black54,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: Colors.greenAccent,
          child: const Icon(Icons.music_note, size: 30, color: Colors.black),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        subtitle: Text(
          artist,
          style: TextStyle(color: Colors.grey[400]),
        ),
        trailing: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.greenAccent,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          icon: const Icon(Icons.play_arrow),
          label: const Text('Play'),
          onPressed: () => onPlay(context),
        ),
        onTap: () => onSelect(context),
      ),
    );
  }
}

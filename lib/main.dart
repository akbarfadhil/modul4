import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF1E1E1E),
      ),
      home: const MusicPlayerPage(),
    );
  }
}

class MusicPlayerPage extends StatefulWidget {
  const MusicPlayerPage({super.key});

  @override
  State<MusicPlayerPage> createState() => _MusicPlayerPageState();
}

class _MusicPlayerPageState extends State<MusicPlayerPage> {
  bool isPlaying = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Center(
        child: Text(
          'Pemutar Musik',
          style: TextStyle(fontSize: 18),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        onPressed: () => setState(() => isPlaying = !isPlaying),
        child: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
      ),

      bottomNavigationBar: BottomAppBar(
        color: const Color(0xFF2B2B2B),
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: SizedBox(
          height: 62,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.shuffle),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.skip_previous),
              ),
              const Spacer(), // ruang untuk FAB
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.skip_next),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.repeat),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

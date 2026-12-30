import 'package:flutter/material.dart';

void main() {
  runApp(const CutFlowApp());
}

class CutFlowApp extends StatelessWidget {
  const CutFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CutFlow',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0E1015),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF38BDF8),
          secondary: Color(0xFF22C55E),
        ),
      ),
      home: const EditorHomeScreen(),
    );
  }
}

class EditorHomeScreen extends StatefulWidget {
  const EditorHomeScreen({super.key});

  @override
  State<EditorHomeScreen> createState() => _EditorHomeScreenState();
}

class _EditorHomeScreenState extends State<EditorHomeScreen> {
  bool isPlaying = false;
  double playhead = 0.25;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CutFlow'),
        actions: [
          TextButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Export pipeline ready (Watermark-free)'),
                ),
              );
            },
            icon: const Icon(Icons.file_upload_outlined),
            label: const Text('Export'),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 5,
            child: Container(
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white12),
              ),
              child: const Center(
                child: Text(
                  'Preview Monitor\nNo Watermark',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white54, fontSize: 16),
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                iconSize: 34,
                onPressed: () => setState(() => isPlaying = !isPlaying),
                icon: Icon(isPlaying ? Icons.pause_circle : Icons.play_circle),
              ),
            ],
          ),
          Expanded(
            flex: 4,
            child: Container(
              color: const Color(0xFF161922),
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Timeline Tracks',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  _trackTile('Video', const Color(0xFF2563EB)),
                  _trackTile('Overlay', const Color(0xFF7C3AED)),
                  _trackTile('Audio', const Color(0xFF059669)),
                  Slider(
                    value: playhead,
                    onChanged: (v) => setState(() => playhead = v),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _trackTile(String label, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      height: 36,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color),
      ),
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Text(label, style: const TextStyle(fontSize: 12)),
    );
  }
}

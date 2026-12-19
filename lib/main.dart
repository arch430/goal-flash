import 'package:flutter/material.dart';
import 'package:video_player/.dart';

void main() => runApp(const GoalFlashApp());video_player

class GoalFlashApp extends StatefulWidget {
  const GoalFlashApp({super.key});
  @override
  State<GoalFlashApp> createState() => _GoalFlashAppState();
}

class _GoalFlashAppState extends State<GoalFlashApp> {
  bool english = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GOAL FLASH',
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF20D68A),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF090F14),
        useMaterial3: true,
      ),
      home: HomePage(
        english: english,
        onLanguageChanged: (value) => setState(() => english = value),
      ),
    );
  }
}

class GoalClip {
  final String league;
  final String home;
  final String away;
  final String scorer;
  final String minute;
  final String score;
  final String videoUrl;

  const GoalClip({
    required this.league,
    required this.home,
    required this.away,
    required this.scorer,
    required this.minute,
    required this.score,
    this.videoUrl = '',
  });
}

class HomePage extends StatefulWidget {
  final bool english;
  final ValueChanged<bool> onLanguageChanged;
  const HomePage({
    super.key,
    required this.english,
    required this.onLanguageChanged,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedLeague = 'All';
  final clips = const <GoalClip>[
    GoalClip(league: 'LaLiga', home: 'Real Madrid', away: 'Barcelona',
      scorer: 'Goal clip example', minute: '—', score: '—'),
    GoalClip(league: 'Premier League', home: 'Arsenal', away: 'Liverpool',
      scorer: 'Goal clip example', minute: '—', score: '—'),
    GoalClip(league: 'Serie A', home: 'Inter', away: 'Milan',
      scorer: 'Goal clip example', minute: '—', score: '—'),
    GoalClip(league: 'Bundesliga', home: 'Bayern Munich', away: 'Dortmund',
      scorer: 'Goal clip example', minute: '—', score: '—'),
    GoalClip(league: 'Ligue 1', home: 'PSG', away: 'Marseille',
      scorer: 'Goal clip example', minute: '—', score: '—'),
  ];

  String t(String ar, String en) => widget.english ? en : ar;

  @override
  Widget build(BuildContext context) {
    final leagues = ['All', 'LaLiga', 'Premier League', 'Serie A', 'Bundesliga', 'Ligue 1'];
    final visible = selectedLeague == 'All'
        ? clips
        : clips.where((c) => c.league == selectedLeague).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('GOAL FLASH', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2)),
        actions: [
          TextButton(
            onPressed: () => widget.onLanguageChanged(!widget.english),
            child: Text(widget.english ? 'العربية' : 'EN', style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF123D32), Color(0xFF10202A)]),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFF1E7454)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t('كل الأهداف في مكان واحد', 'Every goal in one place'),
                    style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(t('لقطات الأهداف — بدون بث مباشر للمباريات', 'Goal highlights — no live match streams'),
                    style: TextStyle(color: Colors.white.withOpacity(.75))),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(t('الدوريات', 'LEAGUES'),
                style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 42,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: leagues.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final league = leagues[index];
                final selected = selectedLeague == league;
                return ChoiceChip(
                  label: Text(league == 'All' ? t('الكل', 'All') : league),
                  selected: selected,
                  onSelected: (_) => setState(() => selectedLeague = league),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(t('أحدث لقطات الأهداف', 'LATEST GOAL CLIPS'),
                    style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: .5)),
                const Spacer(),
                const Icon(Icons.bolt, color: Color(0xFF20D68A), size: 19),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
              itemCount: visible.length,
              itemBuilder: (context, index) {
                final clip = visible[index];
                return ClipCard(clip: clip, english: widget.english);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ClipCard extends StatelessWidget {
  final GoalClip clip;
  final bool english;
  const ClipCard({super.key, required this.clip, required this.english});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF121D25),
      margin: const EdgeInsets.only(bottom: 13),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              if (clip.videoUrl.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(english
                    ? 'This is a demo item. An authorized video source will be connected next.'
                    : 'هذا مثال تجريبي. سنربط مصدر فيديو مرخّص في الخطوة التالية.')),
                );
              } else {
                Navigator.push(context, MaterialPageRoute(
                  builder: (_) => VideoPage(url: clip.videoUrl, english: english),
                ));
              }
            },
            child: Container(
              height: 178,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1A3430), Color(0xFF17212B)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(Icons.sports_soccer, size: 65, color: Color(0xFF4A806E)),
                  Container(
                    padding: const EdgeInsets.all(13),
                    decoration: const BoxDecoration(color: Color(0xCC07110E), shape: BoxShape.circle),
                    child: const Icon(Icons.play_arrow, size: 34, color: Colors.white),
                  ),
                  Positioned(
                    left: 12, bottom: 10,
                    child: Text(clip.league, style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  Positioned(
                    right: 12, bottom: 10,
                    child: Text(english ? 'VIDEO CLIP' : 'لقطة هدف',
                      style: const TextStyle(color: Color(0xFF65E6AC), fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${clip.home}  •  ${clip.score}  •  ${clip.away}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text('${english ? 'Scorer' : 'مسجل الهدف'}: ${clip.scorer}   •   ${english ? 'Minute' : 'الدقيقة'}: ${clip.minute}',
                    style: TextStyle(color: Colors.white.withOpacity(.65), fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class VideoPage extends StatefulWidget {
  final String url;
  final bool english;
  const VideoPage({super.key, required this.url, required this.english});
  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  late final VideoPlayerController controller;
  bool failed = false;

  @override
  void initState() {
    super.initState();
    controller = VideoPlayerController.networkUrl(Uri.parse(widget.url))
      ..initialize().then((_) {
        if (mounted) setState(() {});
      }).catchError((_) {
        if (mounted) setState(() => failed = true);
      });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.english ? 'Goal clip' : 'لقطة الهدف')),
      body: Center(
        child: failed
          ? Text(widget.english ? 'Video could not be loaded.' : 'تعذر تحميل الفيديو.')
          : controller.value.isInitialized
            ? AspectRatio(
                aspectRatio: controller.value.aspectRatio,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    VideoPlayer(controller),
                    VideoProgressIndicator(controller, allowScrubbing: true),
                    Center(
                      child: IconButton(
                        iconSize: 58,
                        onPressed: () => setState(() {
                          controller.value.isPlaying ? controller.pause() : controller.play();
                        }),
                        icon: Icon(controller.value.isPlaying ? Icons.pause_circle : Icons.play_circle),
                      ),
                    ),
                  ],
                ),
              )
            : const CircularProgressIndicator(),
      ),
    );
  }
}

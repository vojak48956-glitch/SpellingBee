import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const SpellingBeeApp());

const beeYellow = Color(0xFFFFD84D);
const deepBackground = Color(0xFF101322);
const panelColor = Color(0xFF1B2035);
const cyan = Color(0xFF53D8E8);

class SpellingBeeApp extends StatelessWidget {
  const SpellingBeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spelling Bee',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: deepBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: beeYellow,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF252B43),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 104,
                    height: 104,
                    decoration: BoxDecoration(
                      color: beeYellow,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: beeYellow.withOpacity(.22),
                          blurRadius: 35,
                          spreadRadius: 2,
                        )
                      ],
                    ),
                    child: const Icon(Icons.bug_report_rounded,
                        color: deepBackground, size: 66),
                  ),
                  const SizedBox(height: 22),
                  const Text('SPELLING BEE',
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                      )),
                  const SizedBox(height: 8),
                  const Text('Spell fast. Stay in the game.',
                      style: TextStyle(color: Colors.white70, fontSize: 16)),
                  const SizedBox(height: 42),
                  _MenuButton(
                    title: 'LOCAL GAME',
                    subtitle: 'Pass one phone between players',
                    icon: Icons.people_alt_rounded,
                    color: beeYellow,
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const SetupScreen())),
                  ),
                  const SizedBox(height: 14),
                  _MenuButton(
                    title: 'ONLINE GAME',
                    subtitle: 'Create a room or join with a code',
                    icon: Icons.wifi_rounded,
                    color: cyan,
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const OnlineScreen())),
                  ),
                  const SizedBox(height: 14),
                  _MenuButton(
                    title: 'HOW TO PLAY',
                    subtitle: 'Rules and scoring',
                    icon: Icons.menu_book_rounded,
                    color: Colors.white,
                    onTap: () => showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('How to play'),
                        content: const Text(
                          'Players take turns spelling a word before the timer runs out. '
                          'A wrong answer or timeout eliminates that player. '
                          'Correct answers earn points, with a speed bonus for faster typing. '
                          'The last player remaining wins.',
                        ),
                        actions: [TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('GOT IT'),
                        )],
                      ),
                    ),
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

class _MenuButton extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _MenuButton({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: panelColor,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: color.withOpacity(.13),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyle(
                      color: color, fontWeight: FontWeight.w900, fontSize: 16,
                    )),
                    const SizedBox(height: 4),
                    Text(subtitle, style: const TextStyle(
                      color: Colors.white60, fontSize: 12,
                    )),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: Colors.white54),
            ],
          ),
        ),
      ),
    );
  }
}

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});
  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final names = <TextEditingController>[TextEditingController(text: 'Player 1'), TextEditingController(text: 'Player 2')];
  int seconds = 15;

  @override
  void dispose() {
    for (final c in names) { c.dispose(); }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LOCAL GAME')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text('PLAYERS', style: TextStyle(
              color: beeYellow, fontWeight: FontWeight.w900, letterSpacing: 1.2,
            )),
            const SizedBox(height: 12),
            ...List.generate(names.length, (i) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFF303852),
                  child: Text('${i + 1}'),
                ),
                const SizedBox(width: 10),
                Expanded(child: TextField(
                  controller: names[i],
                  maxLength: 16,
                  decoration: InputDecoration(
                    hintText: 'Player ${i + 1}',
                    counterText: '',
                  ),
                )),
                if (names.length > 2)
                  IconButton(
                    onPressed: () => setState(() {
                      names.removeAt(i);
                    }),
                    icon: const Icon(Icons.close, color: Colors.redAccent),
                  ),
              ]),
            )),
            if (names.length < 10)
              OutlinedButton.icon(
                onPressed: () => setState(() =>
                  names.add(TextEditingController(text: 'Player ${names.length + 1}'))),
                icon: const Icon(Icons.add),
                label: const Text('ADD PLAYER'),
              ),
            const SizedBox(height: 28),
            const Text('ROUND TIMER', style: TextStyle(
              color: beeYellow, fontWeight: FontWeight.w900, letterSpacing: 1.2,
            )),
            const SizedBox(height: 8),
            Wrap(spacing: 10, children: [10, 15, 20, 30].map((s) =>
              ChoiceChip(
                label: Text('$s seconds'),
                selected: seconds == s,
                onSelected: (_) => setState(() => seconds = s),
              )).toList()),
            const SizedBox(height: 30),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: beeYellow,
                foregroundColor: deepBackground,
                padding: const EdgeInsets.symmetric(vertical: 17),
              ),
              onPressed: () {
                final cleaned = names.map((c) => c.text.trim())
                    .where((n) => n.isNotEmpty).toList();
                if (cleaned.length < 2) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Add at least 2 players.')));
                  return;
                }
                Navigator.push(context, MaterialPageRoute(
                  builder: (_) => GameScreen(playerNames: cleaned, seconds: seconds),
                ));
              },
              child: const Text('START GAME', style: TextStyle(
                fontWeight: FontWeight.w900, letterSpacing: 1,
              )),
            ),
          ],
        ),
      ),
    );
  }
}

class Player {
  final String name;
  bool alive = true;
  int score = 0;
  Player(this.name);
}

class GameScreen extends StatefulWidget {
  final List<String> playerNames;
  final int seconds;
  const GameScreen({super.key, required this.playerNames, required this.seconds});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const words = [
    'butterfly', 'elephant', 'adventure', 'calendar', 'chocolate',
    'discovery', 'fantastic', 'mystery', 'mountain', 'beautiful',
    'astronaut', 'triangle', 'whisper', 'volcano', 'excellent',
    'keyboard', 'treasure', 'universe', 'rainbow', 'champion',
    'dinosaur', 'strawberry', 'knowledge', 'bicycle', 'imagination',
  ];

  late final List<Player> players;
  final input = TextEditingController();
  final focus = FocusNode();
  Timer? ticker;
  int current = 0;
  int remaining = 15;
  String word = '';
  String feedback = 'Type the word exactly as shown.';
  bool finished = false;
  bool showingResult = false;
  int roundNumber = 1;
  final random = Random();

  Player get activePlayer => players[current];

  @override
  void initState() {
    super.initState();
    players = widget.playerNames.map(Player.new).toList();
    remaining = widget.seconds;
    _startTurn();
  }

  @override
  void dispose() {
    ticker?.cancel();
    input.dispose();
    focus.dispose();
    super.dispose();
  }

  void _startTurn() {
    ticker?.cancel();
    if (players.where((p) => p.alive).length <= 1) {
      setState(() => finished = true);
      return;
    }
    input.clear();
    word = words[random.nextInt(words.length)];
    remaining = widget.seconds;
    feedback = 'Type the word exactly as shown.';
    showingResult = false;
    ticker = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || showingResult || finished) return;
      if (remaining <= 1) {
        setState(() => remaining = 0);
        _eliminate('TIME\'S UP!');
      } else {
        setState(() => remaining--);
      }
    });
    setState(() {});
  }

  void _submit() {
    if (showingResult || finished) return;
    if (input.text.trim() == word) {
      ticker?.cancel();
      final elapsed = widget.seconds - remaining;
      final speedBonus = max(0, (widget.seconds - elapsed) * 10);
      activePlayer.score += 100 + speedBonus;
      setState(() {
        showingResult = true;
        feedback = 'CORRECT! +${100 + speedBonus} POINTS';
      });
      Future.delayed(const Duration(milliseconds: 1100), _nextTurn);
    } else {
      _eliminate('WRONG SPELLING!');
    }
  }

  void _eliminate(String reason) {
    if (showingResult || finished) return;
    ticker?.cancel();
    setState(() {
      showingResult = true;
      activePlayer.alive = false;
      feedback = reason;
    });
    Future.delayed(const Duration(milliseconds: 1400), _nextTurn);
  }

  void _nextTurn() {
    if (!mounted) return;
    if (players.where((p) => p.alive).length <= 1) {
      setState(() => finished = true);
      return;
    }
    do {
      current = (current + 1) % players.length;
    } while (!players[current].alive);
    roundNumber++;
    _startTurn();
  }

  @override
  Widget build(BuildContext context) {
    if (finished) return _winnerScreen();
    final progress = remaining / widget.seconds;
    return Scaffold(
      appBar: AppBar(
        title: const Text('SPELLING BEE'),
        actions: [
          IconButton(
            tooltip: 'Quit game',
            onPressed: () => Navigator.popUntil(context, (r) => r.isFirst),
            icon: const Icon(Icons.close),
          )
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 4),
              child: Row(
                children: [
                  Expanded(child: _stat('ROUND', '$roundNumber')),
                  Expanded(child: _stat('ALIVE', '${players.where((p) => p.alive).length}/${players.length}')),
                  Expanded(child: _stat('SCORE', '${activePlayer.score}')),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    Text('IT\'S YOUR TURN', style: TextStyle(
                      color: cyan, fontWeight: FontWeight.w900, letterSpacing: 2,
                    )),
                    const SizedBox(height: 8),
                    Text(activePlayer.name, style: const TextStyle(
                      fontSize: 27, fontWeight: FontWeight.w900,
                    )),
                    const SizedBox(height: 26),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 118, height: 118,
                          child: CircularProgressIndicator(
                            value: progress,
                            strokeWidth: 9,
                            backgroundColor: Colors.white12,
                            color: remaining <= 5 ? Colors.redAccent : beeYellow,
                          ),
                        ),
                        Column(children: [
                          Text('$remaining', style: const TextStyle(
                            fontSize: 42, fontWeight: FontWeight.w900,
                          )),
                          const Text('SECONDS', style: TextStyle(
                            fontSize: 10, color: Colors.white60, letterSpacing: 1,
                          )),
                        ]),
                      ],
                    ),
                    const SizedBox(height: 28),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 12),
                      decoration: BoxDecoration(
                        color: panelColor,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: beeYellow.withOpacity(.35)),
                      ),
                      child: Column(children: [
                        const Text('SPELL THIS WORD', style: TextStyle(
                          color: Colors.white60, fontSize: 11,
                          letterSpacing: 1.6, fontWeight: FontWeight.bold,
                        )),
                        const SizedBox(height: 12),
                        Text(word, textAlign: TextAlign.center, style: const TextStyle(
                          color: beeYellow, fontSize: 32, fontWeight: FontWeight.w900,
                          letterSpacing: 1.1,
                        )),
                      ]),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: input,
                      focusNode: focus,
                      enabled: !showingResult,
                      autocorrect: false,
                      enableSuggestions: false,
                      textCapitalization: TextCapitalization.none,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _submit(),
                      decoration: const InputDecoration(
                        hintText: 'Type the word here...',
                        prefixIcon: Icon(Icons.keyboard_alt_outlined),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: showingResult ? null : _submit,
                        style: FilledButton.styleFrom(
                          backgroundColor: beeYellow,
                          foregroundColor: deepBackground,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: const Text('SUBMIT WORD', style: TextStyle(
                          fontWeight: FontWeight.w900, letterSpacing: 1,
                        )),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(feedback, textAlign: TextAlign.center,
                      style: TextStyle(
                        color: feedback.startsWith('CORRECT') ? cyan : Colors.white70,
                        fontWeight: FontWeight.bold,
                      )),
                    const SizedBox(height: 24),
                    _playersPanel(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(String label, String value) => Column(children: [
    Text(label, style: const TextStyle(color: Colors.white54, fontSize: 10, letterSpacing: 1)),
    const SizedBox(height: 4),
    Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
  ]);

  Widget _playersPanel() => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: panelColor, borderRadius: BorderRadius.circular(18)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('PLAYERS', style: TextStyle(
        color: beeYellow, fontWeight: FontWeight.w900, letterSpacing: 1,
      )),
      const SizedBox(height: 8),
      ...players.map((p) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(children: [
          Icon(p.alive ? Icons.circle : Icons.cancel,
            color: p.alive ? cyan : Colors.redAccent, size: 12),
          const SizedBox(width: 9),
          Expanded(child: Text(p.name, style: TextStyle(
            color: p.alive ? Colors.white : Colors.white38,
            decoration: p.alive ? null : TextDecoration.lineThrough,
          ))),
          Text('${p.score} pts', style: const TextStyle(color: Colors.white60, fontSize: 12)),
          if (p.name == activePlayer.name && p.alive)
            const Padding(
              padding: EdgeInsets.only(left: 8),
              child: Text('PLAYING', style: TextStyle(color: beeYellow, fontSize: 9, fontWeight: FontWeight.bold)),
            ),
        ]),
      )),
    ]),
  );

  Widget _winnerScreen() {
    final winner = players.firstWhere((p) => p.alive);
    final ranking = [...players]..sort((a, b) => b.score.compareTo(a.score));
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.emoji_events_rounded, color: beeYellow, size: 100),
                const SizedBox(height: 18),
                const Text('WE HAVE A WINNER!', textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),
                Text(winner.name, style: const TextStyle(
                  color: beeYellow, fontSize: 34, fontWeight: FontWeight.w900,
                )),
                Text('${winner.score} points', style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 30),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: panelColor, borderRadius: BorderRadius.circular(18)),
                  child: Column(children: [
                    const Text('FINAL SCORES', style: TextStyle(
                      color: cyan, fontWeight: FontWeight.w900, letterSpacing: 1,
                    )),
                    const SizedBox(height: 10),
                    ...ranking.map((p) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(children: [
                        Expanded(child: Text(p.name)),
                        Text('${p.score} pts'),
                        const SizedBox(width: 8),
                        Text(p.alive ? 'WINNER' : 'OUT',
                          style: TextStyle(color: p.alive ? beeYellow : Colors.redAccent, fontSize: 10)),
                      ]),
                    )),
                  ]),
                ),
                const SizedBox(height: 26),
                SizedBox(width: double.infinity, child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: beeYellow, foregroundColor: deepBackground,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: () => Navigator.popUntil(context, (r) => r.isFirst),
                  child: const Text('MAIN MENU', style: TextStyle(fontWeight: FontWeight.w900)),
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class OnlineScreen extends StatelessWidget {
  const OnlineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ONLINE MULTIPLAYER')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.cloud_sync_rounded, size: 76, color: cyan),
                const SizedBox(height: 20),
                const Text('PLAY WITH FRIENDS', style: TextStyle(
                  fontSize: 25, fontWeight: FontWeight.w900,
                )),
                const SizedBox(height: 10),
                const Text(
                  'Online rooms will let one player create a room and share a 6-character code. '
                  'Friends join from their own phones. Turns, timers and eliminations will be '
                  'synchronized through a secure game server.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, height: 1.5),
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: panelColor, borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: cyan.withOpacity(.35)),
                  ),
                  child: const Text(
                    'ONLINE STATUS: BACKEND SETUP REQUIRED\n\n'
                    'Connect a Supabase project to enable room creation, joining and live matches. '
                    'Do not put service-role keys inside the mobile app.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, height: 1.5),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

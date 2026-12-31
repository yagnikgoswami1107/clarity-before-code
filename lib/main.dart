import 'package:flutter/material.dart';

/// Clarity Before Code
/// A small Flutter UI proof by Yagnik Goswami.
/// It turns the 5 questions to ask before building an app into a
/// simple brief checker a client can finish in two minutes.
void main() => runApp(const ClarityApp());

class ClarityApp extends StatelessWidget {
  const ClarityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clarity Before Code',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB7F04A),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0B0F0C),
      ),
      home: const BriefCheckerScreen(),
    );
  }
}

class BriefQuestion {
  const BriefQuestion(this.title, this.hint, this.icon);
  final String title;
  final String hint;
  final IconData icon;
}

const questions = <BriefQuestion>[
  BriefQuestion(
    'What problem does it solve?',
    'One or two plain sentences. No feature list yet.',
    Icons.lightbulb_outline,
  ),
  BriefQuestion(
    'Who is the first user?',
    'One clear person, not everyone at once.',
    Icons.person_outline,
  ),
  BriefQuestion(
    'What must version one do?',
    'The core job. This app helps ___ do ___.',
    Icons.rocket_launch_outlined,
  ),
  BriefQuestion(
    'What is not in version one?',
    'Naming what waits protects budget and time.',
    Icons.block_outlined,
  ),
  BriefQuestion(
    'How will we know it worked?',
    'One number you can check after launch.',
    Icons.track_changes_outlined,
  ),
];

class BriefCheckerScreen extends StatefulWidget {
  const BriefCheckerScreen({super.key});

  @override
  State<BriefCheckerScreen> createState() => _BriefCheckerScreenState();
}

class _BriefCheckerScreenState extends State<BriefCheckerScreen> {
  final _answers = List<TextEditingController>.generate(
    questions.length,
    (_) => TextEditingController(),
  );

  int get _done =>
      _answers.where((c) => c.text.trim().length >= 8).length;

  String get _verdict {
    if (_done == questions.length) return 'Ready to quote';
    if (_done >= 3) return 'Getting clear';
    return 'Still an idea';
  }

  @override
  void dispose() {
    for (final c in _answers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = _done / questions.length;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
          children: [
            const Text(
              'CLARITY BEFORE CODE',
              style: TextStyle(
                letterSpacing: 2.4,
                fontSize: 12,
                color: Color(0xFFB7F04A),
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              '5 questions before\nbuilding your app',
              style: TextStyle(fontSize: 34, height: 1.08, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            const Text(
              'Answer these first. A clear brief means a fair price, a real timeline, and no surprise scope later.',
              style: TextStyle(color: Colors.white70, height: 1.45),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('$_done of ${questions.length} clear',
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                Chip(label: Text(_verdict)),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 10,
                backgroundColor: Colors.white12,
                valueColor: const AlwaysStoppedAnimation(Color(0xFFB7F04A)),
              ),
            ),
            const SizedBox(height: 24),
            for (var i = 0; i < questions.length; i++) ...[
              _QuestionCard(
                number: i + 1,
                question: questions[i],
                controller: _answers[i],
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 14),
            ],
            FilledButton(
              onPressed: _done == questions.length
                  ? () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Brief is clear. Next step: a short call to agree scope.'),
                        ),
                      )
                  : null,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              child: const Text('Book a clarity call'),
            ),
            const SizedBox(height: 12),
            const Text(
              'Built by Yagnik Goswami, Flutter developer in Adelaide. Portfolio: yagnikgoswami1107.github.io/portfolio-website',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white54, fontSize: 12, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({
    required this.number,
    required this.question,
    required this.controller,
    required this.onChanged,
  });

  final int number;
  final BriefQuestion question;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final clear = controller.text.trim().length >= 8;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF141A15),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: clear ? const Color(0xFFB7F04A) : Colors.white12,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 17,
                backgroundColor:
                    clear ? const Color(0xFFB7F04A) : Colors.white12,
                child: Icon(
                  clear ? Icons.check : question.icon,
                  size: 18,
                  color: clear ? Colors.black : Colors.white70,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  '$number. ${question.title}',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(question.hint, style: const TextStyle(color: Colors.white60)),
          const SizedBox(height: 12),
          TextField(
            controller: controller,
            onChanged: onChanged,
            maxLines: 2,
            decoration: InputDecoration(
              hintText: 'Write it in plain words...',
              filled: true,
              fillColor: Colors.black26,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

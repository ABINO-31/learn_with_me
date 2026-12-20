import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LearnApp());
}

class LearnApp extends StatelessWidget {
  const LearnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'تعلم معي',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class LearningItem {
  final String symbol;
  final String name;
  final String emoji;
  final String language;
  final String type;

  const LearningItem({
    required this.symbol,
    required this.name,
    required this.emoji,
    required this.language,
    required this.type,
  });
}

const List<LearningItem> arabicLetters = [
  LearningItem(symbol: 'أ', name: 'أرنب', emoji: '🐰', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ب', name: 'بطة', emoji: '🦆', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ت', name: 'تفاحة', emoji: '🍎', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ث', name: 'ثعلب', emoji: '🦊', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ج', name: 'جمل', emoji: '🐪', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ح', name: 'حصان', emoji: '🐴', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'خ', name: 'خروف', emoji: '🐑', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'د', name: 'دجاجة', emoji: '🐔', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ذ', name: 'ذئب', emoji: '🐺', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ر', name: 'رمان', emoji: '🍎', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ز', name: 'زرافة', emoji: '🦒', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'س', name: 'سمكة', emoji: '🐟', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ش', name: 'شمس', emoji: '☀️', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ص', name: 'صقر', emoji: '🦅', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ض', name: 'ضفدع', emoji: '🐸', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ط', name: 'طائرة', emoji: '✈️', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ظ', name: 'ظرف', emoji: '✉️', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ع', name: 'عصفور', emoji: '🐦', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'غ', name: 'غزال', emoji: '🦌', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ف', name: 'فيل', emoji: '🐘', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ق', name: 'قمر', emoji: '🌙', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ك', name: 'كتاب', emoji: '📚', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ل', name: 'ليمون', emoji: '🍋', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'م', name: 'موز', emoji: '🍌', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ن', name: 'نحلة', emoji: '🐝', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ه', name: 'هدهد', emoji: '🐦', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'و', name: 'وردة', emoji: '🌹', language: 'ar', type: 'letter'),
  LearningItem(symbol: 'ي', name: 'يد', emoji: '✋', language: 'ar', type: 'letter'),
];

const List<LearningItem> arabicNumbers = [
  LearningItem(symbol: '٠', name: 'صفر', emoji: '0️⃣', language: 'ar', type: 'number'),
  LearningItem(symbol: '١', name: 'واحد', emoji: '1️⃣', language: 'ar', type: 'number'),
  LearningItem(symbol: '٢', name: 'اثنان', emoji: '2️⃣', language: 'ar', type: 'number'),
  LearningItem(symbol: '٣', name: 'ثلاثة', emoji: '3️⃣', language: 'ar', type: 'number'),
  LearningItem(symbol: '٤', name: 'أربعة', emoji: '4️⃣', language: 'ar', type: 'number'),
  LearningItem(symbol: '٥', name: 'خمسة', emoji: '5️⃣', language: 'ar', type: 'number'),
  LearningItem(symbol: '٦', name: 'ستة', emoji: '6️⃣', language: 'ar', type: 'number'),
  LearningItem(symbol: '٧', name: 'سبعة', emoji: '7️⃣', language: 'ar', type: 'number'),
  LearningItem(symbol: '٨', name: 'ثمانية', emoji: '8️⃣', language: 'ar', type: 'number'),
  LearningItem(symbol: '٩', name: 'تسعة', emoji: '9️⃣', language: 'ar', type: 'number'),
  LearningItem(symbol: '١٠', name: 'عشرة', emoji: '🔟', language: 'ar', type: 'number'),
];

const List<LearningItem> englishLetters = [
  LearningItem(symbol: 'A', name: 'Apple', emoji: '🍎', language: 'en', type: 'letter'),
  LearningItem(symbol: 'B', name: 'Ball', emoji: '⚽', language: 'en', type: 'letter'),
  LearningItem(symbol: 'C', name: 'Cat', emoji: '🐱', language: 'en', type: 'letter'),
  LearningItem(symbol: 'D', name: 'Dog', emoji: '🐶', language: 'en', type: 'letter'),
  LearningItem(symbol: 'E', name: 'Egg', emoji: '🥚', language: 'en', type: 'letter'),
  LearningItem(symbol: 'F', name: 'Fish', emoji: '🐟', language: 'en', type: 'letter'),
  LearningItem(symbol: 'G', name: 'Grapes', emoji: '🍇', language: 'en', type: 'letter'),
  LearningItem(symbol: 'H', name: 'Hat', emoji: '🎩', language: 'en', type: 'letter'),
  LearningItem(symbol: 'I', name: 'Ice cream', emoji: '🍦', language: 'en', type: 'letter'),
  LearningItem(symbol: 'J', name: 'Juice', emoji: '🧃', language: 'en', type: 'letter'),
  LearningItem(symbol: 'K', name: 'Kite', emoji: '🪁', language: 'en', type: 'letter'),
  LearningItem(symbol: 'L', name: 'Lion', emoji: '🦁', language: 'en', type: 'letter'),
  LearningItem(symbol: 'M', name: 'Moon', emoji: '🌙', language: 'en', type: 'letter'),
  LearningItem(symbol: 'N', name: 'Nest', emoji: '🪹', language: 'en', type: 'letter'),
  LearningItem(symbol: 'O', name: 'Orange', emoji: '🍊', language: 'en', type: 'letter'),
  LearningItem(symbol: 'P', name: 'Pencil', emoji: '✏️', language: 'en', type: 'letter'),
  LearningItem(symbol: 'Q', name: 'Queen', emoji: '👸', language: 'en', type: 'letter'),
  LearningItem(symbol: 'R', name: 'Rabbit', emoji: '🐰', language: 'en', type: 'letter'),
  LearningItem(symbol: 'S', name: 'Sun', emoji: '☀️', language: 'en', type: 'letter'),
  LearningItem(symbol: 'T', name: 'Tree', emoji: '🌳', language: 'en', type: 'letter'),
  LearningItem(symbol: 'U', name: 'Umbrella', emoji: '☂️', language: 'en', type: 'letter'),
  LearningItem(symbol: 'V', name: 'Van', emoji: '🚐', language: 'en', type: 'letter'),
  LearningItem(symbol: 'W', name: 'Watermelon', emoji: '🍉', language: 'en', type: 'letter'),
  LearningItem(symbol: 'X', name: 'Xylophone', emoji: '🎵', language: 'en', type: 'letter'),
  LearningItem(symbol: 'Y', name: 'Yellow', emoji: '💛', language: 'en', type: 'letter'),
  LearningItem(symbol: 'Z', name: 'Zebra', emoji: '🦓', language: 'en', type: 'letter'),
];

const List<LearningItem> englishNumbers = [
  LearningItem(symbol: '1', name: 'One', emoji: '1️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '2', name: 'Two', emoji: '2️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '3', name: 'Three', emoji: '3️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '4', name: 'Four', emoji: '4️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '5', name: 'Five', emoji: '5️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '6', name: 'Six', emoji: '6️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '7', name: 'Seven', emoji: '7️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '8', name: 'Eight', emoji: '8️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '9', name: 'Nine', emoji: '9️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '10', name: 'Ten', emoji: '🔟', language: 'en', type: 'number'),
  LearningItem(symbol: '11', name: 'Eleven', emoji: '1️⃣1️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '12', name: 'Twelve', emoji: '1️⃣2️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '13', name: 'Thirteen', emoji: '1️⃣3️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '14', name: 'Fourteen', emoji: '1️⃣4️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '15', name: 'Fifteen', emoji: '1️⃣5️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '16', name: 'Sixteen', emoji: '1️⃣6️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '17', name: 'Seventeen', emoji: '1️⃣7️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '18', name: 'Eighteen', emoji: '1️⃣8️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '19', name: 'Nineteen', emoji: '1️⃣9️⃣', language: 'en', type: 'number'),
  LearningItem(symbol: '20', name: 'Twenty', emoji: '2️⃣0️⃣', language: 'en', type: 'number'),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _stars = 0;

  @override
  void initState() {
    super.initState();
    _loadStars();
  }

  Future<void> _loadStars() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _stars = prefs.getInt('stars') ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF9C27B0), Color(0xFFE1BEE7)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 28),
                          const SizedBox(width: 8),
                          Text('$_stars',
                              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    const Text('تعلم معي',
                        style: TextStyle(
                            fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(width: 60),
                  ],
                ),
              ),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  padding: const EdgeInsets.all(16),
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  children: [
                    _card('الحروف العربية', 'أ ب ت', Colors.orange,
                        () => _open(context, 'الحروف العربية', arabicLetters)),
                    _card('الأرقام العربية', '١ ٢ ٣', Colors.teal,
                        () => _open(context, 'الأرقام العربية', arabicNumbers)),
                    _card('English Letters', 'A B C', Colors.blue,
                        () => _open(context, 'English Letters', englishLetters)),
                    _card('English Numbers', '1 2 3', Colors.red,
                        () => _open(context, 'English Numbers', englishNumbers)),
                    _card('لعبة الاختيار', '🎮', Colors.purple, () => _openQuiz(context)),
                    _card('لعبة الأصوات', '🔊', Colors.green, () => _openListen(context)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card(String title, String emoji, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(emoji,
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 12),
            Text(title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  void _open(BuildContext c, String t, List<LearningItem> items) {
    Navigator.push(c, MaterialPageRoute(builder: (_) => LearningScreen(title: t, items: items)))
        .then((_) => _loadStars());
  }

  void _openQuiz(BuildContext c) {
    Navigator.push(c, MaterialPageRoute(builder: (_) => const QuizScreen()))
        .then((_) => _loadStars());
  }

  void _openListen(BuildContext c) {
    Navigator.push(c, MaterialPageRoute(builder: (_) => const ListenGameScreen()))
        .then((_) => _loadStars());
  }
}

class LearningScreen extends StatefulWidget {
  final String title;
  final List<LearningItem> items;
  const LearningScreen({super.key, required this.title, required this.items});

  @override
  State<LearningScreen> createState() => _LearningScreenState();
}

class _LearningScreenState extends State<LearningScreen> {
  final FlutterTts _tts = FlutterTts();
  int _i = 0;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  Future<void> _initTts() async {
    await _tts.setSpeechRate(0.4);
    await _tts.setVolume(1.0);
    await _tts.setPitch(1.1);
  }

  Future<void> _speak(LearningItem item) async {
    await _tts.stop();
    if (item.language == 'ar') {
      await _tts.setLanguage('ar-SA');
      await _tts.speak('${item.symbol}، ${item.name}');
    } else {
      await _tts.setLanguage('en-US');
      await _tts.speak('${item.symbol}, ${item.name}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.items[_i];
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE1BEE7), Colors.white],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: GestureDetector(
                    onTap: () => _speak(item),
                    child: Container(
                      margin: const EdgeInsets.all(24),
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(32),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.purple.withOpacity(0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(item.emoji, style: const TextStyle(fontSize: 90)),
                          const SizedBox(height: 8),
                          Text(item.symbol,
                              style: const TextStyle(
                                  fontSize: 90,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.purple)),
                          const SizedBox(height: 8),
                          Text(item.name,
                              style: const TextStyle(
                                  fontSize: 30, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: () => _speak(item),
                            icon: const Icon(Icons.volume_up, size: 28),
                            label: const Text('اسمع', style: TextStyle(fontSize: 18)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.purple,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 28, vertical: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      iconSize: 48,
                      onPressed: _i > 0 ? () => setState(() => _i--) : null,
                      icon: const Icon(Icons.arrow_back_ios, color: Colors.purple),
                    ),
                    Text('${_i + 1} / ${widget.items.length}',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    IconButton(
                      iconSize: 48,
                      onPressed: _i < widget.items.length - 1
                          ? () => setState(() => _i++)
                          : null,
                      icon: const Icon(Icons.arrow_forward_ios, color: Colors.purple),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});
  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final FlutterTts _tts = FlutterTts();
  late LearningItem _correct;
  late List<LearningItem> _choices;
  int _score = 0;
  int _q = 0;
  static const _total = 10;
  bool _answered = false;
  int? _selected;

  @override
  void initState() {
    super.initState();
    _initTts();
    _newQ();
  }

  Future<void> _initTts() async {
    await _tts.setSpeechRate(0.4);
    await _tts.setVolume(1.0);
    await _tts.setPitch(1.1);
  }

  void _newQ() {
    final all = [...arabicLetters, ...arabicNumbers, ...englishLetters, ...englishNumbers];
    all.shuffle();
    _correct = all.first;
    final others = all
        .where((e) => e.symbol != _correct.symbol && e.language == _correct.language)
        .toList();
    others.shuffle();
    _choices = [_correct, ...others.take(2)];
    _choices.shuffle();
    _answered = false;
    _selected = null;
  }

  Future<void> _speakQ() async {
    await _tts.stop();
    if (_correct.language == 'ar') {
      await _tts.setLanguage('ar-SA');
      await _tts.speak('أين ${_correct.name}؟');
    } else {
      await _tts.setLanguage('en-US');
      await _tts.speak('Where is ${_correct.name}?');
    }
  }

  void _select(int i) async {
    if (_answered) return;
    setState(() {
      _selected = i;
      _answered = true;
    });
    final chosen = _choices[i];
    if (chosen.symbol == _correct.symbol) {
      _score++;
      await _tts.stop();
      if (_correct.language == 'ar') {
        await _tts.setLanguage('ar-SA');
        await _tts.speak('أحسنت');
      } else {
        await _tts.setLanguage('en-US');
        await _tts.speak('Great job');
      }
    } else {
      await _tts.stop();
      if (_correct.language == 'ar') {
        await _tts.setLanguage('ar-SA');
        await _tts.speak('حاول مرة أخرى');
      } else {
        await _tts.setLanguage('en-US');
        await _tts.speak('Try again');
      }
    }
    await Future.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    if (_q + 1 >= _total) {
      await _finish();
    } else {
      setState(() {
        _q++;
        _newQ();
      });
    }
  }

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getInt('stars') ?? 0;
    await prefs.setInt('stars', current + _score);
    if (!mounted) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('انتهت اللعبة! 🎉'),
        content: Text('نتيجتك: $_score من $_total\nحصلت على $_score ⭐'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('رجوع'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('لعبة الاختيار ($_q / $_total)'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE1BEE7), Colors.white],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Text('النتيجة: $_score ⭐',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _speakQ,
                icon: const Icon(Icons.volume_up, size: 32),
                label: const Text('اسمع السؤال', style: TextStyle(fontSize: 20)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
              ),
              const SizedBox(height: 30),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  padding: const EdgeInsets.all(16),
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  children: List.generate(_choices.length, (i) {
                    final c = _choices[i];
                    Color bg = Colors.white;
                    if (_answered) {
                      if (c.symbol == _correct.symbol) {
                        bg = Colors.green.shade200;
                      } else if (_selected == i) {
                        bg = Colors.red.shade200;
                      }
                    }
                    return GestureDetector(
                      onTap: () => _select(i),
                      child: Container(
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(c.emoji, style: const TextStyle(fontSize: 60)),
                            const SizedBox(height: 8),
                            Text(c.symbol,
                                style: const TextStyle(
                                    fontSize: 40,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.purple)),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ListenGameScreen extends StatefulWidget {
  const ListenGameScreen({super.key});
  @override
  State<ListenGameScreen> createState() => _ListenGameScreenState();
}

class _ListenGameScreenState extends State<ListenGameScreen> {
  final FlutterTts _tts = FlutterTts();
  late LearningItem _correct;
  late List<LearningItem> _choices;
  int _score = 0;
  int _q = 0;
  static const _total = 10;
  bool _answered = false;
  int? _selected;

  @override
  void initState() {
    super.initState();
    _initTts();
    _newQ();
  }

  Future<void> _initTts() async {
    await _tts.setSpeechRate(0.4);
    await _tts.setVolume(1.0);
    await _tts.setPitch(1.1);
  }

  void _newQ() {
    final all = [...arabicLetters, ...englishLetters];
    all.shuffle();
    _correct = all.first;
    final others = all
        .where((e) => e.symbol != _correct.symbol && e.language == _correct.language)
        .toList();
    others.shuffle();
    _choices = [_correct, ...others.take(2)];
    _choices.shuffle();
    _answered = false;
    _selected = null;
    Future.delayed(const Duration(milliseconds: 500), _speakQ);
  }

  Future<void> _speakQ() async {
    await _tts.stop();
    if (_correct.language == 'ar') {
      await _tts.setLanguage('ar-SA');
      await _tts.speak(_correct.symbol);
    } else {
      await _tts.setLanguage('en-US');
      await _tts.speak(_correct.symbol);
    }
  }

  void _select(int i) async {
    if (_answered) return;
    setState(() {
      _selected = i;
      _answered = true;
    });
    final chosen = _choices[i];
    if (chosen.symbol == _correct.symbol) {
      _score++;
      await _tts.stop();
      if (_correct.language == 'ar') {
        await _tts.setLanguage('ar-SA');
        await _tts.speak('أحسنت');
      } else {
        await _tts.setLanguage('en-US');
        await _tts.speak('Great job');
      }
    } else {
      await _tts.stop();
      if (_correct.language == 'ar') {
        await _tts.setLanguage('ar-SA');
        await _tts.speak('حاول مرة أخرى');
      } else {
        await _tts.setLanguage('en-US');
        await _tts.speak('Try again');
      }
    }
    await Future.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    if (_q + 1 >= _total) {
      await _finish();
    } else {
      setState(() {
        _q++;
        _newQ();
      });
    }
  }

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getInt('stars') ?? 0;
    await prefs.setInt('stars', current + _score);
    if (!mounted) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('انتهت اللعبة! 🎉'),
        content: Text('نتيجتك: $_score من $_total\nحصلت على $_score ⭐'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('رجوع'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('لعبة الأصوات ($_q / $_total)'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFC8E6C9), Colors.white],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Text('النتيجة: $_score ⭐',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _speakQ,
                icon: const Icon(Icons.volume_up, size: 32),
                label: const Text('اسمع مرة أخرى', style: TextStyle(fontSize: 20)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
              ),
              const SizedBox(height: 30),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 3,
                  padding: const EdgeInsets.all(16),
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  children: List.generate(_choices.length, (i) {
                    final c = _choices[i];
                    Color bg = Colors.white;
                    if (_answered) {
                      if (c.symbol == _correct.symbol) {
                        bg = Colors.green.shade200;
                      } else if (_selected == i) {
                        bg = Colors.red.shade200;
                      }
                    }
                    return GestureDetector(
                      onTap: () => _select(i),
                      child: Container(
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(c.symbol,
                              style: const TextStyle(
                                  fontSize: 60,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green)),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

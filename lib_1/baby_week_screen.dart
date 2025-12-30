import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'supporting/baby_week_data.dart';
import 'preview.dart'; // Add this import

class BabyWeekScreen extends StatefulWidget {
  const BabyWeekScreen({super.key});

  @override
  State<BabyWeekScreen> createState() => _BabyWeekScreenState();
}

class _BabyWeekScreenState extends State<BabyWeekScreen> {
  int _currentWeek = 1;
  bool _isSpeaking = false;
  final FlutterTts _flutterTts = FlutterTts();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _flutterTts.stop();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _speakWeekDetails() async {
    if (_isSpeaking) {
      await _flutterTts.stop();
      setState(() => _isSpeaking = false);
      return;
    }

    final data = weekFoodWeight[_currentWeek]!;
    final text = '''
Week $_currentWeek.
${getWeekSpeechText(_currentWeek)}.
Recommended foods: ${data['food']}.
Weight: ${data['weight']}.
Heartbeat: ${data['heartbeat']}.
''';

    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setPitch(1.0);
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setSpeechRate(0.4);
    await _flutterTts.setVoice({
      "name": "en-us-x-sfg#female_2-local",
      "locale": "en-US",
    });

    _flutterTts.setStartHandler(() => setState(() => _isSpeaking = true));
    _flutterTts.setCompletionHandler(() => setState(() => _isSpeaking = false));
    _flutterTts.setErrorHandler((_) => setState(() => _isSpeaking = false));

    await _flutterTts.speak(text);
  }

  void _updateWeek(int newWeek) async {
    if (newWeek < 1 || newWeek > 40) return;

    if (_isSpeaking) {
      await _flutterTts.stop();
      setState(() => _isSpeaking = false);
    }

    setState(() => _currentWeek = newWeek);

    // ignore: use_build_context_synchronously
    final screenWidth = MediaQuery.of(context).size.width;
    const itemBaseWidth = 80.0;
    const itemSpacing = 12.0;
    final totalItemWidth = itemBaseWidth + itemSpacing;
    final targetOffset =
        (newWeek - 1) * totalItemWidth - (screenWidth - totalItemWidth) / 2;
    final maxScroll =
        _scrollController.hasClients
            ? _scrollController.position.maxScrollExtent
            : 0.0;

    _scrollController.animateTo(
      targetOffset.clamp(0, maxScroll),
      duration: const Duration(milliseconds: 100),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final padded = _currentWeek.toString().padLeft(2, '0');
    final imagePath = 'assets/week_images/week-$padded.jpg';

    return Scaffold(
      backgroundColor: const Color(0xFFFFF0F5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 12),
              _buildWeekScroller(),
              const SizedBox(height: 12),

              // Image preview with tap-to-fullscreen
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: GestureDetector(
                    onTap: () async {
                      try {
                        await precacheImage(AssetImage(imagePath), context);
                        // ignore: use_build_context_synchronously
                        Navigator.of(context).push(
                          PageRouteBuilder(
                            transitionDuration: const Duration(
                              milliseconds: 300,
                            ),
                            pageBuilder:
                                (_, __, ___) =>
                                    PreviewScreen(imagePath: imagePath),
                            transitionsBuilder:
                                (_, animation, __, child) => FadeTransition(
                                  opacity: animation,
                                  child: child,
                                ),
                          ),
                        );
                      } catch (e) {
                        // ignore: use_build_context_synchronously
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Image could not be loaded."),
                          ),
                        );
                      }
                    },
                    child: Hero(
                      tag: imagePath,
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: Image.asset(
                          imagePath,
                          fit: BoxFit.cover,
                          gaplessPlayback: true,
                          errorBuilder:
                              (_, __, ___) => Container(
                                color: Colors.pink.shade100,
                                alignment: Alignment.center,
                                child: const Text(
                                  'Image not found',
                                  style: TextStyle(color: Colors.black54),
                                ),
                              ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),
              _buildInfoSection(),
              const SizedBox(height: 24),
              _buildBottomButtons(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeekScroller() {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: 40,
        itemBuilder: (context, index) {
          final week = index + 1;
          final isSelected = week == _currentWeek;
          final padded = week.toString().padLeft(2, '0');
          final image = 'assets/week_images/week-$padded.jpg';

          return GestureDetector(
            onTap: () => _updateWeek(week),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 6),
              width: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected ? Colors.pinkAccent : Colors.transparent,
                  width: 2,
                ),
                boxShadow:
                    isSelected
                        ? [
                          BoxShadow(
                            // ignore: deprecated_member_use
                            color: Colors.pinkAccent.withOpacity(0.3),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ]
                        : [],
              ),
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      image,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      opacity: AlwaysStoppedAnimation(isSelected ? 1.0 : 0.7),
                      // ignore: deprecated_member_use
                      color: isSelected ? null : Colors.black.withOpacity(0.25),
                      colorBlendMode: isSelected ? null : BlendMode.darken,
                      errorBuilder:
                          (_, __, ___) => Container(
                            color: Colors.grey.shade800,
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.image_not_supported,
                              color: Colors.white54,
                            ),
                          ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(0.5),
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(10),
                      ),
                    ),
                    child: Text(
                      'Week $week',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _infoLine(String emoji, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$emoji ', style: const TextStyle(fontSize: 18)),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 17,
              fontWeight: FontWeight.w500,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoSection() {
    final food = weekFoodWeight[_currentWeek]?['food'] ?? 'Not available';
    final weight = weekFoodWeight[_currentWeek]?['weight'] ?? 'Not available';
    final heartbeat =
        weekFoodWeight[_currentWeek]?['heartbeat'] ?? 'Not available';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          // onTap: _speakWeekDetails,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: _speakWeekDetails,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      gradient:
                          !_isSpeaking
                              ? const LinearGradient(
                                colors: [Color(0xFFFF5F8F), Color(0xFFEA4C89)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              )
                              : null,
                      color: _isSpeaking ? Colors.grey.shade200 : null,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color:
                              !_isSpeaking
                                  ? Colors.pink.shade100
                                  : Colors.grey.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.volume_up,
                          color: !_isSpeaking ? Colors.white : Colors.black87,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Listen',
                          style: TextStyle(
                            color: !_isSpeaking ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                GestureDetector(
                  onTap: () async {
                    await _flutterTts.stop();
                    setState(() => _isSpeaking = false);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      gradient:
                          _isSpeaking
                              ? const LinearGradient(
                                colors: [Color(0xFFFF5F8F), Color(0xFFEA4C89)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              )
                              : null,
                      color: !_isSpeaking ? Colors.grey.shade200 : null,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color:
                              _isSpeaking
                                  ? Colors.pink.shade100
                                  : Colors.grey.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.stop_circle,
                          color: _isSpeaking ? Colors.white : Colors.black87,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Stop',
                          style: TextStyle(
                            color: _isSpeaking ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _infoLine('👶', getWeekSpeechText(_currentWeek)),
            const SizedBox(height: 12),
            _infoLine('🧠', getWeekDescription(_currentWeek)),
            const SizedBox(height: 12),
            _infoLine('💡', "Tips: Continue prenatal care and rest often."),
            const SizedBox(height: 12),
            _infoLine('🥗', "Recommended Foods:"),
            Padding(
              padding: const EdgeInsets.only(left: 32),
              child: Text(
                food,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 16.5,
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 12),
            _infoLine('⚖️', "Estimated Weight: $weight"),
            _infoLine('❤️', "Baby’s Heartbeat: $heartbeat"),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed:
                  _currentWeek > 1 ? () => _updateWeek(_currentWeek - 1) : null,
              icon: const Icon(Icons.arrow_back),
              label: const Text("Previous"),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor:
                    _currentWeek > 1
                        ? Colors.pink.shade400
                        : Colors.pink.shade100,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed:
                  _currentWeek < 40
                      ? () => _updateWeek(_currentWeek + 1)
                      : null,
              icon: const Icon(Icons.arrow_forward),
              label: const Text("Next"),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor:
                    _currentWeek < 40
                        ? Colors.pink.shade400
                        : Colors.pink.shade100,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

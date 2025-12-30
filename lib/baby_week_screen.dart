import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'supporting/baby_week_data.dart'; // now multilingual
import 'preview.dart';

class BabyWeekScreen extends StatefulWidget {
  const BabyWeekScreen({super.key});
  @override
  State<BabyWeekScreen> createState() => _BabyWeekScreenState();
}

class _BabyWeekScreenState extends State<BabyWeekScreen> {
  /* ───────── State ───────── */
  int _currentWeek = 1;
  bool _isSpeaking = false;
  final FlutterTts _flutterTts = FlutterTts();
  final ScrollController _scrollController = ScrollController();

  /* ───────── Helpers ───────── */
  late String _lang; // cache current language
  String _t(String k) => // UI-text helper – never null
      _strings[_lang]?[k] ?? _strings['en']![k] ?? k;

  /// UI-text lookup with English fallback
  /// Locale text helper – never returns null.

  static const Map<String, Map<String, String>> _strings = {
    'en': {
      'week': 'Week',

      'previous': 'Previous',
      'next': 'Next',
      'recommendedFoods': 'Recommended Foods:',
      'estimatedWeight': 'Estimated Weight',
      'babyHeartbeat': 'Baby’s Heartbeat',
      'tips': 'Tips: Continue prenatal care and rest often.',
    },
    'te': {
      'week': 'వారం',

      'previous': 'ముందువారం',
      'next': 'తరవతివారం',
      'recommendedFoods': 'సిఫారసించిన ఆహారం:',
      'estimatedWeight': 'అంచనా బరువు',
      'babyHeartbeat': 'బిడ్డ హృదయ స్పందన',
      'tips': 'సూచన: ప్రసూతి ముందు సంరక్షణ కొనసాగించండి, విశ్రాంతి తీసుకోండి.',
    },
    'hi': {
      'week': 'सप्ताह',

      'previous': 'पिछला',
      'next': 'अगला',
      'recommendedFoods': 'अनुशंसित भोजन:',
      'estimatedWeight': 'अनुमानित वजन',
      'babyHeartbeat': 'बेबी की धड़कन',
      'tips': 'टिप: प्रसवपूर्व देखभाल जारी रखें और आराम करें।',
    },
    'ta': {
      'week': 'வாரம்',

      'previous': 'முந்தையது',
      'next': 'அடுத்தது',
      'recommendedFoods': 'பரிந்துரைக்கப்பட்ட உணவு:',
      'estimatedWeight': 'மதிப்பிடப்பட்ட எடை',
      'babyHeartbeat': 'குழந்தை இதயத் துடிப்பு',
      'tips': 'குறிப்பு: மாத்திரமாக பராமரி; ஓய்வெடுக்கவும்.',
    },
    'kn': {
      'week': 'ವಾರ',

      'previous': 'ಹಿಂದಿನದು',
      'next': 'ಮುಂದಿನದು',
      'recommendedFoods': 'ಶಿಫಾರಸು ಮಾಡಿದ ಆಹಾರ:',
      'estimatedWeight': 'ಅಂದಾಜು ತೂಕ',
      'babyHeartbeat': 'ಮಗು ಹೃದಯ ಬಡಿತ',
      'tips': 'ಟಿಪ್: ಗರ್ಭಪೂರ್ವ ಆರೈಕೆ ಮುಂದುವರಿಸು ಮತ್ತು ವಿಶ್ರಾಂತಿ ಪಡೆಯು.',
    },
  };

  static const Map<String, String> _ttsLocale = {
    'en': 'en-US',
    'te': 'te-IN',
    'hi': 'hi-IN',
    'ta': 'ta-IN',
    'kn': 'kn-IN',
  };

  /* ───────── Lifecycle ───────── */
  /* ───────── Lifecycle overrides ───────── */
  @override
  void initState() {
    super.initState();
    _lang = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final newLang = Localizations.localeOf(context).languageCode;
    if (newLang != _lang) {
      // Locale flipped by LanguageSelector 👉 refresh UI + stop any ongoing speech
      _flutterTts.stop();
      _isSpeaking = false;
      setState(() => _lang = newLang);
    }
  }

  @override
  void dispose() {
    _flutterTts.stop();
    _scrollController.dispose();
    super.dispose();
  }

  /* ───────── TTS ───────── */
  Future<void> _speakWeekDetails() async {
    // If already speaking, stop and toggle UI state.
    if (_isSpeaking) {
      await _flutterTts.stop();
      setState(() => _isSpeaking = false);
      return;
    }

    /* 1️⃣  Resolve language-specific data with graceful fallback */
    final lang = _lang; // cached in didChangeDependencies
    final Map<String, String> weekData =
        WeekFoodWeight[lang]?[_currentWeek] ??
        WeekFoodWeight['en']![_currentWeek]!;

    /* 2️⃣  Build the narration string */
    final String narration = '''
${_t('week')} $_currentWeek.
${getWeekSpeechText(_currentWeek, lang)}.
${_t('recommendedFoods')} ${weekData['food'] ?? ''}.
${_t('estimatedWeight')}: ${weekData['weight'] ?? ''}.
${_t('babyHeartbeat')}: ${weekData['heartbeat'] ?? ''}.
''';

    /* 3️⃣  Configure TTS — fall back to English if the locale is missing */
    await _flutterTts.setLanguage(_ttsLocale[lang] ?? 'en-US');
    await _flutterTts.setPitch(1.0);
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setSpeechRate(0.4);

    /* 4️⃣  Wire up lifecycle handlers */
    _flutterTts.setStartHandler(() => setState(() => _isSpeaking = true));
    _flutterTts.setCompletionHandler(() => setState(() => _isSpeaking = false));
    _flutterTts.setErrorHandler((_) => setState(() => _isSpeaking = false));

    /* 5️⃣  Kick off speech */
    await _flutterTts.speak(narration);
  }

  /* ───────── Week navigator ───────── */
  void _updateWeek(int newWeek) async {
    if (newWeek < 1 || newWeek > 40) return;

    if (_isSpeaking) {
      await _flutterTts.stop();
      if (!mounted) return;
      setState(() => _isSpeaking = false);
    }

    setState(() => _currentWeek = newWeek);

    final screenWidth = MediaQuery.of(context).size.width;
    const itemBaseWidth = 80.0, itemSpacing = 12.0;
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

  /* ───────── Build ───────── */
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
              _buildImagePreview(imagePath),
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

  /* ───────── Widgets ───────── */
  Widget _buildWeekScroller() {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: 40,
        itemBuilder: (_, index) {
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
                      color: Colors.black.withOpacity(0.5),
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(10),
                      ),
                    ),
                    child: Text(
                      '${_t('week')} $week',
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

  Widget _buildImagePreview(String imagePath) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: GestureDetector(
        onTap: () async {
          try {
            await precacheImage(AssetImage(imagePath), context);
            if (!context.mounted) return;
            // ignore: use_build_context_synchronously
            Navigator.of(context).push(
              PageRouteBuilder(
                transitionDuration: const Duration(milliseconds: 300),
                pageBuilder:
                    (_, __, ___) => PreviewScreen(imagePath: imagePath),
                transitionsBuilder:
                    (_, animation, __, child) =>
                        FadeTransition(opacity: animation, child: child),
              ),
            );
          } catch (_) {
            // ignore: use_build_context_synchronously
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Image could not be loaded.")),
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
  );

  Widget _infoLine(String emoji, String text) => Row(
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

  Widget _buildInfoSection() {
    final data =
        WeekFoodWeight[_lang]?[_currentWeek] ??
        WeekFoodWeight['te']![_currentWeek]!;
    final String food = data['food'] ?? 'Not available';
    final String weight = data['weight'] ?? 'Not available';
    final String heartbeat = data['heartbeat'] ?? 'Not available';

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
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildVoiceButtons(),
            const SizedBox(height: 20),
            _infoLine('👶', getWeekSpeechText(_currentWeek, _lang)),
            const SizedBox(height: 12),
            // _infoLine('🧠', getWeekDescription(_currentWeek, _lang)),
            // const SizedBox(height: 12),
            _infoLine('💡', _t('tips')),
            const SizedBox(height: 12),
            _infoLine('🥗', _t('recommendedFoods')),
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
            _infoLine('⚖️', '${_t('estimatedWeight')}: $weight'),
            _infoLine('❤️', '${_t('babyHeartbeat')}: $heartbeat'),
          ],
        ),
      ),
    );
  }

  Widget _buildVoiceButtons() => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      _gradientButton(
        label: _t('listen'),
        icon: Icons.volume_up,
        isActive: !_isSpeaking,
        onTap: _speakWeekDetails,
      ),
      const SizedBox(width: 16),
      _gradientButton(
        label: _t('stop'),
        icon: Icons.stop_circle,
        isActive: _isSpeaking,
        onTap: () async {
          await _flutterTts.stop();
          setState(() => _isSpeaking = false);
        },
      ),
    ],
  );

  Widget _gradientButton({
    required String label,
    required IconData icon,
    required bool isActive,
    required VoidCallback onTap,
  }) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        gradient:
            isActive
                ? const LinearGradient(
                  colors: [Color(0xFFFF5F8F), Color(0xFFEA4C89)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
                : null,
        color: isActive ? null : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color:
                isActive ? Colors.pink.shade100 : Colors.grey.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isActive ? Colors.white : Colors.black87, size: 20),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
        ],
      ),
    ),
  );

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
              label: Text(_t('previous')),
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
              label: Text(_t('next')),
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

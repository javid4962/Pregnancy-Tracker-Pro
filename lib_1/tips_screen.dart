import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TipsScreen extends StatefulWidget {
  const TipsScreen({super.key});

  @override
  State<TipsScreen> createState() => _TipsScreenState();
}

class _TipsScreenState extends State<TipsScreen> {
  final FlutterTts _flutterTts = FlutterTts();
  bool _isSpeaking = false;
  String _selectedTrimester = 'First Trimester';

  final Map<String, List<Map<String, String>>> _trimesterTips = {
    'First Trimester': [
      {
        "emoji": "💊",
        "title": "Take Prenatal Vitamins",
        "description":
            "Start daily folic acid (400–800 mcg) to prevent neural tube defects and support early development.",
      },
      {
        "emoji": "🥗",
        "title": "Eat Small, Frequent Meals",
        "description":
            "Combat nausea with light, frequent meals. Avoid greasy or spicy foods that trigger morning sickness.",
      },
      {
        "emoji": "🚫",
        "title": "Avoid Caffeine & Alcohol",
        "description":
            "Limit caffeine and avoid alcohol/smoking to prevent miscarriage and developmental issues.",
      },
      {
        "emoji": "🩺",
        "title": "Schedule Prenatal Checkups",
        "description":
            "Your first prenatal visit helps assess your health and confirms your baby's development.",
      },
      {
        "emoji": "🛌",
        "title": "Get Ample Rest",
        "description":
            "Fatigue is common—listen to your body and take naps when needed.",
      },
      {
        "emoji": "🚿",
        "title": "Stay Hydrated",
        "description":
            "Drink at least 8–10 glasses of water to reduce constipation and support circulation.",
      },
    ],
    'Second Trimester': [
      {
        "emoji": "🍎",
        "title": "Boost Iron Intake",
        "description":
            "Add iron-rich foods like spinach, beans, and lean meats to support growing blood volume.",
      },
      {
        "emoji": "🧘‍♀️",
        "title": "Do Prenatal Yoga or Walks",
        "description":
            "Gentle movement helps with mood, energy, and back pain relief. Avoid lying flat on your back.",
      },
      {
        "emoji": "🧴",
        "title": "Moisturize Regularly",
        "description":
            "Prevent stretch marks by keeping your skin hydrated with natural oils or creams.",
      },
      {
        "emoji": "🩻",
        "title": "Get Anomaly Scan",
        "description":
            "Between 18–22 weeks, this ultrasound checks your baby’s anatomy and growth.",
      },
      {
        "emoji": "🧠",
        "title": "Talk and Read to Your Baby",
        "description":
            "Your baby starts hearing sounds. Talking and reading help early bonding and brain development.",
      },
      {
        "emoji": "🧼",
        "title": "Practice Good Oral Hygiene",
        "description":
            "Hormonal changes can increase gum sensitivity. Brush and floss daily to avoid gum disease.",
      },
    ],
    'Third Trimester': [
      {
        "emoji": "👜",
        "title": "Pack Your Hospital Bag",
        "description":
            "Prepare essentials by week 36—clothes, toiletries, baby outfits, ID documents, and snacks.",
      },
      {
        "emoji": "🍽️",
        "title": "Eat Fiber-Rich Foods",
        "description":
            "Help ease constipation and indigestion with whole grains, fruits, and veggies.",
      },
      {
        "emoji": "🧘‍♀️",
        "title": "Practice Breathing Exercises",
        "description":
            "Learn deep breathing and relaxation techniques to prepare for labor.",
      },
      {
        "emoji": "🚫",
        "title": "Avoid Long Standing",
        "description":
            "Prolonged standing or sitting can cause swelling. Use a pillow and elevate your feet when resting.",
      },
      {
        "emoji": "📋",
        "title": "Discuss Birth Plan",
        "description":
            "Share preferences with your doctor—pain relief, delivery type, or newborn care plans.",
      },
      {
        "emoji": "🧸",
        "title": "Set Up Baby Space",
        "description":
            "Prepare a clean, quiet, and cozy sleeping area for your newborn. Sanitize clothes and gear.",
      },
    ],
  };

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  Future<void> _speakAllTips() async {
    if (_isSpeaking) {
      await _flutterTts.stop();
      setState(() => _isSpeaking = false);
      return;
    }

    final tips = _trimesterTips[_selectedTrimester]!;
    String combinedText = '';
    for (var tip in tips) {
      combinedText += '${tip["title"]}. ${tip["description"]}. ';
    }

    await _configureTts();
    await _flutterTts.speak(combinedText);
  }

  Future<void> _configureTts() async {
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
  }

  @override
  Widget build(BuildContext context) {
    final tips = _trimesterTips[_selectedTrimester]!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: const EdgeInsets.only(bottom: 20),
        children: [
          Stack(
            children: [
              Image.asset(
                'assets/week_images/tips_hero.png',
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ],
          ),
          const SizedBox(height: 12),
          // 👇 Button here
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _speakAllTips,
                icon: Icon(
                  Icons.volume_up,
                  color: !_isSpeaking ? Colors.white : Colors.black87,
                  size: 20,
                ),
                label: Text(
                  'Listen',
                  style: TextStyle(
                    color: !_isSpeaking ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      !_isSpeaking
                          ? const Color(0xFFFF3D7F)
                          : Colors.grey.shade200,
                  elevation: 8,
                  shadowColor: Colors.pink.shade200,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: () async {
                  await _flutterTts.stop();
                  setState(() => _isSpeaking = false);
                },
                icon: Icon(
                  Icons.stop_circle,
                  color: _isSpeaking ? Colors.white : Colors.black87,
                  size: 20,
                ),
                label: Text(
                  'Stop',
                  style: TextStyle(
                    color: _isSpeaking ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      _isSpeaking
                          ? const Color(0xFFFF3D7F)
                          : Colors.grey.shade200,
                  elevation: 8,
                  shadowColor: Colors.pink.shade200,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Material(
              elevation: 2,
              borderRadius: BorderRadius.circular(16),
              shadowColor: Colors.pink.shade100,
              child: DropdownButtonFormField<String>(
                value: _selectedTrimester,
                isExpanded: true,
                icon: const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Colors.pink,
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.pink.shade50,
                  labelText: "Select Trimester",
                  labelStyle: const TextStyle(
                    color: Colors.pink,
                    fontWeight: FontWeight.w600,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: Colors.pink.shade200,
                      width: 1.2,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: Colors.pink.shade400,
                      width: 2,
                    ),
                  ),
                ),
                items:
                    _trimesterTips.keys.map((trimester) {
                      return DropdownMenuItem<String>(
                        value: trimester,
                        child: Text(
                          trimester,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      );
                    }).toList(),

                onChanged: (value) {
                  if (value != null) {
                    _flutterTts.stop();
                    setState(() {
                      _isSpeaking = false;
                      _selectedTrimester = value;
                    });
                  }
                },
              ),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children:
                  tips
                      .map(
                        (tip) => _buildTipCard(
                          emoji: tip["emoji"]!,
                          title: tip["title"]!,
                          description: tip["description"]!,
                        ),
                      )
                      .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipCard({
    required String emoji,
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.pink.shade50,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.pink.shade100.withOpacity(0.3),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '$emoji  $title',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 15.5,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

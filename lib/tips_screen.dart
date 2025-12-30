import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:pregnancy_tracker_pro/supporting/language_provider.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class TipsScreen extends StatefulWidget {
  const TipsScreen({super.key});

  @override
  State<TipsScreen> createState() => _TipsScreenState();
}

class _TipsScreenState extends State<TipsScreen> {
  final FlutterTts _flutterTts = FlutterTts();
  bool _isSpeaking = false;
  String _selectedTrimester = 'First Trimester';

  final Map<String, List<Map<String, String>>> trimesterTips = {
    'First Trimester (Week 01 to Week 13)': [
      {
        "emoji": "💊",
        "title": "Take Prenatal Vitamins",
        "description":
            "Start daily folic acid (400–800 mcg) to prevent neural tube defects and support early development.",
        "category": "Reproductive and Sexual Health",
        "citation": "https://www.cdc.gov/ncbddd/folicacid/index.html",
      },
      {
        "emoji": "🥗",
        "title": "Eat Small, Frequent Meals",
        "description":
            "Combat nausea with light, frequent meals. Avoid greasy or spicy foods that trigger morning sickness.",
        "category": "Nutrition and Weight Management",
        "citation":
            "https://www.acog.org/womens-health/faqs/morning-sickness-nausea-and-vomiting-of-pregnancy",
      },
      {
        "emoji": "🚫",
        "title": "Avoid Caffeine & Alcohol",
        "description":
            "Limit caffeine and avoid alcohol/smoking to prevent miscarriage and developmental issues.",
        "category": "Reproductive and Sexual Health",
        "citation":
            "https://www.cdc.gov/alcohol/fact-sheets/alcohol-use-in-pregnancy.htm",
      },
      {
        "emoji": "🩺",
        "title": "Schedule Prenatal Checkups",
        "description":
            "Your first prenatal visit helps assess your health and confirms your baby's development.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.marchofdimes.org/find-support/topics/pregnancy/prenatal-care-checkups-tests-and-screenings",
      },
      {
        "emoji": "🛌",
        "title": "Get Ample Rest",
        "description":
            "Fatigue is common—listen to your body and take naps when needed.",
        "category": "Sleep Management",
        "citation": "https://www.sleepfoundation.org/pregnancy",
      },
      {
        "emoji": "🚿",
        "title": "Stay Hydrated",
        "description":
            "Drink at least 8–10 glasses of water to reduce constipation and support circulation.",
        "category": "Nutrition and Weight Management",
        "citation":
            "https://americanpregnancy.org/healthy-pregnancy/pregnancy-health-wellness/hydration-during-pregnancy/",
      },
    ],
    'Second Trimester (Week 14 to Week 27)': [
      {
        "emoji": "🍎",
        "title": "Boost Iron Intake",
        "description":
            "Add iron-rich foods like spinach, beans, and lean meats to support growing blood volume.",
        "category": "Nutrition and Weight Management",
        "citation": "https://www.ncbi.nlm.nih.gov/books/NBK235584/",
      },
      {
        "emoji": "🧘‍♀️",
        "title": "Do Prenatal Yoga or Walks",
        "description":
            "Gentle movement helps with mood, energy, and back pain relief. Avoid lying flat on your back.",
        "category": "Stress Management, Relaxation, Mental Acuity",
        "citation":
            "https://www.acog.org/womens-health/faqs/exercise-during-pregnancy",
      },
      {
        "emoji": "🧴",
        "title": "Moisturize Regularly",
        "description":
            "Prevent stretch marks by keeping your skin hydrated with natural oils or creams.",
        "category": "Reproductive and Sexual Health",
        "citation": "https://www.ncbi.nlm.nih.gov/pmc/articles/PMC6548532/",
      },
      {
        "emoji": "🩻",
        "title": "Get Anomaly Scan",
        "description":
            "Between 18–22 weeks, this ultrasound checks your baby’s anatomy and growth.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.nhs.uk/pregnancy/your-pregnancy-care/ultrasound-scans/",
      },
      {
        "emoji": "🧠",
        "title": "Talk and Read to Your Baby",
        "description":
            "Your baby starts hearing sounds. Talking and reading help early bonding and brain development.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.healthline.com/health/pregnancy/talking-to-baby-in-womb",
      },
      {
        "emoji": "🧼",
        "title": "Practice Good Oral Hygiene",
        "description":
            "Hormonal changes can increase gum sensitivity. Brush and floss daily to avoid gum disease.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.cdc.gov/oralhealth/publications/features/pregnancy-and-oral-health.html",
      },
    ],
    'Third Trimester (Week 28 to Week 40)': [
      {
        "emoji": "👜",
        "title": "Pack Your Hospital Bag",
        "description":
            "Prepare essentials by week 36—clothes, toiletries, baby outfits, ID documents, and snacks.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.nhs.uk/pregnancy/labour-and-birth/what-happens/hospital-bag/",
      },
      {
        "emoji": "🍽️",
        "title": "Eat Fiber-Rich Foods",
        "description":
            "Help ease constipation and indigestion with whole grains, fruits, and veggies.",
        "category": "Nutrition and Weight Management",
        "citation":
            "https://www.healthline.com/nutrition/constipation-during-pregnancy",
      },
      {
        "emoji": "🧘‍♀️",
        "title": "Practice Breathing Exercises",
        "description":
            "Learn deep breathing and relaxation techniques to prepare for labor.",
        "category": "Stress Management, Relaxation, Mental Acuity",
        "citation":
            "https://www.lamaze.org/education/comfort-in-labor/relaxation",
      },
      {
        "emoji": "🚫",
        "title": "Avoid Long Standing",
        "description":
            "Prolonged standing or sitting can cause swelling. Use a pillow and elevate your feet when resting.",
        "category": "Medical Reference and Education",
        "citation": "https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7478014/",
      },
      {
        "emoji": "📋",
        "title": "Discuss Birth Plan",
        "description":
            "Share preferences with your doctor—pain relief, delivery type, or newborn care plans.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.acog.org/womens-health/faqs/how-to-tell-when-labor-begins",
      },
      {
        "emoji": "🧸",
        "title": "Set Up Baby Space",
        "description":
            "Prepare a clean, quiet, and cozy sleeping area for your newborn. Sanitize clothes and gear.",
        "category": "Reproductive and Sexual Health",
        "citation":
            "https://www.healthychildren.org/English/ages-stages/prenatal/Pages/Setting-Up-a-Nursery.aspx",
      },
    ],
  };

  final Map<String, List<Map<String, String>>> trimesterTipsTe = {
    'మొదటి త్రైమాసికం (వారము 01 నుండి వారము 13)': [
      {
        "emoji": "💊",
        "title": "ప్రీనేటల్ విటమిన్లు తీసుకోండి",
        "description":
            "రోజూ 400–800 μg ఫోలిక్ యాసిడ్ తీసుకోవడం న్యూరల్ ట్యూబ్ లోపాలను నిరోధించి ప్రారంభ అభివృద్ధిని మద్దతిస్తుంది.",
        "category": "Reproductive and Sexual Health",
        "citation": "https://www.cdc.gov/ncbddd/folicacid/index.html",
      },
      {
        "emoji": "🥗",
        "title": "చిన్న తరచూ భోజనాలు చేయండి",
        "description":
            "తక్కువ మొత్తంలో తరచుగా తినడం వాంతులు తగ్గిస్తుంది. ఎక్కువ ఆయిల్ లేదా మసాలా ఉన్న ఆహారాలను నివారించండి.",
        "category": "Nutrition and Weight Management",
        "citation":
            "https://www.acog.org/womens-health/faqs/morning-sickness-nausea-and-vomiting-of-pregnancy",
      },
      {
        "emoji": "🚫",
        "title": "కాఫీన్, మద్యం నివారించండి",
        "description":
            "కాఫీన్ పరిమితంగా తీసుకుని మద్యం/పొగతాగడం పూర్తిగా మానుకోవడం గర్భస్రావం మరియు అభివృద్ధి సమస్యలను నివారిస్తుంది.",
        "category": "Reproductive and Sexual Health",
        "citation":
            "https://www.cdc.gov/alcohol/fact-sheets/alcohol-use-in-pregnancy.htm",
      },
      {
        "emoji": "🩺",
        "title": "ప్రీనేటల్ చెకప్‌లను షెడ్యూల్ చేయండి",
        "description":
            "మొదటి వైద్య పరీక్ష మీ ఆరోగ్యాన్ని అంచనా వేసి బిడ్డ అభివృద్ధిని ధృవీకరిస్తుంది.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.marchofdimes.org/find-support/topics/pregnancy/prenatal-care-checkups-tests-and-screenings",
      },
      {
        "emoji": "🛌",
        "title": "తగిన విశ్రాంతి తీసుకోండి",
        "description":
            "అలసట సహజం—శరీరం చెప్తే వినండి, అవసరమైతే చిన్నగా నిద్రించండి.",
        "category": "Sleep Management",
        "citation": "https://www.sleepfoundation.org/pregnancy",
      },
      {
        "emoji": "🚿",
        "title": "హైడ్రేట్‌గా ఉండండి",
        "description":
            "రోజుకు కనీసం 8–10 గ్లాసులు నీరు త్రాగడం మూలవిసర్జనను తగ్గించి రక్త ప్రసరణను మెరుగుపరుస్తుంది.",
        "category": "Nutrition and Weight Management",
        "citation":
            "https://americanpregnancy.org/healthy-pregnancy/pregnancy-health-wellness/hydration-during-pregnancy/",
      },
    ],
    'రెండవ త్రైమాసికం (వారము 14 నుండి వారము 27)': [
      {
        "emoji": "🍎",
        "title": "ఐరన్ తీసకోవడం పెంచుకోండి",
        "description":
            "పాలకూర, బీన్స్, లీన్ మీట్ వంటి ఐరన్-సమృద్ధి ఆహారాలు రక్త పరిమాణ వృద్ధిని మద్దతిస్తాయి.",
        "category": "Nutrition and Weight Management",
        "citation": "https://www.ncbi.nlm.nih.gov/books/NBK235584/",
      },
      {
        "emoji": "🧘‍♀️",
        "title": "ప్రెనటల్ యోగా లేదా నడక",
        "description":
            "తేలికపాటి వ్యాయామం మూడ్, శక్తిని పెంచి నడుము నొప్పి తగ్గిస్తుంది. బాడీని సూటిగా బెడ్‌పై పెట్టి పడకండి.",
        "category": "Stress Management, Relaxation, Mental Acuity",
        "citation":
            "https://www.acog.org/womens-health/faqs/exercise-during-pregnancy",
      },
      {
        "emoji": "🧴",
        "title": "చర్మాన్ని తడిగా ఉంచండి",
        "description":
            "ప్రాకృతిక నూనెలు లేదా క్రీములతో చర్మాన్ని మాయిశ్చరైజ్ చేసి స్ట్రెచ్ మార్క్‌లను తగ్గించండి.",
        "category": "Reproductive and Sexual Health",
        "citation": "https://www.ncbi.nlm.nih.gov/pmc/articles/PMC6548532/",
      },
      {
        "emoji": "🩻",
        "title": "అనామోలీ స్కాన్ చేయించండి",
        "description":
            "18–22 వారాల మధ్య ఈ అల్ట్రాసౌండ్ శిశువు శరీర నిర్మాణం మరియు అభివృద్ధిని తనిఖీ చేస్తుంది.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.nhs.uk/pregnancy/your-pregnancy-care/ultrasound-scans/",
      },
      {
        "emoji": "🧠",
        "title": "బిడ్డతో మాట్లాడండి, చదవండి",
        "description":
            "శబ్దాలను శిశువు వినడం ప్రారంభిస్తుంది. మాట్లాడటం, కథలు చదవడం శిశువు మెదడు అభివృద్ధికి సహాయపడుతుంది.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.healthline.com/health/pregnancy/talking-to-baby-in-womb",
      },
      {
        "emoji": "🧼",
        "title": "దంత పరిశుభ్రత పాటించండి",
        "description":
            "హార్మోన్లు గంండ సున్నితత్వాన్ని పెంచుతాయి. రోజూ బ్రష్ చేసి ఫ్లోస్ చేయడం దంత వ్యాధి నుంచి కాపాడుతుంది.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.cdc.gov/oralhealth/publications/features/pregnancy-and-oral-health.html",
      },
    ],
    'మూడవ త్రైమాసికం (వారము 28 నుండి వారము 40': [
      {
        "emoji": "👜",
        "title": "హాస్పిటల్ బ్యాగ్ సిద్ధం చేయండి",
        "description":
            "36 వ వారం కల్లా బట్టలు, టాయిలెట్రీలు, శిశు దుస్తులు, ఐడీలతో కూడిన బ్యాగ్ సిద్ధం చేయండి.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.nhs.uk/pregnancy/labour-and-birth/what-happens/hospital-bag/",
      },
      {
        "emoji": "🍽️",
        "title": "నారున్న ఆహారం తీసుకోండి",
        "description":
            "ముగ్గురు ధాన్యాలు, పండ్లు, కూరగాయలతో మలబద్ధకం, అజీర్ణాన్ని తగ్గించండి.",
        "category": "Nutrition and Weight Management",
        "citation":
            "https://www.healthline.com/nutrition/constipation-during-pregnancy",
      },
      {
        "emoji": "🧘‍♀️",
        "title": "శ్వాస వ్యాయామాలు సాధన చేయండి",
        "description":
            "లోతైన శ్వాస, రిలాక్సేషన్ టెక్నిక్‌లు ప్రసవ సమయంలో ఉపశమనం కలిగిస్తాయి.",
        "category": "Stress Management, Relaxation, Mental Acuity",
        "citation":
            "https://www.lamaze.org/education/comfort-in-labor/relaxation",
      },
      {
        "emoji": "🚫",
        "title": "ఎక్కువసేపు నిలబడడం/కూర్చోవడం నివారించండి",
        "description":
            "దీర్ఘకాలం నిలబడడం వాపు కలిగిస్తుంది. విశ్రాంతి సమయంలో పాదాలను పైకి పెట్టండి.",
        "category": "Medical Reference and Education",
        "citation": "https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7478014/",
      },
      {
        "emoji": "📋",
        "title": "పుట్టుక ప్రణాళికపై చర్చించండి",
        "description":
            "నొప్పి నియంత్రణ, డెలివరీ రకం, న్యూ‌బోర్న్ కేర్ వంటి అభిరుచులను వైద్యుడితో పంచుకోండి.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.acog.org/womens-health/faqs/how-to-tell-when-labor-begins",
      },
      {
        "emoji": "🧸",
        "title": "శిశు స్థలం సిద్ధం చేయండి",
        "description":
            "శిశువుకు శుభ్రమైన, ప్రశాంతమైన, ఆరామమైన నిద్ర స్థలాన్ని సిద్ధం చేసి, బట్టలు, గేర్ శుభ్రం చేయండి.",
        "category": "Reproductive and Sexual Health",
        "citation":
            "https://www.healthychildren.org/English/ages-stages/prenatal/Pages/Setting-Up-a-Nursery.aspx",
      },
    ],
  };

  final Map<String, List<Map<String, String>>> trimesterTipsHi = {
    'पहली तिमाही (सप्ताह 01 से सप्ताह 13)': [
      {
        "emoji": "💊",
        "title": "प्रसव पूर्व विटामिन लें",
        "description":
            "हर दिन 400–800 माइक्रोग्राम फोलिक एसिड लें, जिससे न्यूरल ट्यूब दोषों को रोका जा सके और प्रारंभिक विकास को समर्थन मिले।",
        "category": "Reproductive and Sexual Health",
        "citation": "https://www.cdc.gov/ncbddd/folicacid/index.html",
      },
      {
        "emoji": "🥗",
        "title": "छोटे और बार-बार भोजन करें",
        "description":
            "हल्का और बार-बार खाने से मतली में राहत मिलती है। तैलीय या मसालेदार खाद्य पदार्थों से बचें।",
        "category": "Nutrition and Weight Management",
        "citation":
            "https://www.acog.org/womens-health/faqs/morning-sickness-nausea-and-vomiting-of-pregnancy",
      },
      {
        "emoji": "🚫",
        "title": "कैफीन और शराब से परहेज़ करें",
        "description":
            "गर्भपात और भ्रूण विकास में बाधा से बचने के लिए कैफीन सीमित करें और शराब/धूम्रपान पूरी तरह बंद करें।",
        "category": "Reproductive and Sexual Health",
        "citation":
            "https://www.cdc.gov/alcohol/fact-sheets/alcohol-use-in-pregnancy.htm",
      },
      {
        "emoji": "🩺",
        "title": "प्रसव पूर्व जांच कराएं",
        "description":
            "पहली जांच आपके स्वास्थ्य का मूल्यांकन करती है और भ्रूण की स्थिति को सुनिश्चित करती है।",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.marchofdimes.org/find-support/topics/pregnancy/prenatal-care-checkups-tests-and-screenings",
      },
      {
        "emoji": "🛌",
        "title": "पर्याप्त आराम करें",
        "description":
            "थकान सामान्य है—अपने शरीर की सुनें और आवश्यकता होने पर आराम करें या झपकी लें।",
        "category": "Sleep Management",
        "citation": "https://www.sleepfoundation.org/pregnancy",
      },
      {
        "emoji": "🚿",
        "title": "हाइड्रेटेड रहें",
        "description":
            "8–10 गिलास पानी रोज़ पिएं ताकि कब्ज कम हो और रक्त संचार बेहतर बना रहे।",
        "category": "Nutrition and Weight Management",
        "citation":
            "https://americanpregnancy.org/healthy-pregnancy/pregnancy-health-wellness/hydration-during-pregnancy/",
      },
    ],
    'दूसरी तिमाही (सप्ताह 14 से सप्ताह 27)': [
      {
        "emoji": "🍎",
        "title": "आयरन युक्त आहार लें",
        "description":
            "पालक, बीन्स और लीन मीट जैसे खाद्य पदार्थ खून की मात्रा बढ़ाने में मदद करते हैं।",
        "category": "Nutrition and Weight Management",
        "citation": "https://www.ncbi.nlm.nih.gov/books/NBK235584/",
      },
      {
        "emoji": "🧘‍♀️",
        "title": "प्रसव पूर्व योग या टहलना करें",
        "description":
            "हल्की गतिविधियाँ मूड, ऊर्जा और पीठ दर्द में मदद करती हैं। सीधे लेटने से बचें।",
        "category": "Stress Management, Relaxation, Mental Acuity",
        "citation":
            "https://www.acog.org/womens-health/faqs/exercise-during-pregnancy",
      },
      {
        "emoji": "🧴",
        "title": "त्वचा को मॉइस्चराइज़ रखें",
        "description":
            "नेचुरल ऑयल्स या क्रीम से त्वचा को नमी दें ताकि स्ट्रेच मार्क्स को रोका जा सके।",
        "category": "Reproductive and Sexual Health",
        "citation": "https://www.ncbi.nlm.nih.gov/pmc/articles/PMC6548532/",
      },
      {
        "emoji": "🩻",
        "title": "एनॉमली स्कैन कराएं",
        "description":
            "18–22 सप्ताह के बीच यह अल्ट्रासाउंड बच्चे की शारीरिक बनावट और विकास को जांचता है।",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.nhs.uk/pregnancy/your-pregnancy-care/ultrasound-scans/",
      },
      {
        "emoji": "🧠",
        "title": "बच्चे से बात करें और पढ़ें",
        "description":
            "बच्चा आवाज़ें सुनना शुरू करता है। बातचीत और पढ़ना मस्तिष्क विकास और बंधन में सहायक होते हैं।",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.healthline.com/health/pregnancy/talking-to-baby-in-womb",
      },
      {
        "emoji": "🧼",
        "title": "दंत स्वच्छता बनाए रखें",
        "description":
            "हार्मोनल बदलाव मसूड़ों को संवेदनशील बना सकते हैं। ब्रश और फ्लॉस रोज़ करें।",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.cdc.gov/oralhealth/publications/features/pregnancy-and-oral-health.html",
      },
    ],
    'तीसरी तिमाही (सप्ताह 28 से सप्ताह 40)': [
      {
        "emoji": "👜",
        "title": "अस्पताल का बैग तैयार करें",
        "description":
            "36वें हफ्ते तक आवश्यक चीजें तैयार रखें—कपड़े, दस्तावेज़, शिशु के कपड़े, स्नैक्स आदि।",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.nhs.uk/pregnancy/labour-and-birth/what-happens/hospital-bag/",
      },
      {
        "emoji": "🍽️",
        "title": "फाइबर युक्त भोजन करें",
        "description":
            "कब्ज और अपच को कम करने के लिए साबुत अनाज, फल और सब्जियाँ खाएं।",
        "category": "Nutrition and Weight Management",
        "citation":
            "https://www.healthline.com/nutrition/constipation-during-pregnancy",
      },
      {
        "emoji": "🧘‍♀️",
        "title": "श्वास तकनीकें अभ्यास करें",
        "description": "गहरी साँस और विश्राम तकनीकें प्रसव में मदद करती हैं।",
        "category": "Stress Management, Relaxation, Mental Acuity",
        "citation":
            "https://www.lamaze.org/education/comfort-in-labor/relaxation",
      },
      {
        "emoji": "🚫",
        "title": "लंबे समय तक खड़े न रहें",
        "description":
            "लंबे समय तक खड़े या बैठे रहने से सूजन हो सकती है। आराम करते समय पैरों को ऊंचा रखें।",
        "category": "Medical Reference and Education",
        "citation": "https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7478014/",
      },
      {
        "emoji": "📋",
        "title": "बर्थ प्लान पर चर्चा करें",
        "description":
            "अपने डॉक्टर के साथ अपनी प्राथमिकताएं साझा करें—दर्द प्रबंधन, प्रसव विधि, नवजात देखभाल आदि।",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.acog.org/womens-health/faqs/how-to-tell-when-labor-begins",
      },
      {
        "emoji": "🧸",
        "title": "बच्चे के लिए स्थान तैयार करें",
        "description":
            "शिशु के लिए शांत, साफ़ और सुरक्षित स्थान बनाएं। कपड़े और उपकरणों को सैनिटाइज़ करें।",
        "category": "Reproductive and Sexual Health",
        "citation":
            "https://www.healthychildren.org/English/ages-stages/prenatal/Pages/Setting-Up-a-Nursery.aspx",
      },
    ],
  };
  final Map<String, List<Map<String, String>>> trimesterTipsTa = {
    'முதல் காலம்  (வாரம் 01 முதல் வாரம் 13)': [
      {
        "emoji": "💊",
        "title": "மருத்துவ முன் விட்டமின்கள் எடுத்துக்கொள்ளுங்கள்",
        "description":
            "நியூரல் குழாய் குறைபாடுகளை தவிர்க்கவும், ஆரம்ப வளர்ச்சிக்கு ஆதரவு தரவும் தினமும் 400–800 μg ஃபோலிக் ஆசிட் எடுத்துக்கொள்ளவும்.",
        "category": "Reproductive and Sexual Health",
        "citation": "https://www.cdc.gov/ncbddd/folicacid/index.html",
      },
      {
        "emoji": "🥗",
        "title": "சிறிய அளவில் அடிக்கடி உணவுகளை எடுத்துக்கொள்ளுங்கள்",
        "description":
            "வாந்தி உணர்வை குறைக்க மெதுவாக, எளிய உணவுகளை அடிக்கடி உண்க. எண்ணெய் மற்றும் காரமான உணவுகளை தவிர்க்கவும்.",
        "category": "Nutrition and Weight Management",
        "citation":
            "https://www.acog.org/womens-health/faqs/morning-sickness-nausea-and-vomiting-of-pregnancy",
      },
      {
        "emoji": "🚫",
        "title": "கேஃபின் மற்றும் மதுபானங்களை தவிர்க்கவும்",
        "description":
            "கேஃபின் வரம்போடு எடுத்துக்கொள்ளவும். மதுபானம்/புகைபிடிப்பை தவிர்க்கவும், இது கருக்கலைவு மற்றும் வளர்ச்சி பிரச்சனைகளுக்கு வழிவகுக்கும்.",
        "category": "Reproductive and Sexual Health",
        "citation":
            "https://www.cdc.gov/alcohol/fact-sheets/alcohol-use-in-pregnancy.htm",
      },
      {
        "emoji": "🩺",
        "title": "முதற்கட்ட பரிசோதனைகளை திட்டமிடுங்கள்",
        "description":
            "உங்கள் முதல் பரிசோதனை உங்கள் உடல் நிலையை மதிப்பீடு செய்து, உங்கள் குழந்தையின் வளர்ச்சியை உறுதிப்படுத்தும்.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.marchofdimes.org/find-support/topics/pregnancy/prenatal-care-checkups-tests-and-screenings",
      },
      {
        "emoji": "🛌",
        "title": "வெறுமனே ஓய்வெடுங்கள்",
        "description":
            "தளர்ச்சி சாதாரணம் — உங்கள் உடலைக் கேளுங்கள். ஓய்வெடுக்கவும், தேவையானபோது தூங்கவும்.",
        "category": "Sleep Management",
        "citation": "https://www.sleepfoundation.org/pregnancy",
      },
      {
        "emoji": "🚿",
        "title": "நன்கு நீரேற்றம் பெற்றிருங்கள்",
        "description":
            "மலம் கடினமாகாமல் தடுக்கும் வகையில் தினமும் குறைந்தது 8–10 கண்ணாடி தண்ணீர் குடிக்கவும்.",
        "category": "Nutrition and Weight Management",
        "citation":
            "https://americanpregnancy.org/healthy-pregnancy/pregnancy-health-wellness/hydration-during-pregnancy/",
      },
    ],
    'இரண்டாவது காலம்  (வாரம் 14 முதல் வாரம் 27)': [
      {
        "emoji": "🍎",
        "title": "இரும்புச்சத்து அதிகமாக எடுத்துக்கொள்ளுங்கள்",
        "description":
            "செரிக்கும் வகையில் கீரைகள், பயறு வகைகள், மென்மையான இறைச்சிகள் ஆகியவை ரத்த அளவினை அதிகரிக்க உதவும்.",
        "category": "Nutrition and Weight Management",
        "citation": "https://www.ncbi.nlm.nih.gov/books/NBK235584/",
      },
      {
        "emoji": "🧘‍♀️",
        "title": "மென்மையான யோகா அல்லது நடை",
        "description":
            "சற்று உடற்பயிற்சி செய்வது மனநிலை, சக்தி மற்றும் முதுகு வலியை நிவர்த்தி செய்ய உதவும்.",
        "category": "Stress Management, Relaxation, Mental Acuity",
        "citation":
            "https://www.acog.org/womens-health/faqs/exercise-during-pregnancy",
      },
      {
        "emoji": "🧴",
        "title": "தோலை நன்கு ஈரமாக வைத்திருங்கள்",
        "description":
            "இயற்கை எண்ணெய்கள் அல்லது க்ரீம்கள் பயன்படுத்தி தோலை ஈரமாக வைத்து கீறல்கள் வராமல் தடையுங்கள்.",
        "category": "Reproductive and Sexual Health",
        "citation": "https://www.ncbi.nlm.nih.gov/pmc/articles/PMC6548532/",
      },
      {
        "emoji": "🩻",
        "title": "அனாமொலி ஸ்கேன் செய்யுங்கள்",
        "description":
            "18–22 வாரங்களுக்கு இடையில் இந்த ஸ்கேன் உங்கள் குழந்தையின் வளர்ச்சி மற்றும் உடலமைப்பை பரிசோதிக்கும்.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.nhs.uk/pregnancy/your-pregnancy-care/ultrasound-scans/",
      },
      {
        "emoji": "🧠",
        "title": "குழந்தையுடன் பேசுங்கள் மற்றும் வாசிக்கவும்",
        "description":
            "குழந்தை ஒலிகளை கேட்கத் தொடங்குகிறது. பேசுவதும், வாசிப்பதும் உரையாடலையும் மூளை வளர்ச்சியையும் ஊக்குவிக்கும்.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.healthline.com/health/pregnancy/talking-to-baby-in-womb",
      },
      {
        "emoji": "🧼",
        "title": "பற்களுக்கான சுகாதாரத்தை பராமரிக்கவும்",
        "description":
            "ஹார்மோன் மாற்றங்கள் ஈறுகளை நாசமாக்கும். தினமும் துலக்கி, பற்களைக் குறையாமலிருக்க பராமரிக்கவும்.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.cdc.gov/oralhealth/publications/features/pregnancy-and-oral-health.html",
      },
    ],
    'மூன்றாவது காலம்  (வாரம் 28 முதல் வாரம் 40)': [
      {
        "emoji": "👜",
        "title": "மருத்துவமனை பை தயார் செய்யுங்கள்",
        "description":
            "36வது வாரத்திற்குள் தேவையான உடைகள், ஆவணங்கள், குழந்தை துணிகள், சுறுசுறுப்பான உணவுகள் ஆகியவற்றுடன் பையை தயார் செய்யவும்.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.nhs.uk/pregnancy/labour-and-birth/what-happens/hospital-bag/",
      },
      {
        "emoji": "🍽️",
        "title": "நார்சத்து அதிகமுள்ள உணவுகள்",
        "description":
            "மலம் கடினமாகாமல் இருக்க முழுமையான தானியங்கள், பழங்கள் மற்றும் காய்கறிகள் சாப்பிடவும்.",
        "category": "Nutrition and Weight Management",
        "citation":
            "https://www.healthline.com/nutrition/constipation-during-pregnancy",
      },
      {
        "emoji": "🧘‍♀️",
        "title": "மூச்சுத்திறன் பயிற்சி செய்யுங்கள்",
        "description":
            "ஆழமான மூச்சு மற்றும் சுவாச பயிற்சிகள் பிரசவத்திற்கு தயாராக உதவுகின்றன.",
        "category": "Stress Management, Relaxation, Mental Acuity",
        "citation":
            "https://www.lamaze.org/education/comfort-in-labor/relaxation",
      },
      {
        "emoji": "🚫",
        "title": "நீண்ட நேரம் நிற்பதைத் தவிர்க்கவும்",
        "description":
            "நீண்ட நேரம் நிற்பது அல்லது அமர்வது வீக்கம் ஏற்படுத்தலாம். ஓய்வு எடுக்கும்போது கால்களை உயர்த்தி வைக்கவும்.",
        "category": "Medical Reference and Education",
        "citation": "https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7478014/",
      },
      {
        "emoji": "📋",
        "title": "பிறப்புத் திட்டத்தை விவாதிக்கவும்",
        "description":
            "வலி நிவாரணம், பிரசவம், மற்றும் புதிய பிறந்த குழந்தையின் பராமரிப்பு குறித்து மருத்துவருடன் ஆலோசிக்கவும்.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.acog.org/womens-health/faqs/how-to-tell-when-labor-begins",
      },
      {
        "emoji": "🧸",
        "title": "குழந்தைக்கான இடத்தை அமைக்கவும்",
        "description":
            "உங்கள் குழந்தைக்கான சுத்தமாகவும் அமைதியானதும் பாதுகாப்பானதுமான இடத்தை உருவாக்குங்கள். துணி மற்றும் பொருட்களை சுத்தம் செய்யவும்.",
        "category": "Reproductive and Sexual Health",
        "citation":
            "https://www.healthychildren.org/English/ages-stages/prenatal/Pages/Setting-Up-a-Nursery.aspx",
      },
    ],
  };
  final Map<String, List<Map<String, String>>> trimesterTipsKn = {
    'ಮೊದಲ ತ್ರೈಮಾಸಿಕ (ವಾರ 01 ರಿಂದ ವಾರ 13)': [
      {
        "emoji": "💊",
        "title": "ಗರ್ಭಧಾರಣಾ ವಿಟಮಿನ್‌ಗಳನ್ನು ಸೇವಿಸಿ",
        "description":
            "ನೆರೆಯ ನಾಳದ ದೋಷಗಳನ್ನು ತಡೆಯಲು ಮತ್ತು ಪ್ರಾಥಮಿಕ ಬೆಳವಣಿಗೆಗೆ ಸಹಾಯವಾಗಲು ದಿನಕ್ಕೆ 400–800 μg ಫೋಲಿಕ್ ಆಸಿಡ್ ಸೇವಿಸಿ.",
        "category": "Reproductive and Sexual Health",
        "citation": "https://www.cdc.gov/ncbddd/folicacid/index.html",
      },
      {
        "emoji": "🥗",
        "title": "ಚಿಕ್ಕಮಟ್ಟದ ಆಹಾರವನ್ನು ಪದೇಪದೆ ತೆಗೆದುಕೊಳ್ಳಿ",
        "description":
            "ಮಲಬದ್ಧತೆಯನ್ನು ಕಡಿಮೆ ಮಾಡಲು ಚಿಕ್ಕ, ಸರಳ ಆಹಾರವನ್ನು ಖಾಲಿ ಹೊಟ್ಟೆಯಲ್ಲಿ ಸೇವಿಸಿ. ಎಣ್ಣೆ ಅಥವಾ ಮಸಾಲೆ ಆಹಾರವನ್ನು ತಪ್ಪಿಸಿ.",
        "category": "Nutrition and Weight Management",
        "citation":
            "https://www.acog.org/womens-health/faqs/morning-sickness-nausea-and-vomiting-of-pregnancy",
      },
      {
        "emoji": "🚫",
        "title": "ಕಾಫೀನ್ ಮತ್ತು ಮದ್ಯವನ್ನು ಬಿಟ್ಟುಬಿಡಿ",
        "description":
            "ಕಾಫೀನ್ ಸೇವನೆಯನ್ನು ನಿಯಂತ್ರಿಸಿ ಮತ್ತು ಮದ್ಯ/ಧೂಮಪಾನವನ್ನು ಸಂಪೂರ್ಣವಾಗಿ ಬಿಟ್ಟುಬಿಡಿ, ಇದು ಗರ್ಭಸ್ರಾವ ಮತ್ತು ಬೆಳವಣಿಗೆಗೆ ತೊಂದರೆ ಉಂಟುಮಾಡಬಹುದು.",
        "category": "Reproductive and Sexual Health",
        "citation":
            "https://www.cdc.gov/alcohol/fact-sheets/alcohol-use-in-pregnancy.htm",
      },
      {
        "emoji": "🩺",
        "title": "ಮೊದಲನೆಯ ತಪಾಸಣೆಯನ್ನು ಯೋಜಿಸಿ",
        "description":
            "ಮೊದಲ ವೈದ್ಯಕೀಯ ತಪಾಸಣೆ ನಿಮ್ಮ ಆರೋಗ್ಯ ಸ್ಥಿತಿಯನ್ನು ಪರಿಶೀಲಿಸಿ, ಶಿಶುವಿನ ಬೆಳವಣಿಗೆಯನ್ನು ದೃಢಪಡಿಸುತ್ತದೆ.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.marchofdimes.org/find-support/topics/pregnancy/prenatal-care-checkups-tests-and-screenings",
      },
      {
        "emoji": "🛌",
        "title": "ಸರಿಯಾಗಿ ವಿಶ್ರಾಂತಿ ಪಡೆಯಿರಿ",
        "description":
            "ಥಕಲಿಕೆಯು ಸಾಮಾನ್ಯವಾಗಿದೆ — ನಿಮ್ಮ ದೇಹದ ಮಾತನ್ನು ಕೇಳಿ, ನಿದ್ರೆ ಅಥವಾ ವಿಶ್ರಾಂತಿ ತೆಗೆದುಕೊಳ್ಳಿ.",
        "category": "Sleep Management",
        "citation": "https://www.sleepfoundation.org/pregnancy",
      },
      {
        "emoji": "🚿",
        "title": "ನೀರಾರಿದ ಸ್ಥಿತಿಯಲ್ಲಿರಿ",
        "description":
            "ಪ್ರತಿದಿನ 8–10 ಗ್ಲಾಸ್ ನೀರನ್ನು ಸೇವಿಸಿ, ಇದು ಮಲಬದ್ಧತೆ ಮತ್ತು ರಕ್ತ ಸಂಚಲನವನ್ನು ಸುಧಾರಿಸುತ್ತದೆ.",
        "category": "Nutrition and Weight Management",
        "citation":
            "https://americanpregnancy.org/healthy-pregnancy/pregnancy-health-wellness/hydration-during-pregnancy/",
      },
    ],
    'ಎರಡನೇ ತ್ರೈಮಾಸಿಕ (ವಾರ 14 ರಿಂದ ವಾರ 27)': [
      {
        "emoji": "🍎",
        "title": "ಐರನ್ ಹೊಂದಿರುವ ಆಹಾರ ಸೇವಿಸಿ",
        "description":
            "ಸೊಪ್ಪು, ಬೀನ್ಸ್, ಕಲ್ಲುಹಿಟ್ಟು ಮುಂತಾದ ಆಹಾರಗಳು ರಕ್ತದ ಪ್ರಮಾಣವನ್ನು ಹೆಚ್ಚಿಸಲು ಸಹಾಯಕವಾಗಿವೆ.",
        "category": "Nutrition and Weight Management",
        "citation": "https://www.ncbi.nlm.nih.gov/books/NBK235584/",
      },
      {
        "emoji": "🧘‍♀️",
        "title": "ಗರ್ಭಧಾರಣಾ ಯೋಗ ಅಥವಾ ನಡೆಯಿರಿ",
        "description":
            "ತಳಮಳ, ಶಕ್ತಿ ಮತ್ತು ಬೆನ್ನಿನ ನೋವಿಗೆ ಸಹಾಯ ಮಾಡುವ ಮೃದುವಾದ ಚಟುವಟಿಕೆಗಳನ್ನು ಮಾಡಿ. ನೇರವಾಗಿ ಹಾಸಿಗೆ ಮೇಲೆ ಮಲಗಬೇಡಿ.",
        "category": "Stress Management, Relaxation, Mental Acuity",
        "citation":
            "https://www.acog.org/womens-health/faqs/exercise-during-pregnancy",
      },
      {
        "emoji": "🧴",
        "title": "ಚರ್ಮವನ್ನು ತೇವಾಂಶದಲ್ಲಿ ಇರಿಸಿ",
        "description":
            "ಸ್ವಾಭಾವಿಕ ಎಣ್ಣೆಗಳು ಅಥವಾ ಕ್ರಿಮ್‌ಗಳನ್ನು ಬಳಸಿಕೊಂಡು ಚರ್ಮವನ್ನು ತೇವಾಂಶದಲ್ಲಿ ಇಟ್ಟುಕೊಳ್ಳಿ, ಸ್ಟ್ರೆಚ್ ಮಾರ್ಕ್‌ಗಳನ್ನು ತಡೆಯಬಹುದು.",
        "category": "Reproductive and Sexual Health",
        "citation": "https://www.ncbi.nlm.nih.gov/pmc/articles/PMC6548532/",
      },
      {
        "emoji": "🩻",
        "title": "ಅನಾಮಲಿ ಸ್ಕ್ಯಾನ್ ಮಾಡಿಸಿಕೊಳ್ಳಿ",
        "description":
            "18–22 ವಾರಗಳ ನಡುವೆ ಈ ಸ್ಕ್ಯಾನ್‌ ಶಿಶುವಿನ ದೇಹದ ಬೆಳವಣಿಗೆ ಮತ್ತು ಅಂಶಗಳನ್ನು ಪರಿಶೀಲಿಸುತ್ತದೆ.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.nhs.uk/pregnancy/your-pregnancy-care/ultrasound-scans/",
      },
      {
        "emoji": "🧠",
        "title": "ಶಿಶುವಿಗೆ ಮಾತಾಡಿ ಮತ್ತು ಓದಿ",
        "description":
            "ಶಿಶು ಧ್ವನಿಗಳನ್ನು ಕೇಳತೊಡಗುತ್ತದೆ. ಮಾತಾಡುವುದು ಮತ್ತು ಓದುವುದು ಸ್ನೇಹಭಾವನೆ ಮತ್ತು ಮೆದುಳಿನ ಬೆಳವಣಿಗೆಯನ್ನು ಉತ್ತೇಜಿಸುತ್ತದೆ.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.healthline.com/health/pregnancy/talking-to-baby-in-womb",
      },
      {
        "emoji": "🧼",
        "title": "ದಂತ ಹೈಜಿನ್ ಪಾಲಿಸಿ",
        "description":
            "ಹಾರ್ಮೋನಲ್ ಬದಲಾವಣೆಗಳು ಹಲ್ಲುಮೂಳೆ ಶೀತತೆಗೆ ಕಾರಣವಾಗಬಹುದು. ದಿನಕ್ಕೆ ಎರಡೂ ಸಲ ಬ್ರಷ್ ಮಾಡಿ, ಫ್ಲೋಸ್ ಮಾಡಿ.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.cdc.gov/oralhealth/publications/features/pregnancy-and-oral-health.html",
      },
    ],
    'ಮೂರನೇ ತ್ರೈಮಾಸಿಕ (ವಾರ 28 ರಿಂದ ವಾರ 40)': [
      {
        "emoji": "👜",
        "title": "ಆಸ್ಪತ್ರೆಯ ಚೀಲ ಸಿದ್ಧಮಾಡಿಕೊಳ್ಳಿ",
        "description":
            "36ನೇ ವಾರದೊಳಗಾಗಿ ಬಟ್ಟೆ, ಆವಶ್ಯಕ ದಾಖಲೆಗಳು, ಶಿಶು ಬಟ್ಟೆಗಳು, ಉಪಹಾರ ಇತ್ಯಾದಿಗಳನ್ನು ಪ್ಯಾಕ್ ಮಾಡಿ.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.nhs.uk/pregnancy/labour-and-birth/what-happens/hospital-bag/",
      },
      {
        "emoji": "🍽️",
        "title": "ಫೈಬರ್ ಹೊಂದಿರುವ ಆಹಾರ ಸೇವಿಸಿ",
        "description":
            "ಹುಲ್ಲು ಧಾನ್ಯಗಳು, ಹಣ್ಣುಗಳು ಮತ್ತು ತರಕಾರಿಗಳ ಸೇವನೆಯಿಂದ ಮಲಬದ್ಧತೆ ಮತ್ತು ಅಜೀರ್ಣವನ್ನು ಕಡಿಮೆ ಮಾಡಬಹುದು.",
        "category": "Nutrition and Weight Management",
        "citation":
            "https://www.healthline.com/nutrition/constipation-during-pregnancy",
      },
      {
        "emoji": "🧘‍♀️",
        "title": "ಉಸಿರಾಟದ ಅಭ್ಯಾಸ ಮಾಡಿ",
        "description":
            "ಆಳವಾದ ಉಸಿರಾಟ ಮತ್ತು ವಿಶ್ರಾಂತಿ ತಂತ್ರಗಳು ಪ್ರಸವದ ವೇಳೆಗೆ ಉಪಯುಕ್ತವಾಗುತ್ತವೆ.",
        "category": "Stress Management, Relaxation, Mental Acuity",
        "citation":
            "https://www.lamaze.org/education/comfort-in-labor/relaxation",
      },
      {
        "emoji": "🚫",
        "title": "ದೀರ್ಘಕಾಲ ನಿಂತಿರುವುದನ್ನು ತಪ್ಪಿಸಿ",
        "description":
            "ದೀರ್ಘಕಾಲ ನಿಲ್ಲುವುದು ಅಥವಾ ಕುಳಿತಿರುವುದು ಶರೀರದಲ್ಲಿ ಊತ ಉಂಟುಮಾಡಬಹುದು. ಕಾಲುಗಳನ್ನು ಎತ್ತಿ ವಿಶ್ರಾಂತಿ ಪಡೆಯಿರಿ.",
        "category": "Medical Reference and Education",
        "citation": "https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7478014/",
      },
      {
        "emoji": "📋",
        "title": "ಜನನ ಯೋಜನೆಯ ಕುರಿತು ಚರ್ಚಿಸಿ",
        "description":
            "ನೋವು ನಿಯಂತ್ರಣ, ವಿತರಣಾ ವಿಧಾನ, ಶಿಶು ಪಾಲನೆ ಕುರಿತಾಗಿ ವೈದ್ಯರೊಂದಿಗೆ ನಿಮ್ಮ ಆದ್ಯತೆಗಳನ್ನು ಹಂಚಿಕೊಳ್ಳಿ.",
        "category": "Medical Reference and Education",
        "citation":
            "https://www.acog.org/womens-health/faqs/how-to-tell-when-labor-begins",
      },
      {
        "emoji": "🧸",
        "title": "ಶಿಶುವಿಗಾಗಿ ಸ್ಥಳ ಸಿದ್ಧಪಡಿಸಿ",
        "description":
            "ಶುದ್ಧ, ಶಾಂತ, ಸುರಕ್ಷಿತ ನಿದ್ರಾ ಪ್ರದೇಶವನ್ನು ತಯಾರಿಸಿ. ಬಟ್ಟೆ ಮತ್ತು ಉಪಕರಣಗಳನ್ನು ಸ್ವಚ್ಛಗೊಳಿಸಿ.",
        "category": "Reproductive and Sexual Health",
        "citation":
            "https://www.healthychildren.org/English/ages-stages/prenatal/Pages/Setting-Up-a-Nursery.aspx",
      },
    ],
  };

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  /* ──────────────────────────  HELPERS  ────────────────────────── */

  Map<String, List<Map<String, String>>> _chooseMap(String lang) {
    switch (lang) {
      case 'hi':
        return trimesterTipsHi;
      case 'ta':
        return trimesterTipsTa;
      case 'kn':
        return trimesterTipsKn;
      case 'te':
        return trimesterTipsTe;
      default:
        return trimesterTips; // English
    }
  }

  Future<void> _speak(
    Map<String, List<Map<String, String>>> tipsMap,
    String lang,
  ) async {
    if (_isSpeaking) {
      await _flutterTts.stop();
      setState(() => _isSpeaking = false);
      return;
    }

    final buffer = StringBuffer();
    for (final tip in tipsMap[_selectedTrimester] ?? []) {
      buffer.write('${tip['title']}. ${tip['description']}. ');
    }

    await _configureTts(lang);
    await _flutterTts.speak(buffer.toString());
  }

  Future<void> _configureTts(String lang) async {
    const locales = {
      'hi': 'hi-IN',
      'ta': 'ta-IN',
      'kn': 'kn-IN',
      'te': 'te-IN',
      'en': 'en-US',
    };

    await _flutterTts.setLanguage(locales[lang] ?? 'en-US');
    await _flutterTts.setSpeechRate(0.45);

    _flutterTts.setStartHandler(() => setState(() => _isSpeaking = true));
    _flutterTts.setCompletionHandler(() => setState(() => _isSpeaking = false));
    _flutterTts.setErrorHandler((_) => setState(() => _isSpeaking = false));
  }

  ButtonStyle _btnStyle(bool active) => ElevatedButton.styleFrom(
    backgroundColor: active ? const Color(0xFFFF3D7F) : Colors.grey.shade300,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
  );
  @override
  Widget build(BuildContext context) {
    // 🔑 this is the one‑liner that rebuilds the whole screen whenever the user picks a new language.
    final langCode = context.watch<LanguageProvider>().locale.languageCode;

    final tipsMap = _chooseMap(langCode);

    // keep the selected trimester valid if the map changed (e.g., different key wording in another language)
    if (!tipsMap.containsKey(_selectedTrimester)) {
      _selectedTrimester = tipsMap.keys.first;
    }

    final tips = tipsMap[_selectedTrimester] ?? [];

    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: const EdgeInsets.only(bottom: 0),
        children: [
          const SizedBox(height: 150),
          _hero(),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _actionBtn(
                label: 'Listen',
                icon: Icons.volume_up,
                onTap: () => _speak(tipsMap, langCode),
                active: !_isSpeaking,
              ),
              const SizedBox(width: 16),
              _actionBtn(
                label: 'Stop',
                icon: Icons.stop_circle,
                onTap: () async {
                  await _flutterTts.stop();
                  setState(() => _isSpeaking = false);
                },
                active: _isSpeaking,
              ),
            ],
          ),
          const SizedBox(height: 16),
          _trimesterDropdown(tipsMap.keys.toList()),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(children: tips.map(_tipCard).toList()),
          ),
        ],
      ),
    );
  }

  /* ──────────────────────────  WIDGETS  ────────────────────────── */

  Widget _hero() => Stack(
    children: [
      Image.asset(
        'assets/week_images/tips_hero.png',
        width: double.infinity,
        fit: BoxFit.cover,
      ),
      Positioned(
        top: 64,
        right: 16,
        child: IconButton(
          tooltip: 'Medical references',
          icon: const Icon(Icons.info_outline, color: Color(0xFFFF4E9B)),
          onPressed: _showRefs,
        ),
      ),
    ],
  );

  Widget _actionBtn({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
    required bool active,
  }) => ElevatedButton.icon(
    onPressed: onTap,
    style: _btnStyle(active),
    icon: Icon(icon, size: 20, color: active ? Colors.white : Colors.black87),
    label: Text(
      label,
      style: TextStyle(
        color: active ? Colors.white : Colors.black87,
        fontWeight: FontWeight.w600,
      ),
    ),
  );

  Widget _trimesterDropdown(List<String> labels) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: DropdownButtonFormField<String>(
      value: _selectedTrimester,
      isExpanded: true,
      items:
          labels
              .map(
                (l) => DropdownMenuItem<String>(
                  value: l,
                  child: Text(
                    l,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              )
              .toList(),
      onChanged: (v) {
        if (v != null) {
          _flutterTts.stop();
          setState(() {
            _selectedTrimester = v;
            _isSpeaking = false;
          });
        }
      },
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.pink.shade50,
        labelText: 'Select Trimester',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );

  Widget _tipCard(Map<String, String> tip) => Container(
  margin: const EdgeInsets.symmetric(vertical: 8),
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: Colors.pink.shade50,
    borderRadius: BorderRadius.circular(14),
    boxShadow: [
      BoxShadow(
        color: Colors.pink.shade100.withOpacity(0.25),
        blurRadius: 6,
        offset: const Offset(0, 3),
      ),
    ],
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        '${tip['emoji']}  ${tip['title']}',
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 6),
      Text(
        tip['description'] ?? '',
        style: const TextStyle(fontSize: 15.5, height: 1.5),
      ),
      if (tip.containsKey('category')) ...[
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.pink.shade100,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            'Category: ${tip['category']}',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ),
      ],
      if (tip.containsKey('citation')) ...[
        const SizedBox(height: 10),
        InkWell(
          onTap: () async {
            final url = Uri.parse(tip['citation']!);
            if (await canLaunchUrl(url)) {
              await launchUrl(url, mode: LaunchMode.externalApplication);
            }
          },
          child: Row(
            children: const [
              Icon(Icons.open_in_new, size: 16, color: Colors.blue),
              SizedBox(width: 6),
              Text(
                'Source',
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 14,
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
        ),
      ],
    ],
  ),
);
  void _showRefs() => showDialog(
    context: context,
    builder:
        (_) => AlertDialog(
          title: const Text('Medical References'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "These tips are curated based on guidelines from reputable medical organizations and have been reviewed by a certified gynecologist for general accuracy.",
                style: TextStyle(color: Colors.black87),
              ),
              _ref(
                'WHO – Pregnancy',
                'https://www.who.int/news-room/fact-sheets/detail/pregnancy',
              ),
              _ref(
                'ACOG – Women\'s health',
                'https://www.acog.org/womens-health',
              ),
              _ref('NHS – Pregnancy guide', 'https://www.nhs.uk/pregnancy/'),
              _ref(
                'American College of Obstetricians and Gynecologists (ACOG) – Pregnancy Topics',
                'https://www.acog.org/womens-health/pregnancy',
              ),
              _ref(
                'Centers for Disease Control and Prevention (CDC) – Pregnancy',
                'https://www.cdc.gov/pregnancy/index.html',
              ),
              _ref(
                'Cleveland Clinic – Your Pregnancy Guide',
                'https://my.clevelandclinic.org/health/articles/pregnancy',
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('CLOSE'),
            ),
          ],
        ),
  );

  Widget _ref(String title, String url) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: GestureDetector(
      onTap:
          () => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.blue,
          decoration: TextDecoration.underline,
        ),
      ),
    ),
  );
}

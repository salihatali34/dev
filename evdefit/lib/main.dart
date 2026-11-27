
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const EvdeFitApp());
}

const Color bgColor = Color(0xFF101210);
const Color cardColor = Color(0xFF1C211D);
const Color greenColor = Color(0xFFB7F56A);
const Color mutedColor = Color(0xFF929B91);

class EvdeFitApp extends StatelessWidget {
  const EvdeFitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EvdeFit',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bgColor,
        colorScheme: ColorScheme.fromSeed(
          seedColor: greenColor,
          brightness: Brightness.dark,
          surface: bgColor,
        ),
        fontFamily: 'Roboto',
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomePage(),
    ExercisesPage(),
    CoachPage(),
    PlanPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        backgroundColor: const Color(0xFF191D19),
        indicatorColor: greenColor.withValues(alpha: 0.16),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: greenColor),
            label: 'Ana Sayfa',
          ),
          NavigationDestination(
            icon: Icon(Icons.fitness_center_outlined),
            selectedIcon: Icon(Icons.fitness_center, color: greenColor),
            label: 'Egzersiz',
          ),
          NavigationDestination(
            icon: Icon(Icons.smart_toy_outlined),
            selectedIcon: Icon(Icons.smart_toy, color: greenColor),
            label: 'AI Koç',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month, color: greenColor),
            label: 'Programım',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: greenColor),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// ORTAK BAŞLIK

class PageHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const PageHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 27,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style: const TextStyle(
            color: mutedColor,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

// ANA SAYFA

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'EVDEFIT',
                      style: TextStyle(
                        color: greenColor,
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                        letterSpacing: 3,
                      ),
                    ),
                    SizedBox(height: 7),
                    Text(
                      'Merhaba! 👋',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Bugün hedeflerine yaklaşma günü.',
                      style: TextStyle(color: mutedColor),
                    ),
                  ],
                ),
              ),
              CircleAvatar(
                radius: 25,
                backgroundColor: cardColor,
                child: Icon(
                  Icons.person,
                  color: greenColor,
                  size: 28,
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          // GÜNLÜK İLERLEME

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF263A24),
                  Color(0xFF19221A),
                ],
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: greenColor.withValues(alpha: 0.15),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'HAFTALIK HEDEFİN',
                  style: TextStyle(
                    color: greenColor,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '0',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: 8, left: 6),
                      child: Text(
                        '/ 4 antrenman',
                        style: TextStyle(color: mutedColor),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: const LinearProgressIndicator(
                    value: 0,
                    minHeight: 8,
                    backgroundColor: Color(0xFF394339),
                    valueColor: AlwaysStoppedAnimation(greenColor),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'İlk antrenmanını tamamlayarak başla!',
                  style: TextStyle(fontSize: 12, color: Colors.white70),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          const SectionTitle(title: 'Bugünkü antrenmanın'),

          const SizedBox(height: 13),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        color: greenColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.fitness_center,
                        color: greenColor,
                        size: 27,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Antrenmanını planla',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Sana uygun bir program oluştur.',
                            style: TextStyle(
                              color: mutedColor,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: greenColor,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      'Antrenmana başla',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          const SectionTitle(title: 'Hızlı erişim'),

          const SizedBox(height: 13),

          Row(
            children: const [
              Expanded(
                child: QuickCard(
                  icon: Icons.smart_toy_outlined,
                  title: 'AI Antrenör',
                  subtitle: 'Sana özel destek',
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: QuickCard(
                  icon: Icons.play_circle_outline,
                  title: 'Egzersizler',
                  subtitle: 'Hareketleri keşfet',
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          const SectionTitle(title: 'Günlük su takibi'),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.water_drop,
                  color: Color(0xFF55B8FF),
                  size: 35,
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '0 / 8 bardak',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Su tüketimini takip et.',
                        style: TextStyle(
                          color: mutedColor,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.add_circle_outline, color: greenColor),
              ],
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

// EGZERSİZLER

// Favoriler egzersiz ve profil ekranları arasında ortak tutulur.
final ValueNotifier<Set<String>> favoriteExercises =
    ValueNotifier<Set<String>>({});
class ExercisesPage extends StatefulWidget {
  const ExercisesPage({super.key});

  @override
  State<ExercisesPage> createState() => _ExercisesPageState();
}

class _ExercisesPageState extends State<ExercisesPage> {
  final TextEditingController searchController = TextEditingController();

  String selectedCategory = 'Tümü';

  final List<String> categories = [
    'Tümü', 'Göğüs', 'Sırt', 'Omuz', 'Kol',
    'Bacak', 'Karın', 'Kardiyo', 'Esneme'
  ];

  final List<Map<String, dynamic>> exercises = [
    {
      'name': 'Şınav',
      'english': 'Push Up',
      'category': 'Göğüs',
      'equipment': 'Ekipmansız',
      'level': 'Başlangıç',
      'duration': '10 dk',
      'description': 'Göğüs, omuz ve arka kol kaslarını çalıştırır.',
      'steps': [
        'Ellerini omuz genişliğinde yere yerleştir.',
        'Vücudunu başından topuklarına kadar düz tut.',
        'Dirseklerini kontrollü şekilde bükerek alçal.',
        'Yukarı doğru iterek başlangıç pozisyonuna dön.'
      ],
    },
    {
      'name': 'Bench Press',
      'english': 'Barbell Bench Press',
      'category': 'Göğüs',
      'equipment': 'Barbell ve sehpa',
      'level': 'Orta',
      'duration': '15 dk',
      'description': 'Göğüs kaslarının gelişmesine yardımcı olur.',
      'steps': [
        'Sehpaya sırt üstü uzan.',
        'Barı omuz genişliğinden biraz daha geniş tut.',
        'Barı kontrollü şekilde göğsüne indir.',
        'Kontrollü şekilde yukarı it.'
      ],
    },
    {
      'name': 'Dumbbell Fly',
      'english': 'Dumbbell Chest Fly',
      'category': 'Göğüs',
      'equipment': 'Dambıl',
      'level': 'Orta',
      'duration': '10 dk',
      'description': 'Göğüs kaslarını esneterek çalıştırır.',
      'steps': [
        'Sehpaya uzan ve dambılları yukarı kaldır.',
        'Dirseklerini hafif bükülü tut.',
        'Kollarını kontrollü şekilde yanlara aç.',
        'Tekrar başlangıç pozisyonuna dön.'
      ],
    },
    {
      'name': 'Lat Pulldown',
      'english': 'Lat Pulldown',
      'category': 'Sırt',
      'equipment': 'Lat pulldown makinesi',
      'level': 'Başlangıç',
      'duration': '12 dk',
      'description': 'Kanat ve sırt kaslarını çalıştırır.',
      'steps': [
        'Makineye otur ve barı kavra.',
        'Göğsünü dik tut.',
        'Barı üst göğsüne doğru çek.',
        'Yavaşça başlangıç pozisyonuna dön.'
      ],
    },
    {
      'name': 'Barbell Row',
      'english': 'Bent Over Row',
      'category': 'Sırt',
      'equipment': 'Barbell',
      'level': 'Orta',
      'duration': '12 dk',
      'description': 'Sırt ve üst gövde kaslarını çalıştırır.',
      'steps': [
        'Barı kavra ve kalçanı geriye gönder.',
        'Sırtını nötr pozisyonda tut.',
        'Barı gövdene doğru çek.',
        'Kontrollü şekilde indir.'
      ],
    },
    {
      'name': 'Shoulder Press',
      'english': 'Dumbbell Shoulder Press',
      'category': 'Omuz',
      'equipment': 'Dambıl',
      'level': 'Orta',
      'duration': '10 dk',
      'description': 'Omuz kaslarını güçlendirmeye yardımcı olur.',
      'steps': [
        'Dambılları omuz hizasında tut.',
        'Karın kaslarını sık.',
        'Ağırlıkları kontrollü şekilde yukarı it.',
        'Yavaşça omuz hizasına indir.'
      ],
    },
    {
      'name': 'Lateral Raise',
      'english': 'Dumbbell Lateral Raise',
      'category': 'Omuz',
      'equipment': 'Dambıl',
      'level': 'Başlangıç',
      'duration': '10 dk',
      'description': 'Yan omuz kaslarını çalıştırır.',
      'steps': [
        'Dambılları yanlarında tut.',
        'Dirseklerini hafif bük.',
        'Kollarını omuz hizasına kadar kaldır.',
        'Yavaşça aşağı indir.'
      ],
    },
    {
      'name': 'Biceps Curl',
      'english': 'Dumbbell Biceps Curl',
      'category': 'Kol',
      'equipment': 'Dambıl',
      'level': 'Başlangıç',
      'duration': '10 dk',
      'description': 'Ön kol ve biceps kaslarını çalıştırır.',
      'steps': [
        'Dambılları avuç içlerin öne bakacak şekilde tut.',
        'Dirseklerini gövdene yakın tut.',
        'Dambılları omuzlarına doğru kaldır.',
        'Kontrollü şekilde indir.'
      ],
    },
    {
      'name': 'Triceps Pushdown',
      'english': 'Cable Triceps Pushdown',
      'category': 'Kol',
      'equipment': 'Kablo makinesi',
      'level': 'Başlangıç',
      'duration': '10 dk',
      'description': 'Arka kol kaslarını çalıştırır.',
      'steps': [
        'Kablo aparatını kavra.',
        'Dirseklerini gövdene yakın tut.',
        'Kollarını aşağı doğru uzat.',
        'Kontrollü şekilde başlangıca dön.'
      ],
    },
    {
      'name': 'Squat',
      'english': 'Bodyweight Squat',
      'category': 'Bacak',
      'equipment': 'Ekipmansız',
      'level': 'Başlangıç',
      'duration': '10 dk',
      'description': 'Bacak ve kalça kaslarını çalıştırır.',
      'steps': [
        'Ayaklarını omuz genişliğinde aç.',
        'Kalçanı geriye ve aşağıya gönder.',
        'Dizlerini ayak yönünde tut.',
        'Topuklarından güç alarak ayağa kalk.'
      ],
    },
    {
      'name': 'Leg Press',
      'english': 'Leg Press',
      'category': 'Bacak',
      'equipment': 'Leg press makinesi',
      'level': 'Başlangıç',
      'duration': '12 dk',
      'description': 'Ön bacak ve kalça kaslarını çalıştırır.',
      'steps': [
        'Makineye sırtını yaslayarak otur.',
        'Ayaklarını platforma yerleştir.',
        'Platformu kontrollü şekilde it.',
        'Dizlerini kilitlemeden başlangıca dön.'
      ],
    },
    {
      'name': 'Walking Lunge',
      'english': 'Walking Lunge',
      'category': 'Bacak',
      'equipment': 'Ekipmansız',
      'level': 'Orta',
      'duration': '10 dk',
      'description': 'Bacak, kalça ve denge gelişimine yardımcı olur.',
      'steps': [
        'Dik şekilde ayakta dur.',
        'Bir ayağınla öne doğru adım at.',
        'Kontrollü şekilde iki dizini bük.',
        'Diğer ayağınla devam et.'
      ],
    },
    {
      'name': 'Plank',
      'english': 'Forearm Plank',
      'category': 'Karın',
      'equipment': 'Ekipmansız',
      'level': 'Başlangıç',
      'duration': '5 dk',
      'description': 'Karın ve gövde stabilizasyonunu çalıştırır.',
      'steps': [
        'Dirseklerini omuzlarının altına yerleştir.',
        'Ayak parmaklarından destek al.',
        'Vücudunu düz bir çizgide tut.',
        'Nefesini tutmadan pozisyonu koru.'
      ],
    },
    {
      'name': 'Crunch',
      'english': 'Abdominal Crunch',
      'category': 'Karın',
      'equipment': 'Ekipmansız',
      'level': 'Başlangıç',
      'duration': '5 dk',
      'description': 'Karın kaslarını çalıştırır.',
      'steps': [
        'Sırt üstü uzan ve dizlerini bük.',
        'Ellerini göğsünde veya başının yanında tut.',
        'Omuzlarını hafifçe yerden kaldır.',
        'Kontrollü şekilde geri in.'
      ],
    },
    {
      'name': 'Mountain Climber',
      'english': 'Mountain Climber',
      'category': 'Kardiyo',
      'equipment': 'Ekipmansız',
      'level': 'Orta',
      'duration': '5 dk',
      'description': 'Kardiyovasküler kondisyon ve gövde kontrolünü çalıştırır.',
      'steps': [
        'Şınav pozisyonuna geç.',
        'Bir dizini göğsüne doğru çek.',
        'Bacaklarını kontrollü şekilde değiştir.',
        'Hareketi uygun tempoda sürdür.'
      ],
    },
    {
      'name': 'Jumping Jack',
      'english': 'Jumping Jack',
      'category': 'Kardiyo',
      'equipment': 'Ekipmansız',
      'level': 'Başlangıç',
      'duration': '5 dk',
      'description': 'Tüm vücudu hareketlendiren kardiyo egzersizidir.',
      'steps': [
        'Ayakların bitişik, kolların yanlarda başla.',
        'Zıplayarak ayaklarını aç.',
        'Aynı anda kollarını yukarı kaldır.',
        'Tekrar başlangıç pozisyonuna dön.'
      ],
    },
    {
      'name': 'Koşu',
      'english': 'Running',
      'category': 'Kardiyo',
      'equipment': 'Koşu bandı veya açık alan',
      'level': 'Her seviye',
      'duration': '20 dk',
      'description': 'Dayanıklılık ve kardiyovasküler kondisyon çalışması.',
      'steps': [
        'Uygun tempoda ısınarak başla.',
        'Konuşabilecek kadar rahat bir tempo seç.',
        'Duruşunu dik ve rahat tut.',
        'Temponu kademeli olarak düşürerek bitir.'
      ],
    },
    {
      'name': 'Jump Rope',
      'english': 'Jump Rope',
      'category': 'Kardiyo',
      'equipment': 'Atlama ipi',
      'level': 'Orta',
      'duration': '5 dk',
      'description': 'Koordinasyon ve kardiyo çalışması.',
      'steps': [
        'İpi arkanda tutarak başla.',
        'Dirseklerini gövdene yakın tut.',
        'Küçük sıçramalarla ipi üzerinden geçir.',
        'Kontrollü bir ritim yakala.'
      ],
    },
    {
      'name': 'Child Pose',
      'english': 'Child Pose',
      'category': 'Esneme',
      'equipment': 'Mat',
      'level': 'Başlangıç',
      'duration': '3 dk',
      'description': 'Dinlenme ve hafif esneme hareketidir.',
      'steps': [
        'Dizlerinin üzerine otur.',
        'Kalçanı topuklarına doğru yaklaştır.',
        'Kollarını öne doğru uzat.',
        'Rahat nefes alarak pozisyonu koru.'
      ],
    },
    {
      'name': 'Cat Cow',
      'english': 'Cat Cow Stretch',
      'category': 'Esneme',
      'equipment': 'Mat',
      'level': 'Başlangıç',
      'duration': '3 dk',
      'description': 'Omurga hareketliliği için kullanılan bir egzersizdir.',
      'steps': [
        'Ellerin ve dizlerin üzerinde pozisyon al.',
        'Nefes verirken sırtını yukarı yuvarla.',
        'Nefes alırken sırtını kontrollü şekilde aşağı bırak.',
        'Hareketi yavaşça tekrarla.'
      ],
    },
  ];

  List<Map<String, dynamic>> get filteredExercises {
    return exercises.where((exercise) {
      final matchesCategory = selectedCategory == 'Tümü' ||
          exercise['category'] == selectedCategory;

      final query = searchController.text.toLowerCase();

      final matchesSearch =
          exercise['name'].toString().toLowerCase().contains(query) ||
          exercise['english'].toString().toLowerCase().contains(query) ||
          exercise['category'].toString().toLowerCase().contains(query);

      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void showExerciseDetail(Map<String, dynamic> exercise) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.75,
          maxChildSize: 0.92,
          builder: (context, controller) {
            return ListView(
              controller: controller,
              padding: const EdgeInsets.all(24),
              children: [
                Center(
                  child: Container(
                    width: 42,
                    height: 5,
                    decoration: BoxDecoration(
                      color: mutedColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  height: 180,
                  decoration: BoxDecoration(
                    color: const Color(0xFF29352A),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.play_circle_outline,
                      size: 65,
                      color: greenColor,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  exercise['name'],
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  exercise['english'],
                  style: const TextStyle(color: mutedColor),
                ),
                const SizedBox(height: 18),
                Text(
                  exercise['description'],
                  style: const TextStyle(height: 1.5),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Hareket bilgileri',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text('Kas grubu: ${exercise['category']}'),
                Text('Ekipman: ${exercise['equipment']}'),
                Text('Seviye: ${exercise['level']}'),
                Text('Tahmini süre: ${exercise['duration']}'),
                const SizedBox(height: 22),
                const Text(
                  'Nasıl yapılır?',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                ...List.generate(
                  (exercise['steps'] as List).length,
                  (index) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 13,
                          backgroundColor: greenColor.withValues(alpha: 0.15),
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(
                              color: greenColor,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            exercise['steps'][index],
                            style: const TextStyle(height: 1.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Hareketleri kontrollü yap. Ağrı veya rahatsızlık '
                  'hissedersen egzersizi durdur.',
                  style: TextStyle(
                    color: mutedColor,
                    fontSize: 12,
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = filteredExercises;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const PageHeader(
                  title: 'Egzersizler',
                  subtitle: 'Hareketleri keşfet ve kendini geliştir.',
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Hareket ara...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: cardColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 17),
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final selected = selectedCategory == category;

                      return ChoiceChip(
                        label: Text(category),
                        selected: selected,
                        onSelected: (_) {
                          setState(() => selectedCategory = category);
                        },
                        selectedColor: greenColor,
                        backgroundColor: cardColor,
                        labelStyle: TextStyle(
                          color: selected ? Colors.black : Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        side: BorderSide.none,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Text(
              '${filtered.length} egzersiz bulundu',
              style: const TextStyle(color: mutedColor, fontSize: 12),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Text(
                      'Aramana uygun egzersiz bulunamadı.',
                      style: TextStyle(color: mutedColor),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 5, 20, 20),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final exercise = filtered[index];

                      return InkWell(
                        onTap: () => showExerciseDetail(exercise),
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: cardColor,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 55,
                                height: 55,
                                decoration: BoxDecoration(
                                  color: greenColor.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                child: const Icon(
                                  Icons.fitness_center,
                                  color: greenColor,
                                  size: 26,
                                ),
                              ),
                              const SizedBox(width: 13),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      exercise['name'],
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      '${exercise['category']} • ${exercise['level']}',
                                      style: const TextStyle(
                                        color: mutedColor,
                                        fontSize: 11,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      exercise['equipment'],
                                      style: const TextStyle(
                                        color: mutedColor,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                           
                              ValueListenableBuilder<Set<String>>(
                                valueListenable: favoriteExercises,
                                builder: (context, favorites, _) {
                                  final isFavorite =
                                      favorites.contains(exercise['name']);
                                  return IconButton(
                                    tooltip: isFavorite
                                        ? 'Favorilerden çıkar'
                                        : 'Favorilere ekle',
                                    onPressed: () {
                                      final updated = Set<String>.from(favorites);
                                      if (isFavorite) {
                                        updated.remove(exercise['name']);
                                      } else {
                                        updated.add(exercise['name']);
                                      }
                                      favoriteExercises.value = updated;
                                    },
                                    icon: Icon(
                                      isFavorite
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: isFavorite
                                          ? Colors.redAccent
                                          : mutedColor,
                                      size: 25,
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// AI ANTRENÖR

class CoachPage extends StatelessWidget {
  const CoachPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PageHeader(
              title: 'AI Antrenör',
              subtitle: 'Kişisel fitness asistanın.',
            ),
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: greenColor.withValues(alpha: 0.15),
                ),
              ),
              child: const Column(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: Color(0xFF35432F),
                    child: Icon(
                      Icons.smart_toy,
                      color: greenColor,
                      size: 35,
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Merhaba! Ben EvdeFit AI.',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Hedeflerini anlat. Sana uygun antrenman '
                    'programını birlikte oluşturalım.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: mutedColor,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const SectionTitle(title: 'Neler sorabilirsin?'),
            const SizedBox(height: 13),
            const SuggestionTile(
              text: 'Bana kas geliştirme programı hazırla.',
            ),
            const SuggestionTile(
              text: 'Evde ekipmansız nasıl çalışabilirim?',
            ),
            const SuggestionTile(
              text: 'Kardiyo antrenmanı öner.',
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Mesajını yaz...',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'AI bağlantısı sonraki geliştirme aşamasında eklenecek.',
                          ),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.send_rounded,
                      color: greenColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// PROGRAMIM

class PlanPage extends StatelessWidget {
  const PlanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const PageHeader(
            title: 'Programım',
            subtitle: 'Antrenman takvimini yönet.',
          ),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.calendar_month,
                  size: 45,
                  color: greenColor,
                ),
                SizedBox(height: 14),
                Text(
                  'Henüz programın yok.',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'AI Antrenör ile sana özel bir program '
                  'hazırlayabilir veya kendin oluşturabilirsin.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: mutedColor),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const SectionTitle(title: 'Antrenman türleri'),
          const SizedBox(height: 13),
          const SuggestionTile(text: 'Evde antrenman'),
          const SuggestionTile(text: 'Fitness salonu'),
          const SuggestionTile(text: 'Kardiyo programı'),
        ],
      ),
    );
  }
}

// PROFİL

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const PageHeader(
            title: 'Profilim',
            subtitle: 'Hesabını ve tercihlerini yönet.',
          ),
          const SizedBox(height: 25),
          const CircleAvatar(
            radius: 42,
            backgroundColor: cardColor,
            child: Icon(
              Icons.person,
              size: 45,
              color: greenColor,
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'EvdeFit Kullanıcısı',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 25),
          const ProfileTile(
            icon: Icons.person_outline,
            title: 'Kişisel bilgiler',
          ),

ProfileTile(
            icon: Icons.favorite,
            title: 'Favorilerim',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const FavoritesPage(),
                ),
              );
            },
          ),

          const ProfileTile(
            icon: Icons.flag_outlined,
            title: 'Fitness hedeflerim',
          ),
          const ProfileTile(
            icon: Icons.notifications_outlined,
            title: 'Bildirim ayarları',
          ),
          const ProfileTile(
            icon: Icons.workspace_premium_outlined,
            title: 'Premium üyelik',
          ),
          const ProfileTile(
            icon: Icons.settings_outlined,
            title: 'Uygulama ayarları',
          ),
          ProfileTile(
            icon: Icons.privacy_tip_outlined,
            title: 'Gizlilik ve KVKK bilgileri',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PrivacyInfoPage()),
            ),
          ),
          ProfileTile(
            icon: Icons.description_outlined,
            title: 'Kullanım koşulları',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TermsInfoPage()),
            ),
          ),
          ProfileTile(
            icon: Icons.health_and_safety_outlined,
            title: 'Egzersiz güvenliği',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ExerciseSafetyPage()),
            ),
          ),
          ProfileTile(
            icon: Icons.support_agent_outlined,
            title: 'İletişim ve destek',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SupportInfoPage()),
            ),
          ),
          ProfileTile(
            icon: Icons.delete_forever_outlined,
            title: 'Bu cihazdaki uygulama verilerini temizle',
            onTap: () => showDialog<void>(
              context: context,
              builder: (dialogContext) => AlertDialog(
                title: const Text('Uygulama verilerini temizle?'),
                content: const Text(
                  'Bu prototipte favori egzersizler cihaz belleğinden silinir. '
                  'Henüz kullanıcı hesabı veya sunucu verisi bulunmadığı için '
                  'bu işlem bir hesap silme talebi değildir. Uygulamayı '
                  'kaldırmak da cihazdaki uygulama verilerini temizleyebilir.',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text('Vazgeç'),
                  ),
                  FilledButton(
                    onPressed: () {
                      favoriteExercises.value = <String>{};
                      Navigator.pop(dialogContext);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Favoriler temizlendi.')),
                      );
                    },
                    child: const Text('Temizle'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// FAVORİLER SAYFASI

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        title: const Text('Favorilerim'),
      ),
      body: SafeArea(
        child: ValueListenableBuilder<Set<String>>(
          valueListenable: favoriteExercises,
          builder: (context, favorites, _) {
            final items = favorites.toList()..sort();

            if (items.isEmpty) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.favorite_border,
                        color: mutedColor,
                        size: 54,
                      ),
                      SizedBox(height: 14),
                      Text(
                        'Henüz favori egzersizin yok.',
                        style: TextStyle(
                          color: mutedColor,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Egzersizler bölümündeki kalp simgesine dokunarak '
                        'hareket ekleyebilirsin.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: mutedColor),
                      ),
                    ],
                  ),
                ),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final name = items[index];
                return Container(
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.fitness_center,
                      color: greenColor,
                    ),
                    title: Text(
                      name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    trailing: IconButton(
                      tooltip: 'Favorilerden çıkar',
                      icon: const Icon(
                        Icons.favorite,
                        color: Colors.redAccent,
                      ),
                      onPressed: () {
                        final updated = Set<String>.from(favorites)
                          ..remove(name);
                        favoriteExercises.value = updated;
                      },
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}


// YASAL BILGILENDIRME EKRANLARI
// Bu metinler prototip taslagidir; yayin oncesi gercek veri akisina,
// veri sorumlusu bilgilerine ve guncel mevzuata gore tamamlanmalidir.

class PrivacyInfoPage extends StatelessWidget {
  const PrivacyInfoPage({super.key});

  @override
  Widget build(BuildContext context) => const InfoDocumentPage(
        title: 'Gizlilik ve KVKK',
        sections: [
          InfoSection(
            heading: 'Önemli bilgi',
            body: 'Bu ekran, mevcut EvdeFit prototipinin teknik davranışını açıklar; '
                'yayın için nihai KVKK aydınlatma metni değildir. Uygulamayı sunan '
                'gerçek kişi veya işletmenin adı, iletişim bilgileri ve yayın sürümündeki '
                'veri akışları belirlenmeden bu metin yasal aydınlatma yerine kullanılamaz.',
          ),
          InfoSection(
            heading: 'Bu prototipte hangi bilgiler kullanılıyor?',
            body: 'İncelenen bu sürümde kullanıcı hesabı, kayıt/giriş, sunucuya veri '
                'gönderimi, bulut senkronizasyonu veya ödeme altyapısı bulunmamaktadır. '
                'Favori egzersizler uygulama açıkken cihaz belleğinde tutulur; uygulama '
                'kapatıldığında kalıcı saklama garantisi yoktur. Bu sürümde favoriler '
                'dışında bir profil/veri saklama altyapısı doğrulanmamıştır.',
          ),
          InfoSection(
            heading: 'Veriler hangi amaçla kullanılır?',
            body: 'Mevcut prototipte favori egzersiz seçimi yalnızca uygulama arayüzünde '
                'favori listesini göstermek için kullanılır. Analitik, reklam, konum, '
                'sağlık sensörü, bulut veya üçüncü taraf izleme entegrasyonu bu sürümde '
                'doğrulanmamıştır. Sonradan eklenecek her özellik için amaç ve veri akışı '
                'ayrıca değerlendirilmelidir.',
          ),
          InfoSection(
            heading: 'Aktarım, saklama ve güvenlik',
            body: 'Bu prototipte favori listesi uygulama belleğinde tutulduğu için '
                'sunucuya aktarım yapılmaz. Üretim sürümünde analitik, çökme raporu, '
                'bulut, destek veya ödeme sağlayıcısı eklenirse alıcı grupları, aktarım '
                'amaçları, saklama süreleri ve güvenlik önlemleri gerçek entegrasyonlara '
                'göre açıkça yazılmalıdır.',
          ),
          InfoSection(
            heading: 'KVKK kapsamındaki haklar',
            body: '6698 sayılı Kanun kapsamındaki haklar; kişisel veri işlenip '
                'işlenmediğini öğrenme, bilgi talep etme, işleme amacını ve amaca uygun '
                'kullanımı öğrenme, aktarılan üçüncü kişileri bilme, eksik/yanlış verilerin '
                'düzeltilmesini ve şartları varsa silinmesini/yok edilmesini isteme, '
                'işlemlerin aktarılan kişilere bildirilmesini isteme, münhasıran otomatik '
                'analiz sonucu aleyhe bir sonuca itiraz etme ve kanuna aykırı işleme '
                'nedeniyle zararın giderilmesini talep etme haklarını kapsar.',
          ),
          InfoSection(
            heading: 'Başvuru ve veri sorumlusu bilgileri',
            body: 'Veri sorumlusunun adı/unvanı, tebligat adresi, kayıtlı iletişim '
                'kanalı ve KVKK başvuru yöntemi uygulama sahibi tarafından belirlenip '
                'bu alana eklenmelidir. Bu bilgiler henüz verilmediğinden burada isim, '
                'adres veya e-posta uydurulmamıştır. Yayın öncesinde gerçek başvuru '
                'kanalı tanımlanmalıdır.',
          ),
          InfoSection(
            heading: 'Sağlık ve antrenman bilgileri',
            body: 'Kullanıcıdan sağlık durumuna ilişkin bilgi alınması veya sağlık '
                'verisi çıkarımı yapılması planlanıyorsa özel nitelikli kişisel veri '
                'kuralları ayrıca değerlendirilmelidir. Bu tür alanlar hukuki şartlar, '
                'erişim sınırları ve uygun güvenlik önlemleri belirlenmeden açılmamalıdır.',
          ),
          InfoSection(
            heading: 'Mevzuat dayanağı hakkında',
            body: 'Aydınlatma metninin veri sorumlusunun kimliğini, işleme amaçlarını, '
                'aktarılabilecek alıcı gruplarını ve aktarım amaçlarını, veri toplama '
                'yöntemi ile hukuki sebebi ve ilgili kişi haklarını somut veri işleme '
                'faaliyetlerine göre açıklaması gerekir. Genel bir gizlilik metni, tek '
                'başına bu yükümlülüğün yerine geçtiği anlamına gelmez.',
          ),
        ],
      );
}

class TermsInfoPage extends StatelessWidget {
  const TermsInfoPage({super.key});

  @override
  Widget build(BuildContext context) => const InfoDocumentPage(
        title: 'Kullanım koşulları',
        sections: [
          InfoSection(
            heading: 'Belgenin niteliği',
            body: 'Bu metin EvdeFit prototipi için kullanım kurallarının taslağıdır. '
                'Uygulama sahibi/sağlayıcı kimliği, iletişim ve tebligat bilgileri, '
                'yürürlük tarihi ve nihai hizmet kapsamı belirlenmeden bağlayıcı nihai '
                'sözleşme olarak sunulmamalıdır.',
          ),
          InfoSection(
            heading: 'Hizmetin kapsamı',
            body: 'EvdeFit; egzersizleri keşfetme, antrenman planlama ve egzersiz '
                'alışkanlıklarını takip etmeye yardımcı olmak amacıyla geliştirilir. '
                'Uygulamadaki içeriklerin ve özelliklerin kapsamı sürümlere göre '
                'değişebilir. Bu prototipte gerçek ödeme veya ücretli abonelik satışı '
                'etkin değildir.',
          ),
          InfoSection(
            heading: 'Hesap ve kullanım',
            body: 'Bu prototipte kullanıcı hesabı ve giriş sistemi bulunmamaktadır. '
                'Hesap oluşturma özelliği eklenirse hesap güvenliği, doğru bilgi verme, '
                'hesabı kapatma ve hesap verilerinin yönetimi kuralları bu belgeye '
                'eklenmelidir.',
          ),
          InfoSection(
            heading: 'Kullanıcının sorumlulukları',
            body: 'Kullanıcı egzersizleri kendi kondisyonuna ve güvenliğine uygun '
                'seçmeli, hareket açıklamalarını dikkatle okumalı, güvenli alan ve '
                'ekipman kullanmalı, kapasitesini aşan yüklenmeden kaçınmalıdır. '
                'Uygulama kötüye kullanım, hukuka aykırı kullanım veya başkalarının '
                'haklarını ihlal edecek şekilde kullanılmamalıdır.',
          ),
          InfoSection(
            heading: 'Sağlık hizmeti değildir',
            body: 'EvdeFit doktor, fizyoterapist, diyetisyen veya başka bir sağlık '
                'uzmanının değerlendirmesinin yerine geçmez; teşhis veya tedavi sunmaz. '
                'Egzersiz sonuçları kişiden kişiye değişir ve belirli bir sonuç garanti '
                'edilmez. Sağlık sorunu veya egzersiz kısıtlaması bulunan kullanıcılar '
                'uzman görüşü almalıdır.',
          ),
          InfoSection(
            heading: 'İçerik ve fikrî haklar',
            body: 'Uygulama arayüzü, yazılımı, metinleri, görselleri ve markaya ilişkin '
                'unsurlar üzerindeki haklar ilgili hak sahiplerine aittir. Kullanıcı, '
                'uygulama içeriğini izin verilmeyen biçimde kopyalayamaz, dağıtamaz veya '
                'ticari amaçla kullanamaz. Üçüncü taraf içeriklerin lisansları ayrıca '
                'doğrulanmalıdır.',
          ),
          InfoSection(
            heading: 'Hizmetin değişmesi veya sona ermesi',
            body: 'Geliştirme sürümünde özellikler test amacıyla değiştirilebilir veya '
                'geçici olarak kullanılamayabilir. Üretim koşullarında hizmetin '
                'değiştirilmesi, askıya alınması veya sona erdirilmesine ilişkin '
                'bildirim ve kullanıcı hakları nihai sözleşmede açıkça düzenlenmelidir.',
          ),
          InfoSection(
            heading: 'Ücretli özellikler ve tüketici hakları',
            body: 'Şu anda ödeme altyapısı etkin değildir. Ücretli abonelik açılmadan '
                'önce sağlayıcı bilgileri, vergiler dâhil toplam fiyat, dönem, otomatik '
                'yenileme, iptal yöntemi, cayma hakkı istisnaları uygulanıyorsa bunlar, '
                'iade ve şikâyet yolları satın alma öncesinde açıkça sunulmalıdır. '
                'Mesafeli sözleşme ve ön bilgilendirme metinleri ayrıca hazırlanacaktır.',
          ),
          InfoSection(
            heading: 'Destek ve uyuşmazlıklar',
            body: 'Gerçek destek adresi ve sağlayıcı iletişim bilgileri uygulama '
                'sahibi tarafından belirlenmelidir. Tüketici uyuşmazlıklarında emredici '
                'mevzuat hükümleri ve tüketicinin kanuni başvuru yolları saklıdır.',
          ),
        ],
      );
}

class ExerciseSafetyPage extends StatelessWidget {
  const ExerciseSafetyPage({super.key});

  @override
  Widget build(BuildContext context) => const InfoDocumentPage(
        title: 'Egzersiz güvenliği',
        sections: [
          InfoSection(
            heading: 'Genel bilgilendirme',
            body: 'EvdeFit içeriği genel egzersiz ve bilgilendirme amaçlıdır; tıbbi '
                'tavsiye, teşhis, tedavi veya kişiye özel sağlık değerlendirmesi değildir. '
                'Doktor, fizyoterapist veya diyetisyen görüşünün yerine geçmez.',
          ),
          InfoSection(
            heading: 'Egzersize başlamadan önce',
            body: 'Sağlık sorunun, kronik hastalığın, sakatlığın, hamilelik durumun '
                'veya egzersiz kısıtlaman varsa başlamadan önce sağlık uzmanına danış. '
                'Yaşına, kondisyonuna ve deneyimine uygun hareket ve yoğunluk seç.',
          ),
          InfoSection(
            heading: 'Güvenli uygulama',
            body: 'Egzersiz öncesinde uygun ısınma yap; hareketleri kontrollü uygula; '
                'çevrende yeterli alan bulunduğundan ve ekipmanın sağlam olduğundan '
                'emin ol. Yeterli dinlenme ve sıvı alımına dikkat et. Ağrıya rağmen '
                'harekete devam etme.',
          ),
          InfoSection(
            heading: 'Ne zaman durmalısın?',
            body: 'Göğüs ağrısı, bayılma veya bayılacak gibi olma, olağandışı ciddi '
                'nefes darlığı, ani güçsüzlük ya da keskin/şiddetli ağrı yaşarsan '
                'egzersizi hemen bırak. Acil veya ciddi belirtilerde 112 Acil Çağrı '
                'Merkezinden yardım iste.',
          ),
          InfoSection(
            heading: 'Sonuç garantisi yoktur',
            body: 'Örnek antrenmanlar herkes için uygun olmayabilir. Kilo kaybı, kas '
                'gelişimi, performans artışı veya belirli bir sağlık sonucu garanti '
                'edilmez. Sonuçlar kişisel özelliklere, düzenliliğe, beslenmeye, '
                'dinlenmeye ve başka etkenlere bağlıdır.',
          ),
          InfoSection(
            heading: 'İçerik hatası bildirimi',
            body: 'Bir hareketin açıklamasında güvenlik riski veya hata fark edersen '
                'egzersizi uygulama ve uygulama sahibinin yayın öncesinde tanımlaması '
                'gereken destek kanalından bildirim yap. Bu prototipte doğrulanmış '
                'destek adresi henüz tanımlı değildir.',
          ),
        ],
      );
}

class SupportInfoPage extends StatelessWidget {
  const SupportInfoPage({super.key});

  @override
  Widget build(BuildContext context) => const InfoDocumentPage(
        title: 'İletişim ve destek',
        sections: [
          InfoSection(
            heading: 'Destek kanalı',
            body: 'EvdeFit için doğrulanmış bir destek e-posta adresi, telefon veya '
                'web sitesi henüz proje sahibinden alınmadı. Yanlış ya da başkasına '
                'ait iletişim bilgisi gösterilmemesi için burada adres uydurulmamıştır.',
          ),
          InfoSection(
            heading: 'Hangi konularda destek alınabilir?',
            body: 'Yayın sürümünde kullanıcılar uygulama hataları, erişilebilirlik, '
                'güvenlik bildirimleri, içerik düzeltmeleri ve kişisel veri talepleri '
                'için tanımlanmış destek kanalını kullanabilmelidir.',
          ),
          InfoSection(
            heading: 'Yayın öncesi tamamlanması gerekenler',
            body: 'Uygulama sahibi; takip edilen bir destek e-postası veya başvuru '
                'kanalı, açık sağlayıcı kimliği, başvuru yöntemi ve yanıt sürecini '
                'belirleyip bu ekrana eklemelidir. KVKK başvuruları için kanunda '
                'öngörülen usul ve süreler ayrıca dikkate alınmalıdır.',
          ),
        ],
      );
}

class InfoSection {
  final String heading;
  final String body;
  const InfoSection({required this.heading, required this.body});
}

class InfoDocumentPage extends StatelessWidget {
  final String title;
  final List<InfoSection> sections;
  const InfoDocumentPage({super.key, required this.title, required this.sections});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: bgColor,
        appBar: AppBar(backgroundColor: bgColor, title: Text(title)),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF3A301B),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF8B7135)),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: Color(0xFFE8C66A)),
                  SizedBox(width: 10),
                  Expanded(child: Text(
                    'Yayın öncesi kontrol: Bu bilgilendirme, mevcut prototipin kapsamına göre hazırlanmıştır. '
                    'Gerçek sağlayıcı ve veri işleme bilgileri eklenmeden nihai hukuki belge değildir.',
                    style: TextStyle(color: Color(0xFFF0DFAF)),
                  )),
                ],
              ),
            ),
            const SizedBox(height: 18),
            for (final section in sections) ...[
              Text(section.heading, style: const TextStyle(
                color: greenColor, fontSize: 17, fontWeight: FontWeight.bold,
              )),
              const SizedBox(height: 7),
              Text(section.body, style: const TextStyle(
                color: Colors.white70, height: 1.55, fontSize: 14,
              )),
              const SizedBox(height: 20),
            ],
          ],
        ),
      );
}

// ORTAK BİLEŞENLER

class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class QuickCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const QuickCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: greenColor, size: 27),
          const SizedBox(height: 13),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 11,
              color: mutedColor,
            ),
          ),
        ],
      ),
    );
  }
}

class SuggestionTile extends StatelessWidget {
  final String text;

  const SuggestionTile({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.auto_awesome,
            color: greenColor,
            size: 19,
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text)),
          const Icon(
            Icons.arrow_forward_ios,
            size: 13,
            color: mutedColor,
          ),
        ],
      ),
    );
  }
}

class ProfileTile extends StatelessWidget {
  final IconData icon;
 final String title;
final VoidCallback? onTap;

const ProfileTile({
  super.key,
  required this.icon,
  required this.title,
  this.onTap,
});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(13),
      ),
      child: ListTile(
  onTap: onTap,
        leading: Icon(icon, color: greenColor),
        title: Text(title),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 14,
          color: mutedColor,
        ),
      ),
    );
  }
}

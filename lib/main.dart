
import 'package:flutter/material.dart';
import 'quiz_page.dart';

void main() {
  runApp(const ONETutorApp());
}

class ONETutorApp extends StatelessWidget {
  const ONETutorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ONET Tutor',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF536DFE),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FF),
      ),
      home: const HomePage(),
    );
  }
}

// ===============================
// HOME PAGE
// ===============================

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'ONET Tutor',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF536DFE),
            fontSize: 24,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF536DFE),
                    Color(0xFF7C4DFF),
                  ],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ยินดีต้อนรับสู่',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'ONET Tutor',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'เตรียมความพร้อมก่อนสอบ O-NET\nเรียนรู้ ฝึกฝน และพัฒนาคะแนนของคุณ',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: 15),
                  Icon(
                    Icons.school_rounded,
                    color: Colors.white,
                    size: 55,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'เลือกระดับชั้นของคุณ',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'เลือกชั้นเรียนเพื่อเริ่มต้นติวสอบ',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 20),

            FeatureCard(
              title: 'ประถมศึกษาปีที่ 6',
              subtitle: 'เตรียมสอบ O-NET ป.6',
              icon: Icons.menu_book_rounded,
              color: const Color(0xFF42A5F5),
              level: 'ป.6',
            ),

            FeatureCard(
              title: 'มัธยมศึกษาปีที่ 3',
              subtitle: 'เตรียมสอบ O-NET ม.3',
              icon: Icons.school_rounded,
              color: const Color(0xFF66BB6A),
              level: 'ม.3',
            ),

            FeatureCard(
              title: 'มัธยมศึกษาปีที่ 6',
              subtitle: 'เตรียมสอบ O-NET ม.6',
              icon: Icons.workspace_premium_rounded,
              color: const Color(0xFFFFA726),
              level: 'ม.6',
            ),

            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.lightbulb_rounded,
                    color: Colors.orange,
                    size: 35,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'เคล็ดลับ: ฝึกทำข้อสอบเป็นประจำ '
                      'เพื่อเพิ่มความมั่นใจก่อนสอบจริง',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                      ),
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

// ===============================
// FEATURE CARD
// ===============================

class FeatureCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String level;

  const FeatureCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.level,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SubjectPage(
                level: level,
              ),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 32,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 18,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===============================
// SUBJECT PAGE
// ===============================

class SubjectPage extends StatelessWidget {
  final String level;

  const SubjectPage({
    super.key,
    required this.level,
  });

  static const List<Map<String, dynamic>> subjects = [
    {
      'name': 'ภาษาไทย',
      'icon': Icons.menu_book_rounded,
      'color': Color(0xFF42A5F5),
    },
    {
      'name': 'คณิตศาสตร์',
      'icon': Icons.calculate_rounded,
      'color': Color(0xFF66BB6A),
    },
    {
      'name': 'วิทยาศาสตร์',
      'icon': Icons.science_rounded,
      'color': Color(0xFFAB47BC),
    },
    {
      'name': 'ภาษาอังกฤษ',
      'icon': Icons.language_rounded,
      'color': Color(0xFFFFA726),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'เลือกวิชา $level',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ระดับชั้น $level',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'เลือกวิชาที่ต้องการฝึกฝน',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 25),

            ...subjects.map((subject) {
              return Container(
                margin: const EdgeInsets.only(bottom: 15),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuizPage(
                          level: level,
                          subject: subject['name'] as String,
                        ),
                      ),
                    );
                  },

                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),

                    child: Row(
                      children: [
                        Container(
                          width: 55,
                          height: 55,
                          decoration: BoxDecoration(
                            color: (subject['color'] as Color)
                                .withOpacity(0.12),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Icon(
                            subject['icon'] as IconData,
                            color: subject['color'] as Color,
                            size: 30,
                          ),
                        ),

                        const SizedBox(width: 15),

                        Expanded(
                          child: Text(
                            subject['name'] as String,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 18,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

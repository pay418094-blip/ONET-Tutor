import 'quiz_page.dart';
import 'package:flutter/material.dart';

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
        colorSchemeSeed: const Color(0xFF2563EB),
        scaffoldBackgroundColor: const Color(0xFFF4F7FC),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> levels = const [
    {'name': 'ป.6', 'desc': 'เตรียมสอบ O-NET ประถมศึกษา', 'icon': Icons.school},
    {'name': 'ม.3', 'desc': 'เตรียมสอบ O-NET มัธยมต้น', 'icon': Icons.menu_book},
    {'name': 'ม.6', 'desc': 'เตรียมสอบ O-NET มัธยมปลาย', 'icon': Icons.cast_for_education},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ONET Tutor 📚',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2563EB), Color(0xFF60A5FA)],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'พร้อมสอบ O-NET หรือยัง?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'ฝึกฝนทุกวัน เพิ่มความมั่นใจในทุกสนามสอบ',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'เลือกระดับชั้นของคุณ',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...levels.map((level) => Card(
                color: Colors.white,
                elevation: 1,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(14),
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFFDBEAFE),
                    child: Icon(level['icon'], color: Colors.blue),
                  ),
                  title: Text(
                    level['name'],
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(level['desc']),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SubjectPage(
                          level: level['name'],
                        ),
                      ),
                    );
                  },
                ),
              )),
          const SizedBox(height: 20),
          const Text(
            'สิ่งที่คุณจะได้รับ',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(child: FeatureCard(
                icon: Icons.quiz,
                title: 'ข้อสอบ',
                subtitle: 'ฝึกทำโจทย์',
              )),
              SizedBox(width: 10),
              Expanded(child: FeatureCard(
                icon: Icons.analytics,
                title: 'คะแนน',
                subtitle: 'ดูพัฒนาการ',
              )),
            ],
          ),
        ],
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 32, color: Colors.blue),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(subtitle, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class SubjectPage extends StatelessWidget {
  final String level;

  const SubjectPage({super.key, required this.level});

  static const subjects = [
    'ภาษาไทย',
    'คณิตศาสตร์',
    'วิทยาศาสตร์',
    'ภาษาอังกฤษ',
    'สังคมศึกษา',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('วิชาเรียน $level')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: subjects.map((subject) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.book, color: Colors.blue),
              title: Text(subject),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('เตรียมเปิดวิชา $subject')),
                );
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}

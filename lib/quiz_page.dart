
import 'package:flutter/material.dart';

class QuizPage extends StatefulWidget {
  final String level;
  final String subject;

  const QuizPage({
    super.key,
    required this.level,
    required this.subject,
  });

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestion = 0;
  int? selectedAnswer;
  int score = 0;
  bool finished = false;

  final List<Map<String, dynamic>> questions = [
    {
      'question': 'ข้อใดเป็นคำกริยา',
      'answers': ['บ้าน', 'วิ่ง', 'สวย', 'โต๊ะ'],
      'correct': 1,
      'explanation': 'วิ่ง เป็นคำกริยา แสดงอาการหรือการกระทำ',
    },
    {
      'question': '12 × 8 มีค่าเท่ากับเท่าใด',
      'answers': ['86', '94', '96', '108'],
      'correct': 2,
      'explanation': '12 × 8 = 96',
    },
    {
      'question': 'พืชสร้างอาหารด้วยกระบวนการใด',
      'answers': [
        'การหายใจ',
        'การสังเคราะห์ด้วยแสง',
        'การย่อยอาหาร',
        'การคายน้ำ'
      ],
      'correct': 1,
      'explanation': 'พืชใช้พลังงานแสงในการสังเคราะห์ด้วยแสง',
    },
    {
      'question': 'คำว่า Apple หมายถึงอะไร',
      'answers': ['กล้วย', 'ส้ม', 'แอปเปิล', 'มะม่วง'],
      'correct': 2,
      'explanation': 'Apple หมายถึง แอปเปิล',
    },
    {
      'question': 'ประเทศไทยมีเมืองหลวงชื่ออะไร',
      'answers': ['เชียงใหม่', 'กรุงเทพมหานคร', 'ภูเก็ต', 'ขอนแก่น'],
      'correct': 1,
      'explanation': 'กรุงเทพมหานครเป็นเมืองหลวงของประเทศไทย',
    },
  ];

  void nextQuestion() {
    if (selectedAnswer == null) return;

    if (selectedAnswer == questions[currentQuestion]['correct']) {
      score++;
    }

    if (currentQuestion == questions.length - 1) {
      setState(() => finished = true);
    } else {
      setState(() {
        currentQuestion++;
        selectedAnswer = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (finished) {
      return Scaffold(
        appBar: AppBar(title: const Text('ผลสอบ')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.emoji_events,
                  size: 90, color: Colors.orange),
              const Text('ทำข้อสอบเสร็จแล้ว!',
                  style: TextStyle(fontSize: 24)),
              const SizedBox(height: 15),
              Text('คะแนน $score / ${questions.length}',
                  style: const TextStyle(
                      fontSize: 30, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('กลับหน้าวิชา'),
              ),
            ],
          ),
        ),
      );
    }

    final q = questions[currentQuestion];
    final answers = q['answers'] as List<String>;

    return Scaffold(
      appBar: AppBar(title: const Text('ทำข้อสอบ O-NET')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('${widget.level} • ${widget.subject}',
              style: const TextStyle(color: Colors.blue)),
          const SizedBox(height: 15),
          LinearProgressIndicator(
            value: (currentQuestion + 1) / questions.length,
          ),
          const SizedBox(height: 15),
          Text(
            'ข้อ ${currentQuestion + 1} / ${questions.length}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Text(
            q['question'],
            style: const TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ...List.generate(answers.length, (index) {
            return Card(
              color: selectedAnswer == index
                  ? Colors.blue.shade100
                  : Colors.white,
              child: RadioListTile<int>(
                value: index,
                groupValue: selectedAnswer,
                title: Text(answers[index]),
                onChanged: (value) {
                  setState(() => selectedAnswer = value);
                },
              ),
            );
          }),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: selectedAnswer == null ? null : nextQuestion,
            child: Text(
              currentQuestion == questions.length - 1
                  ? 'ส่งข้อสอบ'
                  : 'ข้อต่อไป',
            ),
          ),
        ],
      ),
    );
  }
}

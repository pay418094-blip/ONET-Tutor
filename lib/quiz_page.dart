
import 'dart:async';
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
  int score = 0;
  int remainingSeconds = 1200;

  int? selectedAnswer;
  bool answered = false;
  bool finished = false;

  Timer? timer;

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
      'explanation':
          'พืชใช้พลังงานแสงในการสังเคราะห์ด้วยแสง',
    },
    {
      'question': 'คำว่า Apple หมายถึงอะไร',
      'answers': ['กล้วย', 'ส้ม', 'แอปเปิล', 'มะม่วง'],
      'correct': 2,
      'explanation': 'Apple หมายถึง แอปเปิล',
    },
    {
      'question': 'ประเทศไทยมีเมืองหลวงชื่ออะไร',
      'answers': [
        'เชียงใหม่',
        'กรุงเทพมหานคร',
        'ภูเก็ต',
        'ขอนแก่น'
      ],
      'correct': 1,
      'explanation':
          'กรุงเทพมหานครเป็นเมืองหลวงของประเทศไทย',
    },
  ];

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (!mounted || finished) {
          timer.cancel();
          return;
        }

        if (remainingSeconds <= 1) {
          timer.cancel();
          setState(() {
            remainingSeconds = 0;
            finished = true;
          });
        } else {
          setState(() {
            remainingSeconds--;
          });
        }
      },
    );
  }

  String get timerText {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  void selectAnswer(int index) {
    if (answered || finished) return;

    setState(() {
      selectedAnswer = index;
    });
  }

  void submitAnswer() {
    if (selectedAnswer == null || answered) return;

    setState(() {
      answered = true;

      if (selectedAnswer ==
          questions[currentQuestion]['correct']) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (!answered) return;

    if (currentQuestion == questions.length - 1) {
      finishQuiz();
      return;
    }

    setState(() {
      currentQuestion++;
      selectedAnswer = null;
      answered = false;
    });
  }

  void previousQuestion() {
    if (currentQuestion == 0 || answered) return;

    setState(() {
      currentQuestion--;
      selectedAnswer = null;
    });
  }

  void finishQuiz() {
    timer?.cancel();

    setState(() {
      finished = true;
    });
  }

  void restartQuiz() {
    timer?.cancel();

    setState(() {
      currentQuestion = 0;
      score = 0;
      remainingSeconds = 1200;
      selectedAnswer = null;
      answered = false;
      finished = false;
    });

    startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (finished) {
      return resultPage();
    }

    final q = questions[currentQuestion];
    final answers = q['answers'] as List<String>;
    final correct = q['correct'] as int;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ทำข้อสอบ O-NET',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            '${widget.level} • ${widget.subject}',
            style: const TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'เวลาที่เหลือ',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                timerText,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: remainingSeconds < 60
                      ? Colors.red
                      : Colors.blue,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          LinearProgressIndicator(
            value: (currentQuestion + 1) /
                questions.length,
            minHeight: 8,
            borderRadius: BorderRadius.circular(10),
          ),

          const SizedBox(height: 20),

          Text(
            'ข้อ ${currentQuestion + 1} / ${questions.length}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            q['question'],
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          ...List.generate(answers.length, (index) {
            final isCorrect = index == correct;
            final isSelected = selectedAnswer == index;

            Color cardColor = Colors.white;

            if (answered && isCorrect) {
              cardColor = Colors.green.shade100;
            } else if (answered && isSelected && !isCorrect) {
              cardColor = Colors.red.shade100;
            } else if (isSelected) {
              cardColor = Colors.blue.shade100;
            }

            return Card(
              color: cardColor,
              child: RadioListTile<int>(
                value: index,
                groupValue: selectedAnswer,
                title: Text(answers[index]),
                onChanged: answered
                    ? null
                    : (value) {
                        selectAnswer(value!);
                      },
              ),
            );
          }),

          if (answered) ...[
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    selectedAnswer == correct
                        ? 'ถูกต้อง!'
                        : 'ยังไม่ถูกต้อง',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: selectedAnswer == correct
                          ? Colors.green
                          : Colors.red,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('เฉลย: ${answers[correct]}'),
                  const SizedBox(height: 5),
                  Text(q['explanation']),
                ],
              ),
            ),
          ],

          const SizedBox(height: 25),

          if (!answered)
            ElevatedButton(
              onPressed: selectedAnswer == null
                  ? null
                  : submitAnswer,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
              child: const Text('ตรวจคำตอบ'),
            )
          else
            ElevatedButton(
              onPressed: nextQuestion,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: Text(
                currentQuestion == questions.length - 1
                    ? 'ดูผลสอบ'
                    : 'ข้อต่อไป',
              ),
            ),

          const SizedBox(height: 10),

          if (currentQuestion > 0 && !answered)
            OutlinedButton(
              onPressed: previousQuestion,
              child: const Text('ข้อก่อนหน้า'),
            ),
        ],
      ),
    );
  }

  Widget resultPage() {
    final percentage =
        (score / questions.length * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text('ผลสอบ'),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.emoji_events_rounded,
                color: Colors.orange,
                size: 100,
              ),

              const SizedBox(height: 20),

              const Text(
                'ทำข้อสอบเสร็จแล้ว!',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                '${widget.level} • ${widget.subject}',
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 25),

              Text(
                '$score / ${questions.length}',
                style: const TextStyle(
                  fontSize: 45,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),

              Text(
                'คะแนน $percentage%',
                style: const TextStyle(fontSize: 20),
              ),

              const SizedBox(height: 15),

              Text(
                percentage >= 80
                    ? 'ยอดเยี่ยม!'
                    : percentage >= 50
                        ? 'ทำได้ดี! ฝึกฝนต่อไป'
                        : 'ลองทบทวนบทเรียนอีกครั้งนะ',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: restartQuiz,
                  icon: const Icon(Icons.refresh),
                  label: const Text('ทำข้อสอบอีกครั้ง'),
                ),
              ),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('กลับหน้าวิชา'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

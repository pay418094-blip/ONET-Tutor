
import 'dart:async';
import 'dart:math';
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

  late List<Map<String, dynamic>> questions;

  final Map<String, Map<String, List<Map<String, dynamic>>>>
      questionDatabase = {
    'ป.6': {
      'ภาษาไทย': [
        {
          'question': 'ข้อใดเป็นคำกริยา',
          'answers': ['บ้าน', 'วิ่ง', 'สวย', 'โต๊ะ'],
          'correct': 1,
          'explanation': 'วิ่ง เป็นคำกริยาแสดงการกระทำ',
        },
        {
          'question': 'ข้อใดเป็นคำตรงข้ามกับคำว่า ขยัน',
          'answers': ['อดทน', 'เกียจคร้าน', 'ตั้งใจ', 'พยายาม'],
          'correct': 1,
          'explanation': 'ขยันมีความหมายตรงข้ามกับเกียจคร้าน',
        },
        {
          'question': 'ข้อใดเป็นคำนาม',
          'answers': ['เดิน', 'โรงเรียน', 'รวดเร็ว', 'สวยงาม'],
          'correct': 1,
          'explanation': 'โรงเรียนเป็นคำนาม',
        },
      ],
      'คณิตศาสตร์': [
        {
          'question': '12 × 8 มีค่าเท่ากับเท่าใด',
          'answers': ['86', '94', '96', '108'],
          'correct': 2,
          'explanation': '12 × 8 = 96',
        },
        {
          'question': '1/2 เท่ากับทศนิยมข้อใด',
          'answers': ['0.25', '0.5', '0.75', '1.5'],
          'correct': 1,
          'explanation': '1 ÷ 2 = 0.5',
        },
        {
          'question': 'พื้นที่สี่เหลี่ยมจัตุรัสด้านละ 5 ซม. เท่ากับเท่าใด',
          'answers': ['10', '20', '25', '30'],
          'correct': 2,
          'explanation': 'พื้นที่ = 5 × 5 = 25 ตารางเซนติเมตร',
        },
      ],
      'วิทยาศาสตร์': [
        {
          'question': 'พืชสร้างอาหารด้วยกระบวนการใด',
          'answers': [
            'การหายใจ',
            'การสังเคราะห์ด้วยแสง',
            'การย่อยอาหาร',
            'การคายน้ำ',
          ],
          'correct': 1,
          'explanation': 'พืชใช้พลังงานแสงในการสร้างอาหาร',
        },
        {
          'question': 'อวัยวะใดทำหน้าที่สูบฉีดเลือด',
          'answers': ['ปอด', 'ตับ', 'หัวใจ', 'ไต'],
          'correct': 2,
          'explanation': 'หัวใจสูบฉีดเลือดไปทั่วร่างกาย',
        },
        {
          'question': 'โลกโคจรรอบสิ่งใด',
          'answers': ['ดวงจันทร์', 'ดวงอาทิตย์', 'ดาวอังคาร', 'ดาวศุกร์'],
          'correct': 1,
          'explanation': 'โลกโคจรรอบดวงอาทิตย์',
        },
      ],
      'ภาษาอังกฤษ': [
        {
          'question': 'คำว่า Apple หมายถึงอะไร',
          'answers': ['กล้วย', 'ส้ม', 'แอปเปิล', 'มะม่วง'],
          'correct': 2,
          'explanation': 'Apple หมายถึง แอปเปิล',
        },
        {
          'question': 'I ___ a student.',
          'answers': ['am', 'is', 'are', 'be'],
          'correct': 0,
          'explanation': 'ใช้ am กับประธาน I',
        },
        {
          'question': 'What is the opposite of hot?',
          'answers': ['Warm', 'Cold', 'Big', 'Fast'],
          'correct': 1,
          'explanation': 'Cold หมายถึงเย็น ตรงข้ามกับ hot',
        },
      ],
    },

    'ม.3': {
      'ภาษาไทย': [
        {
          'question': 'ข้อใดเป็นประโยคความซ้อน',
          'answers': [
            'ฉันกินข้าว',
            'พ่ออ่านหนังสือ',
            'ฉันชอบคนที่มีความรับผิดชอบ',
            'น้องวิ่งเร็ว',
          ],
          'correct': 2,
          'explanation': 'มีประโยคย่อยทำหน้าที่ขยายคำว่า คน',
        },
        {
          'question': 'ข้อใดเป็นคำราชาศัพท์ของคำว่า กิน',
          'answers': ['รับประทาน', 'เสวย', 'บริโภค', 'ฉัน'],
          'correct': 1,
          'explanation': 'เสวยเป็นคำราชาศัพท์ของคำว่ากิน',
        },
        {
          'question': 'ข้อใดเป็นคำไวพจน์ของคำว่า พระอาทิตย์',
          'answers': ['จันทรา', 'สุริยา', 'วารี', 'นภา'],
          'correct': 1,
          'explanation': 'สุริยาเป็นคำไวพจน์ของพระอาทิตย์',
        },
      ],
      'คณิตศาสตร์': [
        {
          'question': 'ถ้า 2x + 6 = 16 แล้ว x เท่ากับเท่าใด',
          'answers': ['3', '4', '5', '6'],
          'correct': 2,
          'explanation': '2x = 10 ดังนั้น x = 5',
        },
        {
          'question': 'พื้นที่สามเหลี่ยมฐาน 10 สูง 6 เท่ากับเท่าใด',
          'answers': ['20', '30', '40', '60'],
          'correct': 1,
          'explanation': '1/2 × 10 × 6 = 30',
        },
        {
          'question': 'ผลบวกของมุมภายในสามเหลี่ยมเท่ากับกี่องศา',
          'answers': ['90', '180', '270', '360'],
          'correct': 1,
          'explanation': 'มุมภายในสามเหลี่ยมรวมกัน 180 องศา',
        },
      ],
      'วิทยาศาสตร์': [
        {
          'question': 'หน่วยพื้นฐานของสิ่งมีชีวิตคืออะไร',
          'answers': ['เนื้อเยื่อ', 'อวัยวะ', 'เซลล์', 'ระบบอวัยวะ'],
          'correct': 2,
          'explanation': 'เซลล์เป็นหน่วยพื้นฐานของสิ่งมีชีวิต',
        },
        {
          'question': 'แรงมีหน่วยเป็นอะไรในระบบ SI',
          'answers': ['จูล', 'วัตต์', 'นิวตัน', 'เมตร'],
          'correct': 2,
          'explanation': 'แรงมีหน่วยเป็นนิวตัน (N)',
        },
        {
          'question': 'สารที่มีค่า pH ต่ำกว่า 7 เป็นสารประเภทใด',
          'answers': ['กรด', 'เบส', 'กลาง', 'เกลือเท่านั้น'],
          'correct': 0,
          'explanation': 'สารที่มี pH ต่ำกว่า 7 เป็นกรด',
        },
      ],
      'ภาษาอังกฤษ': [
        {
          'question': 'She ___ to school every day.',
          'answers': ['go', 'goes', 'going', 'gone'],
          'correct': 1,
          'explanation': 'ประธาน She ใช้กริยาเติม s ใน Present Simple',
        },
        {
          'question': 'What is the opposite of expensive?',
          'answers': ['Cheap', 'Beautiful', 'Difficult', 'Large'],
          'correct': 0,
          'explanation': 'Cheap หมายถึงราคาถูก',
        },
        {
          'question': 'They ___ playing football now.',
          'answers': ['is', 'am', 'are', 'be'],
          'correct': 2,
          'explanation': 'ใช้ are กับประธาน They',
        },
      ],
    },

    'ม.6': {
      'ภาษาไทย': [
        {
          'question': 'ข้อใดเป็นลักษณะของภาพพจน์อุปมา',
          'answers': [
            'เปรียบเทียบโดยใช้คำเชื่อม',
            'กล่าวเกินจริง',
            'เลียนเสียงธรรมชาติ',
            'กล่าวแทนสิ่งหนึ่งด้วยอีกสิ่งหนึ่ง',
          ],
          'correct': 0,
          'explanation': 'อุปมาใช้คำเชื่อม เช่น เหมือน ดุจ ราวกับ',
        },
        {
          'question': 'จุดมุ่งหมายของบทความโน้มน้าวคืออะไร',
          'answers': [
            'เล่าเหตุการณ์',
            'ให้ผู้อ่านคล้อยตาม',
            'บรรยายสถานที่',
            'อธิบายขั้นตอน',
          ],
          'correct': 1,
          'explanation': 'บทความโน้มน้าวมุ่งให้ผู้อ่านคล้อยตาม',
        },
        {
          'question': 'ข้อใดเป็นการใช้ภาษาเชิงอุปมา',
          'answers': [
            'เขาวิ่งเร็วมาก',
            'เธอสวยเหมือนดอกไม้',
            'ฉันอ่านหนังสือ',
            'ฝนตกหนัก',
          ],
          'correct': 1,
          'explanation': 'มีคำว่า เหมือน ใช้เปรียบเทียบ',
        },
      ],
      'คณิตศาสตร์': [
        {
          'question': 'อนุพันธ์ของ f(x) = x² คืออะไร',
          'answers': ['x', '2x', 'x³', '2'],
          'correct': 1,
          'explanation': 'อนุพันธ์ของ x² คือ 2x',
        },
        {
          'question': 'ค่าเฉลี่ยของ 2, 4, 6, 8, 10 คือเท่าใด',
          'answers': ['5', '6', '7', '8'],
          'correct': 1,
          'explanation': 'ผลรวม 30 หารด้วย 5 เท่ากับ 6',
        },
        {
          'question': 'ถ้า log₁₀ 100 = x แล้ว x เท่ากับเท่าใด',
          'answers': ['1', '2', '10', '100'],
          'correct': 1,
          'explanation': '10 ยกกำลัง 2 เท่ากับ 100',
        },
      ],
      'วิทยาศาสตร์': [
        {
          'question': 'กฎการเคลื่อนที่ข้อที่ 2 ของนิวตันคือข้อใด',
          'answers': ['F = ma', 'E = mc²', 'V = IR', 'P = IV'],
          'correct': 0,
          'explanation': 'แรงลัพธ์เท่ากับมวลคูณความเร่ง',
        },
        {
          'question': 'หน่วยของพลังงานในระบบ SI คืออะไร',
          'answers': ['วัตต์', 'จูล', 'นิวตัน', 'แอมแปร์'],
          'correct': 1,
          'explanation': 'พลังงานมีหน่วยเป็นจูล (J)',
        },
        {
          'question': 'DNA ทำหน้าที่สำคัญอย่างไร',
          'answers': [
            'ย่อยอาหาร',
            'เก็บข้อมูลทางพันธุกรรม',
            'ลำเลียงออกซิเจน',
            'สร้างพลังงานโดยตรง',
          ],
          'correct': 1,
          'explanation': 'DNA เก็บข้อมูลทางพันธุกรรมของสิ่งมีชีวิต',
        },
      ],
      'ภาษาอังกฤษ': [
        {
          'question': 'If I ___ rich, I would travel around the world.',
          'answers': ['am', 'was', 'were', 'be'],
          'correct': 2,
          'explanation': 'ประโยคสมมติแบบที่ 2 ใช้ were',
        },
        {
          'question': 'Choose the correct passive voice: They built this house.',
          'answers': [
            'This house built them.',
            'This house was built by them.',
            'This house is build.',
            'This house has build.',
          ],
          'correct': 1,
          'explanation': 'Past Simple Passive ใช้ was/were + V3',
        },
        {
          'question': 'What does "environment" mean?',
          'answers': ['สิ่งแวดล้อม', 'เศรษฐกิจ', 'การศึกษา', 'วัฒนธรรม'],
          'correct': 0,
          'explanation': 'Environment หมายถึงสิ่งแวดล้อม',
        },
      ],
    },
  };

  @override
  void initState() {
    super.initState();
    loadQuestions();
    startTimer();
  }

  void loadQuestions() {
    final levelData = questionDatabase[widget.level];
    final subjectData = levelData?[widget.subject];

    questions = (subjectData ?? [
      {
        'question': 'ยังไม่มีข้อสอบสำหรับวิชานี้',
        'answers': ['กรุณาเลือกวิชาใหม่', '-', '-', '-'],
        'correct': 0,
        'explanation': 'กรุณาตรวจสอบระดับชั้นและวิชา',
      }
    ]).map((q) => Map<String, dynamic>.from(q)).toList();

    questions.shuffle(Random());
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted || finished) {
        t.cancel();
        return;
      }

      if (remainingSeconds <= 1) {
        t.cancel();
        setState(() {
          remainingSeconds = 0;
          finished = true;
        });
      } else {
        setState(() {
          remainingSeconds--;
        });
      }
    });
  }

  String get timerText {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  void selectAnswer(int index) {
    if (answered || finished) return;
    setState(() => selectedAnswer = index);
  }

  void submitAnswer() {
    if (selectedAnswer == null || answered) return;

    setState(() {
      answered = true;
      if (selectedAnswer == questions[currentQuestion]['correct']) {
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

  void finishQuiz() {
    timer?.cancel();
    setState(() => finished = true);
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
      loadQuestions();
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
    if (finished) return resultPage();

    final q = questions[currentQuestion];
    final answers = q['answers'] as List<String>;
    final correct = q['correct'] as int;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ทำข้อสอบ O-NET'),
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
              const Text('เวลาที่เหลือ'),
              Text(
                timerText,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: remainingSeconds < 60 ? Colors.red : Colors.blue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: (currentQuestion + 1) / questions.length,
            minHeight: 8,
          ),
          const SizedBox(height: 20),
          Text(
            'ข้อ ${currentQuestion + 1} / ${questions.length}',
            style: const TextStyle(fontWeight: FontWeight.bold),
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
            } else if (answered && isSelected) {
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
                onChanged: answered ? null : (v) => selectAnswer(v!),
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
                    selectedAnswer == correct ? 'ถูกต้อง!' : 'ยังไม่ถูกต้อง',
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
              onPressed: selectedAnswer == null ? null : submitAnswer,
              child: const Text('ตรวจคำตอบ'),
            )
          else
            ElevatedButton(
              onPressed: nextQuestion,
              child: Text(
                currentQuestion == questions.length - 1
                    ? 'ดูผลสอบ'
                    : 'ข้อต่อไป',
              ),
            ),
        ],
      ),
    );
  }

  Widget resultPage() {
    final percentage = (score / questions.length * 100).round();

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
              Text('${widget.level} • ${widget.subject}'),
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
                  onPressed: () => Navigator.pop(context),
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

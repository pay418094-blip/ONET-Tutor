import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

/// หน้าทำข้อสอบแบบจับเวลา
/// - [extraQuestions] คือข้อสอบจากคลังของแอป (ตัวอย่าง + ที่แอดมินเพิ่ม)
///   รูปแบบ: {'question','answers','correct','explanation'}
/// - [onFinish] ถูกเรียกครั้งเดียวเมื่อสอบจบ เพื่อบันทึกประวัติ/สถิติ
class QuizPage extends StatefulWidget {
  final String level;
  final String subject;
  final List<Map<String, dynamic>> extraQuestions;
  final Future<void> Function(Map<String, dynamic>)? onFinish;

  const QuizPage({
    super.key,
    required this.level,
    required this.subject,
    this.extraQuestions = const [],
    this.onFinish,
  });

  @override
  State<QuizPage> createState() => _QuizPageState();
}

Map<String, dynamic> _q(String q, List<String> a, int c, String e) =>
    {'question': q, 'answers': a, 'correct': c, 'explanation': e};

final Map<String, Map<String, List<Map<String, dynamic>>>> _builtIn = {
  'ป.6': {
    'ภาษาไทย': [
      _q('ข้อใดเป็นคำกริยา', ['บ้าน', 'วิ่ง', 'สวย', 'โต๊ะ'], 1,
          'วิ่ง เป็นคำกริยาแสดงการกระทำ'),
      _q('ข้อใดเป็นคำตรงข้ามกับคำว่า ขยัน',
          ['อดทน', 'เกียจคร้าน', 'ตั้งใจ', 'พยายาม'], 1,
          'ขยันมีความหมายตรงข้ามกับเกียจคร้าน'),
      _q('ข้อใดเป็นคำนาม', ['เดิน', 'โรงเรียน', 'รวดเร็ว', 'สวยงาม'], 1,
          'โรงเรียนเป็นคำนาม'),
    ],
    'คณิตศาสตร์': [
      _q('12 × 8 มีค่าเท่ากับเท่าใด', ['86', '94', '96', '108'], 2,
          '12 × 8 = 96'),
      _q('1/2 เท่ากับทศนิยมข้อใด', ['0.25', '0.5', '0.75', '1.5'], 1,
          '1 ÷ 2 = 0.5'),
      _q('พื้นที่สี่เหลี่ยมจัตุรัสด้านละ 5 ซม. เท่ากับเท่าใด',
          ['10', '20', '25', '30'], 2,
          'พื้นที่ = 5 × 5 = 25 ตารางเซนติเมตร'),
    ],
    'วิทยาศาสตร์': [
      _q('พืชสร้างอาหารด้วยกระบวนการใด',
          ['การหายใจ', 'การสังเคราะห์ด้วยแสง', 'การย่อยอาหาร', 'การคายน้ำ'],
          1, 'พืชใช้พลังงานแสงในการสร้างอาหาร'),
      _q('อวัยวะใดทำหน้าที่สูบฉีดเลือด', ['ปอด', 'ตับ', 'หัวใจ', 'ไต'], 2,
          'หัวใจสูบฉีดเลือดไปทั่วร่างกาย'),
      _q('โลกโคจรรอบสิ่งใด',
          ['ดวงจันทร์', 'ดวงอาทิตย์', 'ดาวอังคาร', 'ดาวศุกร์'], 1,
          'โลกโคจรรอบดวงอาทิตย์'),
    ],
    'ภาษาอังกฤษ': [
      _q('คำว่า Apple หมายถึงอะไร', ['กล้วย', 'ส้ม', 'แอปเปิล', 'มะม่วง'], 2,
          'Apple หมายถึง แอปเปิล'),
      _q('I ___ a student.', ['am', 'is', 'are', 'be'], 0,
          'ใช้ am กับประธาน I'),
      _q('What is the opposite of hot?', ['Warm', 'Cold', 'Big', 'Fast'], 1,
          'Cold หมายถึงเย็น ตรงข้ามกับ hot'),
    ],
  },
  'ม.3': {
    'ภาษาไทย': [
      _q('ข้อใดเป็นประโยคความซ้อน', [
        'ฉันกินข้าว',
        'พ่ออ่านหนังสือ',
        'ฉันชอบคนที่มีความรับผิดชอบ',
        'น้องวิ่งเร็ว'
      ], 2, 'มีประโยคย่อยทำหน้าที่ขยายคำว่า คน'),
      _q('ข้อใดเป็นคำราชาศัพท์ของคำว่า กิน',
          ['รับประทาน', 'เสวย', 'บริโภค', 'ฉัน'], 1,
          'เสวยเป็นคำราชาศัพท์ของคำว่ากิน'),
      _q('ข้อใดเป็นคำไวพจน์ของคำว่า พระอาทิตย์',
          ['จันทรา', 'สุริยา', 'วารี', 'นภา'], 1,
          'สุริยาเป็นคำไวพจน์ของพระอาทิตย์'),
    ],
    'คณิตศาสตร์': [
      _q('ถ้า 2x + 6 = 16 แล้ว x เท่ากับเท่าใด', ['3', '4', '5', '6'], 2,
          '2x = 10 ดังนั้น x = 5'),
      _q('พื้นที่สามเหลี่ยมฐาน 10 สูง 6 เท่ากับเท่าใด',
          ['20', '30', '40', '60'], 1, '1/2 × 10 × 6 = 30'),
      _q('ผลบวกของมุมภายในสามเหลี่ยมเท่ากับกี่องศา',
          ['90', '180', '270', '360'], 1,
          'มุมภายในสามเหลี่ยมรวมกัน 180 องศา'),
    ],
    'วิทยาศาสตร์': [
      _q('หน่วยพื้นฐานของสิ่งมีชีวิตคืออะไร',
          ['เนื้อเยื่อ', 'อวัยวะ', 'เซลล์', 'ระบบอวัยวะ'], 2,
          'เซลล์เป็นหน่วยพื้นฐานของสิ่งมีชีวิต'),
      _q('แรงมีหน่วยเป็นอะไรในระบบ SI', ['จูล', 'วัตต์', 'นิวตัน', 'เมตร'], 2,
          'แรงมีหน่วยเป็นนิวตัน (N)'),
      _q('สารที่มีค่า pH ต่ำกว่า 7 เป็นสารประเภทใด',
          ['กรด', 'เบส', 'กลาง', 'เกลือเท่านั้น'], 0,
          'สารที่มี pH ต่ำกว่า 7 เป็นกรด'),
    ],
    'ภาษาอังกฤษ': [
      _q('She ___ to school every day.', ['go', 'goes', 'going', 'gone'], 1,
          'ประธาน She ใช้กริยาเติม s ใน Present Simple'),
      _q('What is the opposite of expensive?',
          ['Cheap', 'Beautiful', 'Difficult', 'Large'], 0,
          'Cheap หมายถึงราคาถูก'),
      _q('They ___ playing football now.', ['is', 'am', 'are', 'be'], 2,
          'ใช้ are กับประธาน They'),
    ],
  },
  'ม.6': {
    'ภาษาไทย': [
      _q('ข้อใดเป็นลักษณะของภาพพจน์อุปมา', [
        'เปรียบเทียบโดยใช้คำเชื่อม',
        'กล่าวเกินจริง',
        'เลียนเสียงธรรมชาติ',
        'กล่าวแทนสิ่งหนึ่งด้วยอีกสิ่งหนึ่ง'
      ], 0, 'อุปมาใช้คำเชื่อม เช่น เหมือน ดุจ ราวกับ'),
      _q('จุดมุ่งหมายของบทความโน้มน้าวคืออะไร', [
        'เล่าเหตุการณ์',
        'ให้ผู้อ่านคล้อยตาม',
        'บรรยายสถานที่',
        'อธิบายขั้นตอน'
      ], 1, 'บทความโน้มน้าวมุ่งให้ผู้อ่านคล้อยตาม'),
      _q('ข้อใดเป็นการใช้ภาษาเชิงอุปมา', [
        'เขาวิ่งเร็วมาก',
        'เธอสวยเหมือนดอกไม้',
        'ฉันอ่านหนังสือ',
        'ฝนตกหนัก'
      ], 1, 'มีคำว่า เหมือน ใช้เปรียบเทียบ'),
    ],
    'คณิตศาสตร์': [
      _q('อนุพันธ์ของ f(x) = x² คืออะไร', ['x', '2x', 'x³', '2'], 1,
          'อนุพันธ์ของ x² คือ 2x'),
      _q('ค่าเฉลี่ยของ 2, 4, 6, 8, 10 คือเท่าใด', ['5', '6', '7', '8'], 1,
          'ผลรวม 30 หารด้วย 5 เท่ากับ 6'),
      _q('ถ้า log₁₀ 100 = x แล้ว x เท่ากับเท่าใด', ['1', '2', '10', '100'], 1,
          '10 ยกกำลัง 2 เท่ากับ 100'),
    ],
    'วิทยาศาสตร์': [
      _q('กฎการเคลื่อนที่ข้อที่ 2 ของนิวตันคือข้อใด',
          ['F = ma', 'E = mc²', 'V = IR', 'P = IV'], 0,
          'แรงลัพธ์เท่ากับมวลคูณความเร่ง'),
      _q('หน่วยของพลังงานในระบบ SI คืออะไร',
          ['วัตต์', 'จูล', 'นิวตัน', 'แอมแปร์'], 1,
          'พลังงานมีหน่วยเป็นจูล (J)'),
      _q('DNA ทำหน้าที่สำคัญอย่างไร', [
        'ย่อยอาหาร',
        'เก็บข้อมูลทางพันธุกรรม',
        'ลำเลียงออกซิเจน',
        'สร้างพลังงานโดยตรง'
      ], 1, 'DNA เก็บข้อมูลทางพันธุกรรมของสิ่งมีชีวิต'),
    ],
    'ภาษาอังกฤษ': [
      _q('If I ___ rich, I would travel around the world.',
          ['am', 'was', 'were', 'be'], 2, 'ประโยคสมมติแบบที่ 2 ใช้ were'),
      _q('Choose the correct passive voice: They built this house.', [
        'This house built them.',
        'This house was built by them.',
        'This house is build.',
        'This house has build.'
      ], 1, 'Past Simple Passive ใช้ was/were + V3'),
      _q('What does "environment" mean?',
          ['สิ่งแวดล้อม', 'เศรษฐกิจ', 'การศึกษา', 'วัฒนธรรม'], 0,
          'Environment หมายถึงสิ่งแวดล้อม'),
    ],
  },
};

class _QuizPageState extends State<QuizPage> {
  static const int _totalSeconds = 1200;

  int currentQuestion = 0;
  int score = 0;
  int remainingSeconds = _totalSeconds;

  int? selectedAnswer;
  bool answered = false;
  bool finished = false;
  bool _reported = false;

  Timer? timer;

  late List<Map<String, dynamic>> questions;

  @override
  void initState() {
    super.initState();
    loadQuestions();
    startTimer();
  }

  void loadQuestions() {
    final builtIn = _builtIn[widget.level]?[widget.subject] ?? [];
    final seen = <String>{};
    final merged = <Map<String, dynamic>>[];

    for (final q in [...widget.extraQuestions, ...builtIn]) {
      final key = (q['question'] as String).trim();
      if (seen.add(key)) {
        merged.add({
          'question': q['question'],
          'answers': List<String>.from(q['answers'] as List),
          'correct': q['correct'],
          'explanation': q['explanation'],
        });
      }
    }

    if (merged.isEmpty) {
      merged.add(_q(
        'ยังไม่มีข้อสอบสำหรับวิชานี้',
        ['กรุณาเลือกวิชาใหม่', '-', '-', '-'],
        0,
        'กรุณาตรวจสอบระดับชั้นและวิชา',
      ));
    }

    merged.shuffle(Random());
    questions = merged;
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted || finished) {
        t.cancel();
        return;
      }

      if (remainingSeconds <= 1) {
        t.cancel();
        setState(() => remainingSeconds = 0);
        finishQuiz();
      } else {
        setState(() => remainingSeconds--);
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
    if (!_reported) {
      _reported = true;
      final cb = widget.onFinish;
      if (cb != null) {
        unawaited(cb({
          'level': widget.level,
          'subject': widget.subject,
          'score': score,
          'total': questions.length,
          'date': DateTime.now().toIso8601String(),
        }));
      }
    }
    if (mounted) setState(() => finished = true);
  }

  void restartQuiz() {
    timer?.cancel();

    setState(() {
      currentQuestion = 0;
      score = 0;
      remainingSeconds = _totalSeconds;
      selectedAnswer = null;
      answered = false;
      finished = false;
      _reported = false;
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
            q['question'] as String,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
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
                      color:
                          selectedAnswer == correct ? Colors.green : Colors.red,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('เฉลย: ${answers[correct]}'),
                  const SizedBox(height: 5),
                  Text(q['explanation'] as String),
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
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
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
              Text('คะแนน $percentage%', style: const TextStyle(fontSize: 20)),
              const SizedBox(height: 15),
              Text(
                percentage >= 80
                    ? 'ยอดเยี่ยม!'
                    : percentage >= 50
                        ? 'ทำได้ดี! ฝึกฝนต่อไป'
                        : 'ลองทบทวนบทเรียนอีกครั้งนะ',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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

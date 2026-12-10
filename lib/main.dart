import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'quiz_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ONETutorApp());
}

const blue = Color(0xFF2457D6);
const subjects = ['ภาษาไทย', 'คณิตศาสตร์', 'วิทยาศาสตร์', 'ภาษาอังกฤษ', 'สังคมศึกษา'];
const levels = ['ป.6', 'ม.3', 'ม.6'];

class Question {
  final String level, subject, question, explanation;
  final List<String> choices;
  final int answer;
  Question({required this.level, required this.subject, required this.question,
    required this.choices, required this.answer, required this.explanation});
  Map<String, dynamic> toJson() => {'level':level,'subject':subject,'question':question,
    'choices':choices,'answer':answer,'explanation':explanation};
  factory Question.fromJson(Map<String,dynamic> j) => Question(
    level:j['level'] ?? 'ป.6', subject:j['subject'] ?? 'ภาษาไทย',
    question:j['question'] ?? '', choices:List<String>.from(j['choices'] ?? []),
    answer:j['answer'] ?? 0, explanation:j['explanation'] ?? '');
}

final List<Question> seedQuestions = [
  Question(level:'ป.6',subject:'ภาษาไทย',question:'ข้อใดเป็นคำกริยา',choices:['บ้าน','วิ่ง','สวย','โต๊ะ'],answer:1,explanation:'“วิ่ง” เป็นคำกริยา แสดงการกระทำ'),
  Question(level:'ป.6',subject:'คณิตศาสตร์',question:'12 × 8 มีค่าเท่ากับเท่าใด',choices:['86','94','96','108'],answer:2,explanation:'12 × 8 = 96'),
  Question(level:'ป.6',subject:'วิทยาศาสตร์',question:'พืชใช้พลังงานจากสิ่งใดในการสังเคราะห์ด้วยแสง',choices:['ดิน','แสง','ลม','เสียง'],answer:1,explanation:'พืชใช้พลังงานแสงในการสังเคราะห์ด้วยแสง'),
  Question(level:'ป.6',subject:'ภาษาอังกฤษ',question:'คำว่า “Apple” หมายถึงอะไร',choices:['กล้วย','ส้ม','แอปเปิล','มะม่วง'],answer:2,explanation:'Apple หมายถึง แอปเปิล'),
  Question(level:'ป.6',subject:'สังคมศึกษา',question:'เมืองหลวงของประเทศไทยคือข้อใด',choices:['เชียงใหม่','กรุงเทพมหานคร','ภูเก็ต','ขอนแก่น'],answer:1,explanation:'กรุงเทพมหานครเป็นเมืองหลวงของประเทศไทย'),
  Question(level:'ม.3',subject:'คณิตศาสตร์',question:'ถ้า 3x = 21 แล้ว x มีค่าเท่าใด',choices:['6','7','8','9'],answer:1,explanation:'หารทั้งสองข้างด้วย 3 จะได้ x = 7'),
  Question(level:'ม.3',subject:'วิทยาศาสตร์',question:'หน่วยพื้นฐานของสิ่งมีชีวิตคืออะไร',choices:['เนื้อเยื่อ','อวัยวะ','เซลล์','ระบบอวัยวะ'],answer:2,explanation:'เซลล์เป็นหน่วยโครงสร้างและหน้าที่พื้นฐานของสิ่งมีชีวิต'),
  Question(level:'ม.3',subject:'ภาษาไทย',question:'ข้อใดเป็นประโยคคำถาม',choices:['วันนี้อากาศดี','คุณจะไปไหน','กรุณาปิดประตู','ฉันชอบอ่านหนังสือ'],answer:1,explanation:'ประโยค “คุณจะไปไหน” ใช้ถามข้อมูล'),
  Question(level:'ม.3',subject:'ภาษาอังกฤษ',question:'Choose the correct past tense of “go”.',choices:['goed','goes','went','going'],answer:2,explanation:'กริยาช่อง 2 ของ go คือ went'),
  Question(level:'ม.3',subject:'สังคมศึกษา',question:'หลักฐานทางประวัติศาสตร์ข้อใดเป็นลายลักษณ์อักษร',choices:['เครื่องมือหิน','จารึก','โครงกระดูก','ภาชนะดินเผา'],answer:1,explanation:'จารึกเป็นหลักฐานที่บันทึกด้วยตัวอักษร'),
  Question(level:'ม.6',subject:'คณิตศาสตร์',question:'อนุพันธ์ของ f(x)=x² คือข้อใด',choices:['x','2x','x²','2'],answer:1,explanation:'ใช้กฎกำลัง d(xⁿ)/dx = nxⁿ⁻¹ จึงได้ 2x'),
  Question(level:'ม.6',subject:'วิทยาศาสตร์',question:'ออร์แกเนลล์ใดเป็นแหล่งสร้างพลังงาน ATP ส่วนใหญ่ของเซลล์',choices:['ไรโบโซม','นิวเคลียส','ไมโทคอนเดรีย','กอลจิบอดี'],answer:2,explanation:'ไมโทคอนเดรียเป็นบริเวณสำคัญของการหายใจระดับเซลล์และการสร้าง ATP'),
  Question(level:'ม.6',subject:'ภาษาไทย',question:'ข้อใดเป็นลักษณะเด่นของอุปมา',choices:['กล่าวเกินจริง','เปรียบเทียบโดยมีคำเชื่อม เช่น เหมือน','เลียนเสียงธรรมชาติ','ใช้คำซ้ำ'],answer:1,explanation:'อุปมาเป็นการเปรียบเทียบโดยใช้คำเชื่อม เช่น เหมือน ดุจ ราวกับ'),
  Question(level:'ม.6',subject:'ภาษาอังกฤษ',question:'Choose the best completion: “If I had studied, I ___ the exam.”',choices:['pass','will pass','would have passed','passed'],answer:2,explanation:'เป็น third conditional ใช้ would have + past participle'),
  Question(level:'ม.6',subject:'สังคมศึกษา',question:'หลักการแบ่งแยกอำนาจในระบอบประชาธิปไตยแบ่งเป็นกี่ฝ่ายหลัก',choices:['2','3','4','5'],answer:1,explanation:'โดยทั่วไปแบ่งเป็นนิติบัญญัติ บริหาร และตุลาการ'),
];

class ONETutorApp extends StatelessWidget {
  const ONETutorApp({super.key});
  @override Widget build(BuildContext context) => MaterialApp(
    title:'ONET Tutor', debugShowCheckedModeBanner:false,
    theme:ThemeData(useMaterial3:true,colorScheme:ColorScheme.fromSeed(seedColor:blue),
      scaffoldBackgroundColor:const Color(0xFFF5F7FC), appBarTheme:const AppBarTheme(
      backgroundColor:Colors.white, foregroundColor:Color(0xFF172554), elevation:0)),
    home:const GatePage());
}

class GatePage extends StatefulWidget { const GatePage({super.key}); @override State<GatePage> createState()=>_GatePageState(); }
class _GatePageState extends State<GatePage> {
  String? name; String? email; bool loading=true;
  @override void initState(){super.initState(); _load();}
  Future<void> _load() async {final p=await SharedPreferences.getInstance(); setState((){name=p.getString('name');email=p.getString('email');loading=false;});}
  @override Widget build(BuildContext context){
    if(loading)return const Scaffold(body:Center(child:CircularProgressIndicator()));
    if(name==null)return LoginPage(onDone:(n,e)async{final p=await SharedPreferences.getInstance();await p.setString('name',n);await p.setString('email',e);setState((){name=n;email=e;});});
    return MainShell(name:name!,email:email!,onLogout:()async{final p=await SharedPreferences.getInstance();await p.remove('name');await p.remove('email');setState((){name=null;email=null;});});
  }
}

class LoginPage extends StatefulWidget { final Future<void> Function(String,String) onDone; const LoginPage({super.key,required this.onDone}); @override State<LoginPage> createState()=>_LoginPageState(); }
class _LoginPageState extends State<LoginPage>{
 final name=TextEditingController(),email=TextEditingController(); bool busy=false;
 @override void dispose(){name.dispose();email.dispose();super.dispose();}
 Future<void> submit(){if(name.text.trim().isEmpty||!email.text.contains('@')){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('กรุณากรอกชื่อและอีเมลให้ถูกต้อง')));return Future.value();}
 setState(()=>busy=true);return widget.onDone(name.text.trim(),email.text.trim());}
 @override Widget build(BuildContext context)=>Scaffold(body:Center(child:SingleChildScrollView(padding:const EdgeInsets.all(24),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
 Container(padding:const EdgeInsets.all(26),decoration:BoxDecoration(color:blue,borderRadius:BorderRadius.circular(26)),child:const Column(children:[Icon(Icons.school,size:58,color:Colors.white),SizedBox(height:12),Text('ONET Tutor',style:TextStyle(color:Colors.white,fontSize:30,fontWeight:FontWeight.bold)),Text('เรียนรู้ • ฝึกฝน • มั่นใจในสนามสอบ',style:TextStyle(color:Colors.white))])),
 const SizedBox(height:28),const Text('เริ่มต้นใช้งาน',style:TextStyle(fontSize:23,fontWeight:FontWeight.bold)),
 const Text('โหมดทดลองบนเครื่องนี้: ใช้ชื่อและอีเมลเพื่อสร้างโปรไฟล์ในเครื่อง',style:TextStyle(color:Colors.black54)),
 const SizedBox(height:18),TextField(controller:name,decoration:const InputDecoration(labelText:'ชื่อที่แสดง',prefixIcon:Icon(Icons.person),border:OutlineInputBorder())),
 const SizedBox(height:12),TextField(controller:email,keyboardType:TextInputType.emailAddress,decoration:const InputDecoration(labelText:'อีเมล',prefixIcon:Icon(Icons.email),border:OutlineInputBorder())),
 const SizedBox(height:20),FilledButton(onPressed:busy?null:submit,child:const Text('เริ่มเรียน'))]))));
}

class MainShell extends StatefulWidget {final String name,email;final Future<void> Function() onLogout;const MainShell({super.key,required this.name,required this.email,required this.onLogout});@override State<MainShell> createState()=>_MainShellState();}
class _MainShellState extends State<MainShell>{
 int tab=0;String level='ป.6';List<Question> questions=[...seedQuestions];List<Map<String,dynamic>> history=[];
 @override void initState(){super.initState();_load();}
 Future<void> _load()async{final p=await SharedPreferences.getInstance();final q=p.getString('customQuestions');final h=p.getString('history');setState((){if(q!=null){questions=[...seedQuestions,...(jsonDecode(q) as List).map((e)=>Question.fromJson(e))];}if(h!=null)history=List<Map<String,dynamic>>.from(jsonDecode(h));});}
 Future<void> saveHistory(Map<String,dynamic> item)async{history.insert(0,item);final p=await SharedPreferences.getInstance();await p.setString('history',jsonEncode(history));setState((){});}
 Future<void> addQuestion(Question q)async{questions.add(q);final custom=questions.where((x)=>!seedQuestions.any((s)=>s.question==x.question)).map((x)=>x.toJson()).toList();final p=await SharedPreferences.getInstance();await p.setString('customQuestions',jsonEncode(custom));setState((){});}
 @override Widget build(BuildContext context){
 final pages=[HomeTab(name:widget.name,level:level,onLevel:(v)=>setState(()=>level=v),onStart:()=>setState(()=>tab=2),onLearn:()=>setState(()=>tab=1)),
 LessonsTab(level:level,questions:questions,onQuiz:(s)=>_openQuiz(s)),
 QuizSelectTab(level:level,questions:questions,onQuiz:_openQuiz),
 StatsTab(history:history),
 ProfileTab(name:widget.name,email:widget.email,onLogout:widget.onLogout,onAdmin:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>AdminPage(level:level,onAdd:addQuestion))))];
 return Scaffold(body:SafeArea(child:pages[tab]),bottomNavigationBar:NavigationBar(selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),destinations:const [
 NavigationDestination(icon:Icon(Icons.home_outlined),selectedIcon:Icon(Icons.home),label:'หน้าหลัก'),
 NavigationDestination(icon:Icon(Icons.menu_book_outlined),label:'บทเรียน'),
 NavigationDestination(icon:Icon(Icons.quiz_outlined),label:'ข้อสอบ'),
 NavigationDestination(icon:Icon(Icons.bar_chart),label:'สถิติ'),
 NavigationDestination(icon:Icon(Icons.person_outline),label:'โปรไฟล์')]));
 }
 void _openQuiz(String subject){final qs=questions.where((q)=>q.level==level&&q.subject==subject).toList();if(qs.isEmpty){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('ยังไม่มีข้อสอบวิชานี้')));return;}
 Navigator.push(context,MaterialPageRoute(builder:(_)=>QuizPage(level:level,subject:subject,extraQuestions:qs.map((x)=>{'question':x.question,'answers':x.choices,'correct':x.answer,'explanation':x.explanation}).toList(),onFinish:saveHistory)));}
}

class HomeTab extends StatelessWidget {final String name,level;final ValueChanged<String> onLevel;final VoidCallback onStart,onLearn;const HomeTab({super.key,required this.name,required this.level,required this.onLevel,required this.onStart,required this.onLearn});
 @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(18),children:[
 Row(children:[const CircleAvatar(backgroundColor:Color(0xFFE0EAFE),child:Icon(Icons.school,color:blue)),const SizedBox(width:10),const Expanded(child:Text('ONET Tutor',style:TextStyle(fontWeight:FontWeight.bold,fontSize:21))),IconButton(onPressed:()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('ไม่มีการแจ้งเตือนใหม่'))),icon:const Icon(Icons.notifications_none))]),
 const SizedBox(height:16),Container(padding:const EdgeInsets.all(22),decoration:BoxDecoration(gradient:const LinearGradient(colors:[blue,Color(0xFF6094F5)]),borderRadius:BorderRadius.circular(24)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('สวัสดี $name 👋',style:const TextStyle(color:Colors.white,fontSize:17)),const SizedBox(height:8),const Text('พร้อมพัฒนาคะแนน O-NET หรือยัง?',style:TextStyle(color:Colors.white,fontSize:22,fontWeight:FontWeight.bold)),const SizedBox(height:14),FilledButton.tonal(onPressed:onStart,child:const Text('เริ่มทำข้อสอบ'))])),
 const SizedBox(height:24),const Text('เลือกระดับชั้น',style:TextStyle(fontSize:19,fontWeight:FontWeight.bold)),const SizedBox(height:10),
 Wrap(spacing:9,children:levels.map((x)=>ChoiceChip(label:Text(x),selected:level==x,onSelected:(_)=>onLevel(x))).toList()),
 const SizedBox(height:22),const Text('เมนูการเรียน',style:TextStyle(fontSize:19,fontWeight:FontWeight.bold)),const SizedBox(height:10),
 Row(children:[Expanded(child:ActionCard(icon:Icons.menu_book,title:'บทเรียน',subtitle:'ทบทวนเนื้อหา',onTap:onLearn)),const SizedBox(width:10),Expanded(child:ActionCard(icon:Icons.fact_check,title:'คลังข้อสอบ',subtitle:'ฝึกทำโจทย์',onTap:onStart))]),
 const SizedBox(height:18),const Card(child:Padding(padding:EdgeInsets.all(15),child:Row(children:[Icon(Icons.lightbulb_outline,color:Colors.orange),SizedBox(width:10),Expanded(child:Text('เคล็ดลับ: ฝึกทำข้อสอบสม่ำเสมอ และอ่านคำอธิบายหลังตอบทุกครั้ง'))]))),
 ]);
}

class ActionCard extends StatelessWidget{final IconData icon;final String title,subtitle;final VoidCallback onTap;const ActionCard({super.key,required this.icon,required this.title,required this.subtitle,required this.onTap});@override Widget build(BuildContext context)=>Card(child:InkWell(borderRadius:BorderRadius.circular(16),onTap:onTap,child:Padding(padding:const EdgeInsets.all(16),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Icon(icon,color:blue,size:30),const SizedBox(height:12),Text(title,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:16)),Text(subtitle,style:const TextStyle(color:Colors.black54,fontSize:12))]))));}

class LessonsTab extends StatelessWidget{final String level;final List<Question> questions;final ValueChanged<String> onQuiz;const LessonsTab({super.key,required this.level,required this.questions,required this.onQuiz});@override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(18),children:[Text('บทเรียน $level',style:const TextStyle(fontSize:23,fontWeight:FontWeight.bold)),const Text('เลือกวิชาเพื่อดูหัวข้อฝึกฝนและทำแบบทดสอบ',style:TextStyle(color:Colors.black54)),const SizedBox(height:14),...subjects.map((s){final count=questions.where((q)=>q.level==level&&q.subject==s).length;return Card(child:ListTile(leading:const CircleAvatar(child:Icon(Icons.book)),title:Text(s),subtitle:Text('$count ข้อฝึกหัดในคลังตัวอย่าง'),trailing:const Icon(Icons.chevron_right),onTap:()=>onQuiz(s)));})]);}

class QuizSelectTab extends StatelessWidget{final String level;final List<Question> questions;final ValueChanged<String> onQuiz;const QuizSelectTab({super.key,required this.level,required this.questions,required this.onQuiz});@override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(18),children:[Text('คลังข้อสอบ $level',style:const TextStyle(fontSize:23,fontWeight:FontWeight.bold)),const Text('เลือกวิชาที่ต้องการฝึกทำ',style:TextStyle(color:Colors.black54)),const SizedBox(height:14),...subjects.map((s){final n=questions.where((q)=>q.level==level&&q.subject==s).length;return Card(child:ListTile(leading:const Icon(Icons.assignment_outlined,color:blue),title:Text(s),subtitle:Text('$n ข้อ • แบบฝึกหัด'),trailing:const Icon(Icons.play_circle_outline),onTap:()=>onQuiz(s)));})]);}

class StatsTab extends StatelessWidget{final List<Map<String,dynamic>> history;const StatsTab({super.key,required this.history});@override Widget build(BuildContext context){final total=history.length;final pct=total==0?0:history.fold<int>(0,(a,h)=>a+((h['score'] as num).toInt()*100/(h['total'] as num).toInt()).round())~/total;return ListView(padding:const EdgeInsets.all(18),children:[const Text('สถิติการฝึกฝน',style:TextStyle(fontSize:23,fontWeight:FontWeight.bold)),const SizedBox(height:14),Row(children:[Expanded(child:_StatCard(title:'จำนวนครั้ง',value:'$total',icon:Icons.assignment)),const SizedBox(width:10),Expanded(child:_StatCard(title:'คะแนนเฉลี่ย',value:'$pct%',icon:Icons.trending_up))]),const SizedBox(height:20),const Text('ประวัติการทำข้อสอบ',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold)),if(history.isEmpty)const Padding(padding:EdgeInsets.all(25),child:Text('ยังไม่มีประวัติ ลองทำข้อสอบสักชุดนะ')), ...history.map((h)=>Card(child:ListTile(leading:const Icon(Icons.history,color:blue),title:Text('${h['subject']} • ${h['level']}'),subtitle:Text((h['date'] as String).substring(0,16).replaceFirst('T',' ')),trailing:Text('${h['score']}/${h['total']}',style:const TextStyle(fontWeight:FontWeight.bold)))))]);}}
class _StatCard extends StatelessWidget{final String title,value;final IconData icon;const _StatCard({required this.title,required this.value,required this.icon});@override Widget build(BuildContext context)=>Card(child:Padding(padding:const EdgeInsets.all(16),child:Column(children:[Icon(icon,color:blue,size:28),Text(value,style:const TextStyle(fontSize:25,fontWeight:FontWeight.bold)),Text(title,style:const TextStyle(color:Colors.black54))])));}

class ProfileTab extends StatelessWidget{final String name,email;final Future<void> Function() onLogout;final VoidCallback onAdmin;const ProfileTab({super.key,required this.name,required this.email,required this.onLogout,required this.onAdmin});@override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(18),children:[const Text('โปรไฟล์',style:TextStyle(fontSize:23,fontWeight:FontWeight.bold)),const SizedBox(height:18),Card(child:ListTile(leading:const CircleAvatar(child:Icon(Icons.person)),title:Text(name),subtitle:Text(email))),Card(child:ListTile(leading:const Icon(Icons.admin_panel_settings),title:const Text('จัดการคลังข้อสอบ (โหมดทดลอง)'),subtitle:const Text('เพิ่มข้อฝึกหัดลงในเครื่องนี้'),onTap:onAdmin)),const Card(child:Padding(padding:EdgeInsets.all(14),child:Text('บัญชีในรุ่นนี้เป็นโปรไฟล์ทดลองที่เก็บในเครื่อง ยังไม่ใช่ระบบล็อกอินออนไลน์หรือระบบความปลอดภัยสำหรับเผยแพร่จริง'))),const SizedBox(height:10),OutlinedButton.icon(onPressed:()=>onLogout(),icon:const Icon(Icons.logout),label:const Text('ออกจากโปรไฟล์'))]);}

class AdminPage extends StatefulWidget{final String level;final Future<void> Function(Question) onAdd;const AdminPage({super.key,required this.level,required this.onAdd});@override State<AdminPage> createState()=>_AdminPageState();}
class _AdminPageState extends State<AdminPage>{String level='ป.6',subject=subjects.first;final q=TextEditingController(),a=TextEditingController(),b=TextEditingController(),c=TextEditingController(),d=TextEditingController(),ex=TextEditingController();int answer=0;@override void initState(){super.initState();level=widget.level;}@override void dispose(){for(final x in [q,a,b,c,d,ex]){x.dispose();}super.dispose();}
 Future<void> save()async{final choices=[a.text,b.text,c.text,d.text];if(q.text.trim().isEmpty||choices.any((x)=>x.trim().isEmpty)||ex.text.trim().isEmpty){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('กรอกโจทย์ ตัวเลือก และคำอธิบายให้ครบ')));return;}await widget.onAdd(Question(level:level,subject:subject,question:q.text.trim(),choices:choices,answer:answer,explanation:ex.text.trim()));if(mounted){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('เพิ่มข้อฝึกหัดในเครื่องแล้ว')));Navigator.pop(context);}}
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('เพิ่มข้อฝึกหัด')),body:ListView(padding:const EdgeInsets.all(18),children:[const Text('ระดับชั้น'),DropdownButtonFormField(value:level,items:levels.map((x)=>DropdownMenuItem(value:x,child:Text(x))).toList(),onChanged:(v)=>setState(()=>level=v!)),const SizedBox(height:12),const Text('วิชา'),DropdownButtonFormField(value:subject,items:subjects.map((x)=>DropdownMenuItem(value:x,child:Text(x))).toList(),onChanged:(v)=>setState(()=>subject=v!)),const SizedBox(height:12),TextField(controller:q,decoration:const InputDecoration(labelText:'โจทย์',border:OutlineInputBorder())),for(int i=0;i<4;i++)Padding(padding:const EdgeInsets.only(top:10),child:TextField(controller:[a,b,c,d][i],decoration:InputDecoration(labelText:'ตัวเลือก ${i+1}',border:const OutlineInputBorder()))),const SizedBox(height:12),co...child:const Text('บันทึกข้อฝึกหัด'))]));}
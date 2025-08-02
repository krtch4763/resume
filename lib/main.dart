import 'package:flutter/material.dart';

void main() {
  runApp(MyResumeApp());
}

class MyResumeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Resume App',
      home: ResumePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ResumePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Resume'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            // รูปภาพ
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/tiw.jpg'),
            ),

            SizedBox(height: 16),

            // ชื่อ - นามสกุล
            Text(
              'กฤษติชิต ฤทธิ์ศักดิ์',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 8),

            Divider(thickness: 1.5),

            SizedBox(height: 16),

            // ภูมิลำเนา
            InfoCard(
              icon: Icons.home,
              title: 'ภูมิลำเนา',
              content: '79/2 หมู่ 5 ตำบลบ้านกลาง อำเภอวังทอง จังหวัดพิษณุโลก',
            ),

            SizedBox(height: 16),

            // งานอดิเรก
            InfoCard(
              icon: Icons.star,
              title: 'งานอดิเรก',
              content: '- ร้องเพลง\n- เล่นดนตรี\n- เล่นเกม',
            ),

            SizedBox(height: 16),

            // ประวัติการศึกษา
            InfoCard(
              icon: Icons.school,
              title: 'ประวัติการศึกษา',
              content: '- ประถมศึกษา: โรงเรียนบ้านนาพราน ปีที่จบ 2559\n- มัธยมศึกษาตอนต้น: โรงเรียนบ้านนาพราน ปีที่จบ 2563\n- มัธยมศึกษาตอนปลาย: โรงเรียนบ้านกลางพิทยาคม ปีที่จบ 2566',
            ),

          ],
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;

  InfoCard({required this.icon, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 28, color: Colors.teal),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(content, style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

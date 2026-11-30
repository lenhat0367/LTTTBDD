import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Demo',
      home: ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24),

              // 1. TopBar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.arrow_back_ios_new, size: 18, color: Color(0xFF0F172A)),
                  ),
                  Text(
                    'Profile',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                  ),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.share, size: 18, color: Color(0xFF0F172A)),
                  ),
                ],
              ),

              SizedBox(height: 20),

              // 2. Profile Header
              Center(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 66,
                          backgroundColor: Color(0xFFE2E8F0),
                          child: CircleAvatar(
                            radius: 63,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 59,
                              backgroundImage: AssetImage('images/avatar.png'),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 2,
                          right: 2,
                          child: CircleAvatar(
                            radius: 18,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 15,
                              backgroundColor: Color(0xFF0284C7),
                              child: Icon(Icons.check, color: Colors.white, size: 18),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Alex Rivers',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Lead Mobile Engineer',
                      style: TextStyle(fontSize: 15, color: Color(0xFF64748B)),
                    ),
                    SizedBox(height: 10),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.location_on, size: 14, color: Color(0xFF64748B)),
                          SizedBox(width: 4),
                          Text('Tokyo, Japan', style: TextStyle(fontSize: 13, color: Color(0xFF475569))),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24),

              // 3. Stats Card
              Container(
                padding: EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Text('148', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
                        SizedBox(height: 4),
                        Text('Projects', style: TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                      ],
                    ),
                    Container(width: 1, height: 28, color: Color(0xFFE2E8F0)),
                    Column(
                      children: [
                        Text('9 Yrs', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
                        SizedBox(height: 4),
                        Text('Experience', style: TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                      ],
                    ),
                    Container(width: 1, height: 28, color: Color(0xFFE2E8F0)),
                    Column(
                      children: [
                        Text('4.9', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
                        SizedBox(height: 4),
                        Text('Rating', style: TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24),

              // 4. About Me
              Text(
                'About Me',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
              ),
              SizedBox(height: 8),
              Text(
                'Passionate Lead Mobile Engineer specialized in Flutter, Dart, and building high-performance cross-platform applications. Focused on elegant architecture, intuitive UX, and design systems.',
                style: TextStyle(fontSize: 14, color: Color(0xFF475569), height: 1.5),
              ),

              SizedBox(height: 24),

              // 5. Skills & Expertise 
              Text(
                'Skills & Expertise',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(color: Color(0xFFE0F2FE), borderRadius: BorderRadius.circular(20)),
                    child: Row(
                      children: [
                        Icon(Icons.flutter_dash, size: 16, color: Color(0xFF0284C7)),
                        SizedBox(width: 6),
                        Text('Flutter', style: TextStyle(color: Color(0xFF0284C7), fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  SizedBox(width: 8),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(color: Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(20)),
                    child: Row(
                      children: [
                        Icon(Icons.code, size: 16, color: Color(0xFF15803D)),
                        SizedBox(width: 6),
                        Text('Dart', style: TextStyle(color: Color(0xFF15803D), fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  SizedBox(width: 8),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(color: Color(0xFFFFE4E6), borderRadius: BorderRadius.circular(20)),
                    child: Row(
                      children: [
                        Icon(Icons.layers, size: 16, color: Color(0xFFBE123C)),
                        SizedBox(width: 6),
                        Text('Clean Arch', style: TextStyle(color: Color(0xFFBE123C), fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(color: Color(0xFFF3E8FF), borderRadius: BorderRadius.circular(20)),
                    child: Row(
                      children: [
                        Icon(Icons.design_services, size: 16, color: Color(0xFF7E22CE)),
                        SizedBox(width: 6),
                        Text('UI/UX', style: TextStyle(color: Color(0xFF7E22CE), fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  SizedBox(width: 8),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(color: Color(0xFFFEF3C7), borderRadius: BorderRadius.circular(20)),
                    child: Row(
                      children: [
                        Icon(Icons.local_fire_department, size: 16, color: Color(0xFFB45309)),
                        SizedBox(width: 6),
                        Text('Firebase', style: TextStyle(color: Color(0xFFB45309), fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 24),

              // 6. Featured Projects
              Text(
                'Featured Projects',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Card(
                      color: Colors.white,
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            'images/project_eshop.png',
                            height: 85,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                          Padding(
                            padding: EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('E-Shop Flutter', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
                                SizedBox(height: 4),
                                Text('Mobile App • 2026', style: TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Card(
                      color: Colors.white,
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            'images/project.png',
                            height: 85,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                          Padding(
                            padding: EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Crypto Vault', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
                                SizedBox(height: 4),
                                Text('Finance • Clean Arch', style: TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 24),

              // 7. Contact Card 
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(Icons.alternate_email, size: 18, color: Color(0xFF475569)),
                      ),
                      title: Text('Contact Information', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
                      trailing: Icon(Icons.chevron_right, color: Color(0xFF64748B)),
                    ),
                    Divider(height: 1, color: Color(0xFFF1F5F9)),
                    ListTile(
                      leading: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(Icons.email, size: 18, color: Color(0xFF475569)),
                      ),
                      title: Text('alex.rivers@email.com', style: TextStyle(color: Color(0xFF334155))),
                      trailing: Icon(Icons.chevron_right, color: Color(0xFF64748B)),
                    ),
                    Divider(height: 1, color: Color(0xFFF1F5F9)),
                    ListTile(
                      leading: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(Icons.phone, size: 18, color: Color(0xFF475569)),
                      ),
                      title: Text('+81 (90) 1234-5678', style: TextStyle(color: Color(0xFF334155))),
                      trailing: Icon(Icons.chevron_right, color: Color(0xFF64748B)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
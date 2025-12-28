import 'package:flutter/material.dart';
import 'motion_tracker.dart';
import 'explorer_tool.dart';
import 'light_meter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const SensorDashboard(),
    );
  }
}

class SensorDashboard extends StatelessWidget {
  const SensorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Báo Cáo Chương 20: Sensors")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMenuItem(
            context,
            title: "1. Motion Tracker",
            subtitle: "Đo lắc/nhảy (Gia tốc kế)",
            icon: Icons.directions_run,
            color: Colors.blue,
            destination: const MotionTracker(),
          ),
          _buildMenuItem(
            context,
            title: "2. Explorer Tool",
            subtitle: "GPS & La bàn (Từ kế)",
            icon: Icons.explore,
            color: Colors.orange,
            destination: const ExplorerTool(),
          ),
          _buildMenuItem(
            context,
            title: "3. Light Meter",
            subtitle: "Đo độ sáng (Cảm biến quang)",
            icon: Icons.wb_sunny,
            color: Colors.yellow[700]!,
            destination: const LightMeter(),
          ),
          const SizedBox(height: 20),
          const Text(
            "Lưu ý: Chạy trên thiết bị thật để có kết quả chính xác.",
            textAlign: TextAlign.center,
            style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey),
          )
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context,
      {required String title,
        required String subtitle,
        required IconData icon,
        required Color color,
        required Widget destination}) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => destination),
          );
        },
      ),
    );
  }
}
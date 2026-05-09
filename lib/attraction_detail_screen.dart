import 'package:flutter/material.dart';

// เปลี่ยนมาใช้ StatelessWidget ได้เลยเพราะไม่ต้องดึง API ซ้ำแล้ว
class AttractionDetailPage extends StatelessWidget {
  // รับข้อมูลทั้งก้อนที่ถูกส่งมาจากหน้า List
  final Map<String, dynamic> attractionData;

  const AttractionDetailPage({super.key, required this.attractionData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                'assets/images/${attractionData['coverimage'] ?? ''}',
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const SizedBox(
                  height: 200,
                  child: Center(child: Icon(Icons.broken_image, size: 50)),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'ID: ${attractionData['id']}',
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              Text(
                attractionData['name'] ?? 'Unknown',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                attractionData['detail'] ?? '',
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 10),

              // MOCKUP DATA SECTION สำหรับ Assignment
              const Text(
                'Mockup Details:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'This is static mockup data to fulfill the assignment requirement. '
                'In a real-world scenario, you might see additional information such as opening hours, '
                'ticket prices, or a map location here.',
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

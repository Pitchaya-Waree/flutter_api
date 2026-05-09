import 'package:flutter/material.dart';

String _normalizeAssetPath(String? imagePath) {
  if (imagePath == null || imagePath.isEmpty) return '';
  var normalized = imagePath.replaceFirst(RegExp(r'^asets/'), 'assets/');
  if (!normalized.startsWith('assets/')) {
    normalized = 'assets/images/$normalized';
  }
  return normalized;
}

class DetailScreen extends StatelessWidget {
  final int id;
  final String title;
  final Map<String, dynamic> itemData;

  const DetailScreen({
    super.key,
    required this.id,
    required this.title,
    required this.itemData,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Builder(
              builder: (context) {
                final imagePath = _normalizeAssetPath(
                  itemData['image'] as String?,
                );
                return imagePath.isNotEmpty
                    ? Image.asset(
                        imagePath,
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          height: 200,
                          color: Colors.grey,
                          child: const Icon(Icons.image, size: 100),
                        ),
                      )
                    : Container(
                        height: 200,
                        color: Colors.grey,
                        child: const Icon(Icons.image, size: 100),
                      );
              },
            ),
            const SizedBox(height: 20),
            Text(
              'Item ID: $id',
              style: const TextStyle(fontSize: 18, color: Colors.blueGrey),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 10),

            // 🟢 MOCKUP DATA SECTION (ตามที่โจทย์สั่ง)
            const Text(
              'Mockup Details:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              'This is static mockup data to fulfill the assignment requirement. '
              'The ${itemData['brand']} ${itemData['name']} offers excellent performance with ${itemData['specs']}. '
              'Currently priced at ${itemData['price']}, it is highly rated by users. '
              'For now, imagine a detailed breakdown of benchmarks listed here.',
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Go Back'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

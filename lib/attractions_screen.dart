import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'attraction_detail_screen.dart';

class AttractionsPage extends StatefulWidget {
  const AttractionsPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _AttractionsPageState();
  }
}

class _AttractionsPageState extends State<AttractionsPage> {
  List<dynamic> _attractions = [];
  bool _isLoading = true; // เพิ่มสถานะ Loading ป้องกันแอปจอขาวตอนรอดึงข้อมูล

  @override
  void initState() {
    super.initState();
    _fetchAttractions();
  }

  Future<void> _fetchAttractions() async {
    final response = await http.get(
      Uri.parse('https://api.jsonbin.io/v3/b/69ff0cec250b1311c326078f'),
    );

    if (response.statusCode == 200) {
      final decodedData = json.decode(response.body);
      setState(() {
        // แก้ไขให้รองรับโครงสร้างข้อมูลของ JSONBin
        _attractions = decodedData['record'] ?? decodedData;
        _isLoading = false;
      });
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pitchaya 6706074')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _attractions.length,
              itemBuilder: (context, index) {
                final attraction = _attractions[index];

                final imageUrl = attraction['coverimage'] ?? '';

                return ListTile(
                  leading: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.2,
                    child: Image.asset(
                      'assets/images/$imageUrl',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.error),
                    ),
                  ),
                  title: Text(attraction['name'] ?? 'No Name'),
                  subtitle: Text(
                    attraction['detail'] ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        // ส่งข้อมูล attraction ไปทั้งก้อนเลย ไม่ต้องส่งแค่ ID
                        builder: (context) =>
                            AttractionDetailPage(attractionData: attraction),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}

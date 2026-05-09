import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'detail_screen.dart';

String _normalizeAssetPath(String? imagePath) {
  if (imagePath == null || imagePath.isEmpty) return '';
  var normalized = imagePath.replaceFirst(RegExp(r'^asets/'), 'assets/');
  if (!normalized.startsWith('assets/')) {
    normalized = 'assets/images/$normalized';
  }
  return normalized;
}

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _ListScreenState();
  }
}

class _ListScreenState extends State<ListScreen> {
  List<dynamic> _items = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    final url = 'https://api.jsonbin.io/v3/b/69ff0cec250b1311c326078f';

    try {
      final response = await http.get(Uri.parse(url));
      final decodedData = json.decode(response.body);

      setState(() {
        _items = decodedData['record'] ?? decodedData;
        _isLoading = false;
      });
    } catch (error) {
      print('Error fetching data: $error');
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
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.blueGrey,
                      child: Icon(Icons.memory, color: Colors.white),
                    ),

                    title: Text(
                      '${item['brand']} ${item['name']}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    subtitle: Text(
                      '${item['specs']}\nPrice: ${item['price']}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    // แสดงรูปภาพ
                    trailing: SizedBox(
                      width: 60,
                      height: 60,
                      child: Builder(
                        builder: (context) {
                          final imagePath = _normalizeAssetPath(
                            item['images'] as String?,
                          );
                          return imagePath.isNotEmpty
                              ? Image.asset(
                                  imagePath,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Icon(Icons.broken_image),
                                )
                              : const Icon(Icons.broken_image);
                        },
                      ),
                    ),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailScreen(
                            id: item['id'],
                            title: item['name'],
                            itemData: item,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}

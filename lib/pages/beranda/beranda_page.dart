import 'package:flutter/material.dart';
import './search_field.dart';
import './menu_list.dart';
import './menu_card.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  List<Map<String, dynamic>> _filteredMobilList = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredMobilList = mobilList;
    _searchController.addListener(_filterMobilList);
  }

  void _filterMobilList() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredMobilList = mobilList.where((item) {
        final judul = item['judul']?.toLowerCase() ?? '';
        return judul.contains(query);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterMobilList);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red[900],
        title: SearchField(controller: _searchController),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12.0,
                mainAxisSpacing: 12.0,
                mainAxisExtent: 280,
              ),
              itemCount: _filteredMobilList.length,
              itemBuilder: (_, index) {
                final item = _filteredMobilList[index];
                return MenuCard(
                  judul: item['judul'] ?? '',
                  harga: item['harga'] ?? '',
                  foto: item['foto'] ?? '',
                  deskripsi: item['deskripsi'] ?? '',
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

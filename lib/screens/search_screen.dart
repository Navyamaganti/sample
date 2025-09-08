import 'package:flutter/material.dart';
import '../models/item_model.dart';
import '../widgets/search_bar_widget.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences/shared_preferences.dart';
import 'detail_screen.dart';
import 'dart:convert';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<ItemModel> items = [
    ItemModel(name: "Software Engineer", type: "job role"),
    ItemModel(name: "Data Scientist", type: "job role"),
    ItemModel(name: "Product Manager", type: "job role"),
    ItemModel(name: "Hyderabad", type: "location"),
    ItemModel(name: "Bangalore", type: "location"),
    ItemModel(name: "Chennai", type: "location"),
    ItemModel(name: "Sales Executive", type: "job role"),
    ItemModel(name: "Mumbai", type: "location"),
  ];

  List<ItemModel> filteredItems = [];
  List<ItemModel> savedItems = [];

  @override
  void initState() {
    super.initState();
    filteredItems = items; // show all initially
    _loadSavedItems();
  }

  void _filterSearch(String query) {
    setState(() {
      filteredItems = items
          .where(
            (item) => item.name.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  Future<void> _loadSavedItems() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('savedItems') ?? [];
    setState(() {
      savedItems = saved.map((e) {
        final map = json.decode(e);
        return ItemModel(name: map['name'], type: map['type']);
      }).toList();
    });
  }

  Future<void> _saveItem(ItemModel item) async {
    final prefs = await SharedPreferences.getInstance();
    savedItems.add(item);
    final saved = savedItems
        .map((e) => json.encode({'name': e.name, 'type': e.type}))
        .toList();
    await prefs.setStringList('savedItems', saved);
    setState(() {});
  }

  Future<void> _removeItem(ItemModel item) async {
    final prefs = await SharedPreferences.getInstance();
    savedItems.removeWhere((e) => e.name == item.name && e.type == item.type);
    final saved = savedItems
        .map((e) => json.encode({'name': e.name, 'type': e.type}))
        .toList();
    await prefs.setStringList('savedItems', saved);
    setState(() {});
  }

  bool _isSaved(ItemModel item) {
    return savedItems.any((e) => e.name == item.name && e.type == item.type);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search Example")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            SearchBarWidget(
              controller: _searchController,
              onChanged: _filterSearch,
            ),
            SizedBox(height: 20),
            Text('Saved Items:', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(
              height: 80,
              child: ListView.builder(
                itemCount: savedItems.length,
                itemBuilder: (context, index) {
                  final item = savedItems[index];
                  return ListTile(
                    title: Text(item.name),
                    subtitle: Text(item.type),
                    trailing: IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () => _removeItem(item),
                    ),
                  );
                },
              ),
            ),
            Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: filteredItems.length,
                itemBuilder: (context, index) {
                  final item = filteredItems[index];
                  return Card(
                    child: ListTile(
                      leading: Icon(
                        item.type == "location"
                            ? Icons.location_on
                            : Icons.work,
                      ),
                      title: Text(item.name),
                      subtitle: Text(item.type),
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(
                              item: item,
                              isSaved: _isSaved(item),
                              onSave: () async {
                                await _saveItem(item);
                                Navigator.pop(context);
                              },
                              onRemove: () async {
                                await _removeItem(item);
                                Navigator.pop(context);
                              },
                            ),
                          ),
                        );
                        _loadSavedItems();
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

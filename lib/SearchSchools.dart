import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: SchoolSearchContainer()));
}

class SchoolSearchContainer extends StatefulWidget {
  const SchoolSearchContainer({super.key});

  @override
  _SchoolSearchContainerState createState() => _SchoolSearchContainerState();
}

class _SchoolSearchContainerState extends State<SchoolSearchContainer> {
  List<Map<String, dynamic>> schools = [
    {"schoolId": 1, "schoolName": "ABC International School"},
    {"schoolId": 2, "schoolName": "Apex Public School"},
    {"schoolId": 3, "schoolName": "Bright Future Academy"},
    {"schoolId": 4, "schoolName": "Central High School"},
  ];

  List<Map<String, dynamic>> filteredSchools = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    searchController.addListener(() {
      filterSchools();
    });
  }

  void filterSchools() {
    String query = searchController.text.toLowerCase();

    if (query.isEmpty) {
      setState(() {
        filteredSchools = [];
      });
    } else {
      List<Map<String, dynamic>> suggestions = schools.where((school) {
        String schoolName = (school["schoolName"] ?? "").toLowerCase();
        return schoolName.startsWith(query);
      }).toList();

      setState(() {
        filteredSchools = suggestions;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search Schools in Container"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Search Bar
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                labelText: "Search Schools",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
            SizedBox(height: 20),

            // Only show container if filteredSchools is not empty
            if (filteredSchools.isNotEmpty)
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  border: Border.all(color: Colors.blue, width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: filteredSchools.map((school) {
                    return ListTile(
                      title: Text(school["schoolName"] ?? ""),
                      leading: Icon(Icons.school),
                    );
                  }).toList(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

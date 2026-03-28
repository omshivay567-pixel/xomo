import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List barbers = [];

  fetchBarbers() async {
    var res = await http.get(
      Uri.parse('http://10.0.2.2:5000/api/barbers/nearby?lat=26.85&lng=80.95')
    );

    setState(() {
      barbers = jsonDecode(res.body);
    });
  }

  @override
  void initState() {
    super.initState();
    fetchBarbers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("XOMO")),
      body: barbers.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: barbers.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(barbers[index]['name'] ?? 'Barber'),
                  subtitle: Text("Available"),
                );
              },
            ),
    );
  }
}

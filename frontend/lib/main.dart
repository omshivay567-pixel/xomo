import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Home());
  }
}

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  LatLng position = LatLng(26.85,80.95);

  fetchBarbers() async {
    await http.get(Uri.parse('http://10.0.2.2:5000/api/barbers/nearby?lat=26.85&lng=80.95'));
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
      body: GoogleMap(
        initialCameraPosition: CameraPosition(target: position, zoom: 14),
        markers: {
          Marker(markerId: MarkerId("user"), position: position)
        },
      ),
    );
  }
}

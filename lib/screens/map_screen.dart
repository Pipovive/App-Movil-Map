import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _mapController;

  final CameraPosition _cameraPosition = CameraPosition(
    target: LatLng(3.4997778, -76.3047222),
    zoom: 18,
  );

  final Set<Marker> _markers = {
    Marker(
      markerId: MarkerId("Home"),
      position: LatLng(3.4997778, -76.3047222),
      infoWindow: InfoWindow(title: "Mi hogar"),
    ),
  };

  void addMarker(LatLng dataLat) async {
    TextEditingController textEditingController = TextEditingController();

    String? title = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Digita un nombre para tu marcador"),
          content: TextField(
            controller: textEditingController,
            decoration: InputDecoration(hintText: "Restautante..."),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(null),
              child: Text("Cancelar"),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(textEditingController.text),
              child: Text("Guardar"),
            ),
          ],
        );
      },
    );

    if (title != null && title.isNotEmpty) {
      setState(() {
        _markers.add(
          Marker(
            markerId: MarkerId(dataLat.toString()),
            position: dataLat,
            infoWindow: InfoWindow(title: title),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Map Flutter")),
      body: GoogleMap(
        initialCameraPosition: _cameraPosition,
        markers: _markers,
        onTap: (dataLat) => addMarker(dataLat),
      ),
    );
  }
}

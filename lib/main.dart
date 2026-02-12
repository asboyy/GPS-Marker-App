import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Google Maps Marker App',
      debugShowCheckedModeBanner: false,
      home: MapSample(),
    );
  }
}

class MapSample extends StatefulWidget {
  const MapSample({super.key});

  @override
  _MapSampleState createState() => _MapSampleState();
}

class _MapSampleState extends State<MapSample> {
  late GoogleMapController mapController;

  // Lokasi tiap kota
  final LatLng _jakarta = const LatLng(-6.200000, 106.816666);
  final LatLng _bandung = const LatLng(-6.9175, 107.6191);
  final LatLng _surabaya = const LatLng(-7.2575, 112.7521);

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  // Fungsi untuk pindah kamera ke lokasi kota tertentu
  void _goToLocation(LatLng target, double zoom) {
    mapController.animateCamera(CameraUpdate.newCameraPosition(
      CameraPosition(target: target, zoom: zoom),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Peta Lokasi dengan Marker'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition: CameraPosition(
              target: _jakarta,
              zoom: 6.5,
            ),
            markers: {
              Marker(
                markerId: const MarkerId('jakarta'),
                position: _jakarta,
                infoWindow: const InfoWindow(
                  title: 'Jakarta',
                  snippet: 'Ibu Kota Indonesia',
                ),
                icon: BitmapDescriptor.defaultMarkerWithHue(
                    BitmapDescriptor.hueRed),
              ),
              Marker(
                markerId: const MarkerId('bandung'),
                position: _bandung,
                infoWindow: const InfoWindow(
                  title: 'Bandung',
                  snippet: 'Kota Kembang',
                ),
                icon: BitmapDescriptor.defaultMarkerWithHue(
                    BitmapDescriptor.hueBlue),
              ),
              Marker(
                markerId: const MarkerId('surabaya'),
                position: _surabaya,
                infoWindow: const InfoWindow(
                  title: 'Surabaya',
                  snippet: 'Kota Pahlawan',
                ),
                icon: BitmapDescriptor.defaultMarkerWithHue(
                    BitmapDescriptor.hueGreen),
              ),
            },
          ),
          // Tombol navigasi kota
          Positioned(
            bottom: 20,
            left: 10,
            right: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => _goToLocation(_jakarta, 11.0),
                  child: const Text('Jakarta'),
                ),
                ElevatedButton(
                  onPressed: () => _goToLocation(_bandung, 11.0),
                  child: const Text('Bandung'),
                ),
                ElevatedButton(
                  onPressed: () => _goToLocation(_surabaya, 11.0),
                  child: const Text('Surabaya'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

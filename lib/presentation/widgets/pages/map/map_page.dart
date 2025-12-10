import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  static const LatLng kimep = LatLng(43.241912, 76.954392);

  GoogleMapController? _mapController;
  BitmapDescriptor _kimepIcon = BitmapDescriptor.defaultMarker;

  @override
  void initState() {
    super.initState();
    _loadMarkerIcon();
  }

  Future<void> _loadMarkerIcon() async {
    final icon = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(64, 64)),
      'assets/icons/kimep_marker.png',
    );
    if (!mounted) return;
    setState(() {
      _kimepIcon = icon;
    });
  }

  void _goToKimep() {
    _mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        const CameraPosition(
          target: kimep,
          zoom: 17,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: kimep,
          zoom: 16,
        ),
        onMapCreated: (controller) {
          _mapController = controller;
        },
        markers: {
          Marker(
            markerId: const MarkerId('kimep'),
            position: kimep,
            icon: _kimepIcon,
            infoWindow: const InfoWindow(
              title: 'KIMEP University',
              snippet: 'Main campus',
            ),
          ),
        },
        myLocationButtonEnabled: false,
        zoomControlsEnabled: false,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 56.0), 
        child: FloatingActionButton(
          onPressed: _goToKimep,
          child: const Icon(Icons.my_location),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }
}

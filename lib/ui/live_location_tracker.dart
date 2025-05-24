import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class LiveLocationTracker extends StatefulWidget {
  @override
  State<LiveLocationTracker> createState() => LiveLocationTrackerState();
}

class LiveLocationTrackerState extends State<LiveLocationTracker> {
  late GoogleMapController mapController;
  Position? _currentPosition;
  Marker? _marker;
  List<LatLng> _polylineCoordinates = [];
  Timer? _timer;

  final CameraPosition _initialPosition = CameraPosition(
    target: LatLng(24.806391215171562, 88.93552017990959),
    zoom: 14.0,
  );

  @override
  void initState() {
    super.initState();
    _startLocationUpdates();
  }

  void _startLocationUpdates() async {
    _currentPosition = await _getCurrentLocation();

    _timer = Timer.periodic(Duration(seconds: 10), (timer) async {
      _currentPosition = await _getCurrentLocation();
      _updateMarkerAndPolyline();
    });
  }

  Future<Position> _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  void _updateMarkerAndPolyline() {
    if (_currentPosition == null) return;
    LatLng latLng = LatLng(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
    );

    setState(() {
      _polylineCoordinates.add(latLng);
      _marker = Marker(
        markerId: MarkerId("currentLocation"),
        position: latLng,
        infoWindow: InfoWindow(
          title: "My current location",
          snippet:
          "Lat: ${latLng.latitude}, Lng: ${latLng.longitude}",
        ),
      );

      mapController.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: latLng, zoom: 16),
        ),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Live Location Tracker")),
      body: GoogleMap(
        initialCameraPosition: _initialPosition,
        onMapCreated: (GoogleMapController controller) {
          mapController = controller;
        },
        myLocationEnabled: true,
        markers: _marker != null ? {_marker!} : {},
        polylines: {
          Polyline(
            polylineId: PolylineId("route"),
            color: Colors.blue,
            width: 5,
            points: _polylineCoordinates,
          )
        },
      ),
    );
  }
}

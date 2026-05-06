import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tienda/services/google_maps_service.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => MapScreenState();
}

class MapScreenState extends State<MapScreen> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(-0.9336675819745641, -78.61508825200801),
    zoom: 16,
  );

  CameraPosition? _cameraPosition;

  List<String> _locationName = [];

  final _googleApiService = GoogleMapsService();

  @override
  void initState() {
    super.initState();
    // Vamos a consultar la localización
    _getUserPosition();
  }

  Future<void> _getUserPosition() async {
    try {
      final position = await _determinePosition();
      final GoogleMapController controller = await _controller.future;
      controller.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: LatLng(position.latitude, position.longitude),
            zoom: 16,
          ),
        ),
      );
    } catch (err) {
      print("Ha ocurrido un error: $err");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dirección")),
      body: Stack(
        children: [
          GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: _kGooglePlex,
            onMapCreated: (GoogleMapController controller) {
              _controller.complete(controller);
            },
            onCameraMove: (position) {
              _cameraPosition = position;
            },
            onCameraIdle: () async {
              final target = _cameraPosition?.target;
              // retrono temprano - early return
              if (target == null) return;

              final response = await _googleApiService.getAddress(
                lat: target.latitude,
                lng: target.longitude,
              );

              // Dirección
              final address = response.results?.firstOrNull?.formattedAddress
                  ?.split(",")
                  .firstOrNull;

              final city = response.results?.firstOrNull?.addressComponents
                  ?.firstWhere((value) {
                    return value.types?.contains("administrative_area_level_2") ?? false;
                  });

              // Provincia
              final state = response.results?.firstOrNull?.addressComponents
                  ?.firstWhere((value) {
                    return value.types?.contains(
                          "administrative_area_level_1",
                        ) ??
                        false;
                  });

              _locationName = [address ?? "", "${city?.longName ?? ""}, ${state?.longName ?? ""}"];
              setState(() {});
            },
            zoomControlsEnabled: false,
            webCameraControlEnabled: false,
          ),
          Positioned.fill(
            child: Icon(Icons.location_on, size: 40, color: Colors.red),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _getUserPosition,
        child: Icon(Icons.my_location),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .start,
          spacing: 16,
          children: [
            Text("Ubicación: ${_locationName.join(", ")}"),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  Navigator.pop(context, _locationName);
                },
                child: Text("Confirmar"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Determine the current position of the device.
///
/// When the location services are not enabled or permissions
/// are denied the `Future` will return an error.
Future<Position> _determinePosition() async {
  bool serviceEnabled;
  LocationPermission permission;

  // Test if location services are enabled.
  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    // Location services are not enabled don't continue
    // accessing the position and request users of the
    // App to enable the location services.
    return Future.error('Location services are disabled.');
  }

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      // Permissions are denied, next time you could try
      // requesting permissions again (this is also where
      // Android's shouldShowRequestPermissionRationale
      // returned true. According to Android guidelines
      // your App should show an explanatory UI now.
      return Future.error('Location permissions are denied');
    }
  }

  if (permission == LocationPermission.deniedForever) {
    // Permissions are denied forever, handle appropriately.
    return Future.error(
      'Location permissions are permanently denied, we cannot request permissions.',
    );
  }

  // When we reach here, permissions are granted and we can
  // continue accessing the position of the device.
  return await Geolocator.getCurrentPosition();
}

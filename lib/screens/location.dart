import 'package:flutter/material.dart';
import 'package:food_delivery/screens/cart/cart.dart';
import 'package:food_delivery/widget/appBar.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Location extends StatefulWidget {
  const Location({super.key});

  @override
  State<Location> createState() => _LocationState();
}

class _LocationState extends State<Location> {
  GoogleMapController? mapController;

  final LatLng _center = const LatLng(31.9539, 35.9106);

  @override
  void initState() {
    super.initState();
    checkLocationPermission();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(actions: [customAppbar(onTap: () {
        Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  Cart()),
                    );
      },),
      ],),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(target: _center, zoom: 12.0),

        markers: {
          Marker(
            markerId: MarkerId("amman"),
            position: _center,
            infoWindow: InfoWindow(title: "عمّان", snippet: "الأردن"),
          ),
        },
      ),
    );
  }
}

void addMarker(LatLng position, int markerId) {
  Marker m = new Marker(
    markerId: MarkerId("${MarkerId}"),
    visible: true,
    position: position,
  );
}

void getCurrentLocation() async {
  // bool check = aw checkLocationPermission();

  // if(check){
  //   Geolocator.getCurrentPosition(locationSettings:LocationSettings(accuracy: LocationAccuracy.low),);
  // }
}

void checkLocationPermission() async {
  LocationPermission permission = await Geolocator.requestPermission();

  if (permission == LocationPermission.deniedForever) {
    Geolocator.openAppSettings();
  } else if (permission == LocationPermission.always ||
      permission == LocationPermission.whileInUse) {
    checkLocationIsEnabled();
  }
}

void checkLocationIsEnabled() async {
  bool isEnabled = await Geolocator.isLocationServiceEnabled();

  if (!isEnabled) {
    await Geolocator.openLocationSettings();
  }
}

// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:geolocator/geolocator.dart';

// class GeoLocatorDemo extends StatefulWidget {
//   const GeoLocatorDemo({super.key});

//   @override
//   State<GeoLocatorDemo> createState() => _GeoLocatorDemoState();
// }

// class _GeoLocatorDemoState extends State<GeoLocatorDemo> {
//   Position? position;
//   Future<void> getLocation() async {
//     bool serviceEnabled;
//     LocationPermission permission;
//     String lattitude;
//     String longitude;

//     serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       Fluttertoast.showToast(msg: "Please enable location service");
//     }
//     permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         Fluttertoast.showToast(msg: "Permission denied");
//       }
//       if (permission == LocationPermission.deniedForever) {
//         Fluttertoast.showToast(msg: "Location Permission denied forever");
//       }
//       //if (permission == LocationPermission.whileInUse) {}
//       Position currentPosition = await Geolocator.getCurrentPosition();
//       Fluttertoast.showToast(
//           msg: "${position!.latitude} ${position!.longitude}");
//       setState(() {
//         position = currentPosition;
//         lattitude = currentPosition.latitude.toString();
//         longitude = currentPosition.longitude.toString();

//         print("Latitude: $lattitude");
//         print("Longitude: $longitude");
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//           title: Text("Location Demo"),
//         ),
//         body: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 position == null ? "Location" : position.toString(),
//                 style: TextStyle(fontSize: 20),
//               ),
//               ElevatedButton(
//                   onPressed: () async {
//                     await getLocation();
//                   },
//                   child: Text("Click to get location"))
//             ],
//           ),
//         ));
//   }
// }

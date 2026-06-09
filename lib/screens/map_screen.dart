import 'package:flutter/material.dart';

import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen
    extends StatefulWidget {

  final double latitude;

  final double longitude;

  final String title;

  const MapScreen({

    super.key,

    required this.latitude,

    required this.longitude,

    required this.title,
  });

  @override
  State<MapScreen>
      createState() =>
          _MapScreenState();
}

class _MapScreenState
    extends State<MapScreen> {

  late GoogleMapController
      mapController;

  @override
  Widget build(
      BuildContext context) {

    final LatLng position =
        LatLng(

      widget.latitude,

      widget.longitude,
    );

    return Scaffold(

      appBar: AppBar(

        title:
            Text(widget.title),

        backgroundColor:
            Colors.blue,

        foregroundColor:
            Colors.white,
      ),

      body: GoogleMap(

        initialCameraPosition:
            CameraPosition(

          target: position,

          zoom: 13,
        ),

        markers: {

          Marker(

            markerId:
                const MarkerId(
                    "location"),

            position:
                position,

            infoWindow:
                InfoWindow(

              title:
                  widget.title,
            ),
          ),
        },

        onMapCreated:
            (controller) {

          mapController =
              controller;
        },
      ),
    );
  }
}
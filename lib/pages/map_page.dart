import 'package:flutter/material.dart';
import 'package:yandex_maps_mapkit_lite/mapkit.dart';
import 'package:yandex_maps_mapkit_lite/yandex_map.dart';

class MapPage extends StatefulWidget {
  const MapPage({Key? key}) : super(key: key);

  @override
  _MapPageState createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  MapWindow? _mapWindow;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: YandexMap(
              onMapCreated: (mapWindow)  {
                _mapWindow = mapWindow;
                
                final cameraPosition = CameraPosition(
                  Point(latitude: 55.751225, longitude: 37.62954),
                  zoom: 17.0,
                  azimuth: 150.0,
                  tilt: 30.0,
                );
                
                _mapWindow!.map.move(
                  cameraPosition,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

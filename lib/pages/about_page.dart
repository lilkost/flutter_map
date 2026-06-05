import 'package:flutter/material.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';
import 'package:geolocator/geolocator.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  YandexMapController? _controller;
  bool _isLoadng = false;

  Point? _currentPosition;
  final List<PlacemarkMapObject> _placemarks = [];

  openModal(String text) {
    Scaffold.of(context).showBottomSheet((context) {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.blueGrey[100],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),
        ),
        height: 200,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.blueGrey[500],
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              SizedBox(height: 20),
              Column(
                children: [
                  Row(
                    children: [
                      Text("Нажата заправка под номером \n $text", softWrap: true, style: TextStyle(color: Colors.blueGrey[500], fontSize: 20),)
                    ],
                  ),
                  SizedBox(height: 20,),
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                        decoration: BoxDecoration(
                          color: Colors.blueGrey[500],
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text("АИ-92, 58р", style: TextStyle(color: Colors.white, fontSize: 14),),
                      ),
                      SizedBox(width: 10,),
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                        decoration: BoxDecoration(
                          color: Colors.blueGrey[500],
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text("АИ-95, 60р", style: TextStyle(color: Colors.white, fontSize: 14),),
                      ),
                      SizedBox(width: 10,),
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                        decoration: BoxDecoration(
                          color: Colors.blueGrey[500],
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text("АИ-100, 70р", style: TextStyle(color: Colors.white, fontSize: 14),),
                      ),
                    ],
                  )
                ],
              )
            ],
          ),
        ),
      );
    });
  }

  // Твои точки
  final List<Point> _myPoints = [
    Point(latitude: 56.255558, longitude: 43.939233),
    Point(latitude: 56.246781, longitude: 56.24678156),
    Point(latitude: 51.614749, longitude: 45.886996),
    Point(latitude: 56.303182, longitude: 43.920916),
    Point(latitude: 56.339462, longitude: 43.889053),
    Point(latitude: 56.238712, longitude: 43.993302),
    Point(latitude: 48.752244, longitude: 44.526596),
    Point(latitude: 50.087853, longitude: 45.352804),
    Point(latitude: 56.257033, longitude: 43.464042),
    Point(latitude: 55.463634, longitude: 43.878814),
    Point(latitude: 55.980372, longitude: 43.254788),
    Point(latitude: 56.115213, longitude: 43.483086),
    Point(latitude: 55.978705, longitude: 43.103611),
    Point(latitude: 55.836432, longitude: 42.755898),
    Point(latitude: 56.077230, longitude: 40.183400),
    Point(latitude: 55.592464, longitude: 41.996859),
    Point(latitude: 56.834929, longitude: 41.374018),
    Point(latitude: 56.015772, longitude: 40.005744),
    Point(latitude: 56.647614, longitude: 43.087404),
    Point(latitude: 54.206458, longitude: 45.180255),
    Point(latitude: 56.230277, longitude: 43.388808),
    Point(latitude: 56.11835, longitude: 43.545753),
    Point(latitude: 56.079774, longitude: 43.470537),
    Point(latitude: 54.237149, longitude: 45.229668),
    Point(latitude: 56.374342, longitude: 43.792924),
    Point(latitude: 56.970765, longitude: 41.075278),
    Point(latitude: 56.013885, longitude: 45.016825),
    Point(latitude: 57.433214, longitude: 42.110595),
    Point(latitude: 56.292568, longitude: 44.110398),
    Point(latitude: 57.001078, longitude: 41.046648),
    Point(latitude: 57.246587, longitude: 41.134567),
    Point(latitude: 56.452840, longitude: 40.462468),
    Point(latitude: 57.329016, longitude: 39.570617),
    Point(latitude: 56.643069, longitude: 47.857513),
    Point(latitude: 56.627425, longitude: 47.934864),
    Point(latitude: 53.258125, longitude: 45.671616),
    Point(latitude: 56.640756, longitude: 43.501466),
    Point(latitude: 56.461889, longitude: 43.530823),
    Point(latitude: 55.160760, longitude: 37.926460),
    Point(latitude: 54.658360, longitude: 38.154558),
    Point(latitude: 54.64780600010171, longitude: 38.36086200006922),
    Point(latitude: 57.001078, longitude: 41.046648),
    Point(latitude: 54.237149, longitude: 45.229668),
    Point(latitude: 55.516680, longitude: 44.203751),
    Point(latitude: 54.056995, longitude: 42.880415),
    Point(latitude: 54.105046, longitude: 42.007675),
    Point(latitude: 54.295638, longitude: 40.460407),
    Point(latitude: 57.681290, longitude: 39.810248),
    Point(latitude: 57.684380, longitude: 39.911399),
    Point(latitude: 57.858784, longitude: 39.527802),
    Point(latitude: 56.306881, longitude: 43.702945),
    Point(latitude: 56.167484, longitude: 42.466221),
    Point(latitude: 48.723615, longitude: 44.853563),
    Point(latitude: 48.723615, longitude: 44.853563),
    Point(latitude: 48.755982, longitude: 44.820102),
    Point(latitude: 54.853522, longitude: 46.415493),
    Point(latitude: 57.661972, longitude: 39.850200),
    Point(latitude: 48.828467, longitude: 44.425648),
    Point(latitude: 56.219653, longitude: 43.945808),
  ];

  @override
  void initState() {
    super.initState();
    _initLocationAndMarkers();
  }

  /// Получаем текущие координаты, потом добавляем точки и обновляем карту
  Future<void> _initLocationAndMarkers() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }

    if (permission == LocationPermission.deniedForever) return;

    // Получаем текущую позицию
    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    final current = Point(
      latitude: position.latitude,
      longitude: position.longitude,
    );

    // Добавляем маркеры (включая текущую позицию)
    final List<PlacemarkMapObject> placemarks = [
      // Текущая позиция
      PlacemarkMapObject(
        mapId: const MapObjectId('current_location'),
        point: current,
      ),

      // Остальные точки
      ..._myPoints.asMap().entries.map((entry) {
        final i = entry.key;
        final point = entry.value;
        return PlacemarkMapObject(
          mapId: MapObjectId('placemark_$i'),
          point: point,
          icon: PlacemarkIcon.single(
            PlacemarkIconStyle(
              image: BitmapDescriptor.fromAssetImage('lib/images/icon_map.png'),
              scale: 2,
            ),
          ),
          onTap: (placemark, p) {
            openModal(placemark.mapId.value);
            print('Нажата точка: ${placemark.mapId.value}');
          },
        );
      }),
    ];

    // Обновляем состояние
    setState(() {
      _currentPosition = current;
      _placemarks.addAll(placemarks);
      _isLoadng = true;
    });

    // Когда контроллер уже создан — перемещаем камеру
    if (_controller != null) {
      await _controller!.moveCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: current, zoom: 13),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoadng ? YandexMap(
        mapObjects: _placemarks,
        onMapCreated: (controller) async {
          _controller = controller;

          // Если координаты уже получены — переместим камеру
          if (_currentPosition != null) {
            await _controller!.moveCamera(
              CameraUpdate.newCameraPosition(
                CameraPosition(target: _currentPosition!, zoom: 13),
              ),
            );
          }
        },
      ) : Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: CircularProgressIndicator(
              strokeWidth: 5,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
            ),
          )
        ],
      )
    );
  }
}
import 'package:flutter_application_2/pages/about_page.dart';
import 'package:flutter_application_2/pages/home_page.dart';
import 'package:flutter_application_2/pages/main.dart';
import 'package:flutter_application_2/pages/map_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_2/pages/qr_page.dart';
import 'package:flutter_application_2/pages/scan_page.dart';
import 'package:flutter_application_2/pages/test_page.dart';
// import 'package:yandex_maps_mapkit_lite/init.dart' as init;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // final mapkitApiKey = String.fromEnvironment('MAPKIT_API_KEY');
  // await init.initMapkit(
  //   apiKey: "3aef1d18-3ecf-4a35-a5fb-a91163cf8d90",
  //   locale: "ru_RU",
  // );
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        dividerTheme: const DividerThemeData(color: Colors.transparent),
      ),
      home: Scaffold(
        body: MainPage()
      ),
      routes: {
        '/homepage': (context)=>HomePage(),
        '/aboutpage':(context)=>AboutPage(),
        '/mapapge': (context)=>MapPage(),
        '/qr': (context)=>QRpage(),
        '/scan': (context)=>CameraPickerScreen(),
        '/t': (context)=>TestPage(),
      },
    );
  }
}



// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         backgroundColor: const Color.fromARGB(255, 221, 215, 196),
//         body: SafeArea(
//           child: Padding(
//             padding: EdgeInsets.all(20),
//             child: Column(
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     InkWell(
//                       onTap: () {},
//                       child: Icon(
//                         Icons.arrow_back_ios,
//                         size: 25,
//                         color: Colors.brown,
//                       ),
//                     ),
//                     InkWell(
//                       onTap: () {},
//                       child: Icon(
//                         Icons.search_rounded,
//                         size: 25,
//                         color: Colors.brown,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 20),
//                 // Заголовок
//                 Row(
//                   children: [
//                     Text(
//                       "Hair Stylist",
//                       style: TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.brown,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 20),
//                 // элементы по центру
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Expanded(
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                         child: Padding(
//                           padding: const EdgeInsets.all(15),
//                           child: Column(
//                             children: [
//                               Icon(Icons.face_2, size: 80),
//                               SizedBox(height: 5),
//                               Text(
//                                 "Anna Roy",
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.brown,
//                                 ),
//                               ),
//                               SizedBox(height: 5),
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.star_rate_rounded,
//                                     color: Colors.amber,
//                                     size: 16,
//                                   ),
//                                   Icon(
//                                     Icons.star_rate_rounded,
//                                     color: Colors.amber,
//                                     size: 16,
//                                   ),
//                                   Icon(
//                                     Icons.star_rate_rounded,
//                                     color: Colors.amber,
//                                     size: 16,
//                                   ),
//                                   Icon(
//                                     Icons.star_rate_rounded,
//                                     color: Colors.amber,
//                                     size: 16,
//                                   ),
//                                   Icon(
//                                     Icons.star_rate_rounded,
//                                     color: Colors.amber,
//                                     size: 16,
//                                   ),
//                                 ],
//                               ),
//                               SizedBox(height: 5),
//                               Text(
//                                 "5 years",
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.brown,
//                                 ),
//                               ),
//                               SizedBox(height: 10),
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {},
//                                     child: Icon(
//                                       Icons.phone,
//                                       size: 18,
//                                       color: Colors.brown,
//                                     ),
//                                   ),
//                                   SizedBox(width: 10),
//                                   InkWell(
//                                     onTap: () {},
//                                     child: Icon(
//                                       Icons.email,
//                                       size: 18,
//                                       color: Colors.brown,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: 40),
//                     Expanded(
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                         child: Padding(
//                           padding: const EdgeInsets.all(15),
//                           child: Column(
//                             children: [
//                               Icon(Icons.face, size: 80),
//                               SizedBox(height: 5),
//                               Text(
//                                 "George Sebo",
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.brown,
//                                 ),
//                               ),
//                               SizedBox(height: 5),
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: [
//                                   Icon(
//                                     Icons.star_rate_rounded,
//                                     color: Colors.amber,
//                                     size: 16,
//                                   ),
//                                   Icon(
//                                     Icons.star_rate_rounded,
//                                     color: Colors.amber,
//                                     size: 16,
//                                   ),
//                                   Icon(
//                                     Icons.star_rate_rounded,
//                                     color: Colors.amber,
//                                     size: 16,
//                                   ),
//                                   Icon(
//                                     Icons.star_rate_rounded,
//                                     color: Colors.amber,
//                                     size: 16,
//                                   ),
//                                   Icon(
//                                     Icons.star_rate_rounded,
//                                     color: Colors.grey,
//                                     size: 16,
//                                   ),
//                                 ],
//                               ),
//                               SizedBox(height: 5),
//                               Text(
//                                 "4 years",
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.brown,
//                                 ),
//                               ),
//                               SizedBox(height: 10),
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {},
//                                     child: Icon(
//                                       Icons.phone,
//                                       size: 18,
//                                       color: Colors.brown,
//                                     ),
//                                   ),
//                                   SizedBox(width: 10),
//                                   InkWell(
//                                     onTap: () {},
//                                     child: Icon(
//                                       Icons.email,
//                                       size: 18,
//                                       color: Colors.brown,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 40,),
//                 // блок с заголовком и датой
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Text("Schedule", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.brown),),
//                     Text("Okt, 2025", style: TextStyle(fontSize: 14, color: Colors.grey),)
//                   ],
//                 ),
//                 SizedBox(height: 20,),
//                 // блок с элементами
//                 SingleChildScrollView(
//                   scrollDirection: Axis.horizontal,
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.all(5),
//                         child: Container(
//                           decoration: BoxDecoration(
//                             color: Colors.brown[300],
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 20),
//                             child: Column(
//                               children: [
//                                 Text("11", style: TextStyle(fontSize: 14, color: Colors.white),),
//                                 SizedBox(height: 10,),
//                                 Text("S", style: TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold),)
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(width: 10,),
//                       Padding(
//                         padding: EdgeInsets.all(5),
//                         child: Container(
//                           decoration: BoxDecoration(
//                             color: Colors.brown[300],
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 20),
//                             child: Column(
//                               children: [
//                                 Text("11", style: TextStyle(fontSize: 14, color: Colors.white),),
//                                 SizedBox(height: 10,),
//                                 Text("S", style: TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold),)
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(width: 10,),
//                       Padding(
//                         padding: EdgeInsets.all(5),
//                         child: Container(
//                           decoration: BoxDecoration(
//                             color: Colors.brown[300],
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 20),
//                             child: Column(
//                               children: [
//                                 Text("11", style: TextStyle(fontSize: 14, color: Colors.white),),
//                                 SizedBox(height: 10,),
//                                 Text("S", style: TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold),)
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(width: 10,),
//                       Padding(
//                         padding: EdgeInsets.all(5),
//                         child: Container(
//                           decoration: BoxDecoration(
//                             color: Colors.brown[300],
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 20),
//                             child: Column(
//                               children: [
//                                 Text("11", style: TextStyle(fontSize: 14, color: Colors.white),),
//                                 SizedBox(height: 10,),
//                                 Text("S", style: TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold),)
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(width: 10,),
//                       Stack(
//                         children: [
//                           Padding(
//                             padding: EdgeInsets.all(5),
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(10),
//                                 color: Colors.brown
//                               ),
//                               padding: EdgeInsets.symmetric(
//                                 vertical: 12,
//                                 horizontal: 18,
//                               ),
//                               child: Column(
//                               children: [
//                                 Text("11", style: TextStyle(fontSize: 14, color: Colors.white),),
//                                 SizedBox(height: 10,),
//                                 Text("S", style: TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold),)
//                               ],
//                             ),
//                             ),
//                           ),
//                           Positioned(
//                             top: 3,
//                             right: 2,
//                             child: Container(
//                               width: 13,
//                               height: 13,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(12),
//                                 color: Colors.red,
//                                 border: Border.all(color: Colors.white)
//                               ),
//                             ),
//                           )
//                         ],
//                       ),
//                       SizedBox(width: 10,),
//                       Padding(
//                         padding: EdgeInsets.all(5),
//                         child: Container(
//                           decoration: BoxDecoration(
//                             color: Colors.brown[300],
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 20),
//                             child: Column(
//                               children: [
//                                 Text("11", style: TextStyle(fontSize: 14, color: Colors.white),),
//                                 SizedBox(height: 10,),
//                                 Text("S", style: TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold),)
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 20,),
//                 // Заголовок
//                 Row(
//                   children: [
//                     Text("Available Slots", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.brown),)
//                   ],
//                 ),
//                 // Кнопки в низу
//                 Wrap(
//                   spacing: 10,
//                   runSpacing: 10,
//                   children: [
//                     Container(
//                       width: MediaQuery.of(context).size.width / 2 - 10,
//                       decoration: BoxDecoration(
//                         color: Colors.amber
//                       ),
//                       child: Text("123"),
//                     ),
//                     Container(
//                       width: MediaQuery.of(context).size.width / 2 - 10,
//                       decoration: BoxDecoration(
//                         color: Colors.amber
//                       ),
//                       child: Text("123"),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_application_2/pages/qr_page.dart';
import 'package:sheet/sheet.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    double progress = 0.67;
    int _bonusUser = 350;

    openModal(){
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
                    borderRadius: BorderRadius.circular(20)
                  ),
                ),
                SizedBox(height: 20,),
                Text("Тут будут отображены избраные пункты АЗС", style:TextStyle(color: Colors.blueGrey[500]),)
              ],
            ),
          )
        );
      });
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 30),
        child: SingleChildScrollView(child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(right: 5),
                      child: Container(
                        padding: EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          color: Colors.blueGrey[600],
                        ),
                        child: Icon(Icons.tag_faces, color: Colors.white),
                      ),
                    ),
                    Text(
                      "Константин",
                      style: TextStyle(
                        color: Colors.blueGrey[700],
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
                IconButton(onPressed: (){
                  openModal();
                }, icon: Icon(Icons.favorite_outline))
              ],
            ),
            SizedBox(height: 20,),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.blueGrey[500]
              ),
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text("Ваш бонусный статус", style: TextStyle(color: Colors.white, fontSize: 16),),
                        Text("Золото", style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 16),)
                      ],
                    ),
                    SizedBox(height: 10,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.credit_card, color: Colors.white),
                            SizedBox(width: 5,), 
                            Text("Топливо", style: TextStyle(color: Colors.white),),
                          ],
                        ),
                        Text("осталось 1 932 Р", style: TextStyle(color: Colors.white),)
                      ],
                    ),
                    SizedBox(height: 10,),
                    LinearProgressIndicator(
                      value: progress,
                      borderRadius: BorderRadius.circular(10),
                      backgroundColor: Colors.blueGrey[100],
                      color: Colors.blueAccent,
                    ),
                    SizedBox(height: 20,),
                    Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.blueGrey[300],
                          borderRadius: BorderRadius.circular(5)
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Ваш бонусный баланс $_bonusUser", style: TextStyle(color: Colors.white,))
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20,),
            Row(children: [
              Text("Акции", style: TextStyle(color: Colors.blueGrey[700], fontSize: 24, fontWeight: FontWeight.bold),)
            ],),
            SizedBox(height: 20,),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.4,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blueGrey[300],
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.satellite_sharp, color: Colors.white,size: 50,),
                          SizedBox(height: 10,),
                          Text("Акция 1", style: TextStyle(color: Colors.white, fontSize: 20),)
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.4,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blueGrey[300],
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.satellite_sharp, color: Colors.white,size: 50,),
                          SizedBox(height: 10,),
                          Text("Акция 1", style: TextStyle(color: Colors.white, fontSize: 20),)
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.4,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blueGrey[300],
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.satellite_sharp, color: Colors.white,size: 50,),
                          SizedBox(height: 10,),
                          Text("Акция 1", style: TextStyle(color: Colors.white, fontSize: 20),)
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.4,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blueGrey[300],
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.satellite_sharp, color: Colors.white,size: 50,),
                          SizedBox(height: 10,),
                          Text("Акция 1", style: TextStyle(color: Colors.white, fontSize: 20),)
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.4,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blueGrey[300],
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.satellite_sharp, color: Colors.white,size: 50,),
                          SizedBox(height: 10,),
                          Text("Акция 1", style: TextStyle(color: Colors.white, fontSize: 20),)
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20,),
            Row(children: [
              Text("Акция дня", style: TextStyle(color: Colors.blueGrey[700], fontSize: 24, fontWeight: FontWeight.bold),)
            ],),
            SizedBox(height: 20,),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 30),
              decoration: BoxDecoration(
                color: Colors.blueGrey[500],
                borderRadius: BorderRadius.circular(10)
              ),
              child: Center(
                child: Text("При заправке 92 от 10 литров, скидка 10%", textAlign: TextAlign.center, style: TextStyle(fontSize: 24, color: Colors.white,),),
              ),
            ),
            SizedBox(height: 20,),
            Row(children: [
              Text("Предложения", style: TextStyle(color: Colors.blueGrey[700], fontSize: 24, fontWeight: FontWeight.bold),)
            ],),
            SizedBox(height: 20,),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.4,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blueGrey[300],
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.align_vertical_bottom_rounded, color: Colors.white,size: 50,),
                          SizedBox(height: 10,),
                          Text("Предложение 1",textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 18),),
                          SizedBox(height: 5,),
                          InkWell(
                            onTap: (){
                              launch("https://google.com");
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                              decoration: BoxDecoration(
                                color: Colors.blueGrey[200],
                                borderRadius: BorderRadius.circular(30)
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Посмотреть", style: TextStyle(color: Colors.white),),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20)
                                    ),
                                    child: Icon(Icons.add),
                                  )
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.4,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blueGrey[300],
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.align_vertical_bottom_rounded, color: Colors.white,size: 50,),
                          SizedBox(height: 10,),
                          Text("Предложение 1",textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 18),),
                          SizedBox(height: 5,),
                          InkWell(
                            onTap: (){
                              launch("https://google.com");
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                              decoration: BoxDecoration(
                                color: Colors.blueGrey[200],
                                borderRadius: BorderRadius.circular(30)
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Посмотреть", style: TextStyle(color: Colors.white),),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20)
                                    ),
                                    child: Icon(Icons.add),
                                  )
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.4,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blueGrey[300],
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.align_vertical_bottom_rounded, color: Colors.white,size: 50,),
                          SizedBox(height: 10,),
                          Text("Предложение 1",textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 18),),
                          SizedBox(height: 5,),
                          InkWell(
                            onTap: (){
                              launch("https://google.com");
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                              decoration: BoxDecoration(
                                color: Colors.blueGrey[200],
                                borderRadius: BorderRadius.circular(30)
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Посмотреть", style: TextStyle(color: Colors.white),),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20)
                                    ),
                                    child: Icon(Icons.add),
                                  )
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.4,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blueGrey[300],
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.align_vertical_bottom_rounded, color: Colors.white,size: 50,),
                          SizedBox(height: 10,),
                          Text("Предложение 1",textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 18),),
                          SizedBox(height: 5,),
                          InkWell(
                            onTap: (){
                              launch("https://google.com");
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                              decoration: BoxDecoration(
                                color: Colors.blueGrey[200],
                                borderRadius: BorderRadius.circular(30)
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Посмотреть", style: TextStyle(color: Colors.white),),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20)
                                    ),
                                    child: Icon(Icons.add),
                                  )
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class QRpage extends StatefulWidget {

  const QRpage({super.key});

  @override
  State<QRpage> createState() => _QRpageState();
}

class _QRpageState extends State<QRpage> {
  int _bonusUser = 350;

  openModal() {
    showDialog(
      context: context, 
      builder: (BuildContext) {
        return AlertDialog(
          title: Text("Информация о бонусах"),
          content: Text("Бонусы начисляются за заправку в сетях наших АЗС, у вас всего $_bonusUser"),
          actions: [
            TextButton(
              onPressed: (){Navigator.of(context).pop();},
              child: Text("Понятно")
            )
          ],
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 30),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Ваши бонусы",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              Image.asset("lib/images/qr.png"),
              InkWell(
                onTap: ()=>openModal(),
                child: Container(
                decoration: BoxDecoration(
                  color: Colors.blueGrey[500],
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: EdgeInsets.all(10),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Ваши бонусы $_bonusUser",
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(width: 10),
                      Icon(Icons.credit_card, color: Colors.white),
                    ],
                  ),
                ),
              ),
              ),
              SizedBox(height: 20,),
              InkWell(
                onTap: () {
                  launch("https://lukoil.ru/CookiePolicy");
                },
                child: Text("Политика обработки персональных данных", style: TextStyle(color: Colors.grey),),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

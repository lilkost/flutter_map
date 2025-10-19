import 'package:flutter/material.dart';

class TestPage extends StatefulWidget {
const TestPage({super.key});

  @override
  State<TestPage> createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
  int a = 0;

  @override
  Widget build(BuildContext context){
    return Container(
      child: Column(
        children: [
          IconButton(
            onPressed: (){
              setState((){
                a++;
              });
              print(a);
            }, 
            icon: Icon(Icons.radio_button_checked),
          ),
          Text(a.toString())
        ],
      ),
    );
  }
}
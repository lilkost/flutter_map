import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});


  @override
  _AboutPage createState() => _AboutPage();
}

class _AboutPage extends State<AboutPage> {
  String? responseData; // для хранения данных ответа
  bool isLoading = true; // индикатор загрузки

  @override
  void initState() {
    super.initState();
    fetchData(); // автоматически выполняем запрос при создании виджета
  }

  Future<void> fetchData() async {
    try {
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/todos/1'),
      );

      if (response.statusCode == 200) {
        // Успешный ответ
        final jsonData = json.decode(response.body);
        setState(() {
          responseData =
              'Title: ${jsonData['title']}\nCompleted: ${jsonData['completed']}';
          isLoading = false;
        });
        print('Status code: ${response.statusCode}');
        print('Response body: ${response.body}');
      } else {
        // Обработка ошибки
        setState(() {
          responseData = 'Ошибка: ${response.statusCode}';
          isLoading = false;
        });
        print('Request failed with status: ${response.statusCode}');
      }
    } catch (error) {
      // Обработка сетевой ошибки
      setState(() {
        responseData = 'Ошибка сети: $error';
        isLoading = false;
      });
      print('Error: $error');
    }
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
                "Ближайшие АЗС",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

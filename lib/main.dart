import 'dart:ffi';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Basic Calculator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  var tfController_sayi1 = TextEditingController();
  var tfController_sayi2 = TextEditingController();
  var result = null;

  void tfControllerSifirla(){
    tfController_sayi1.text = "";
    tfController_sayi2.text = "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text(widget.title, style: TextStyle(color: Colors.black),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text("Sonuç: $result"),
            TextField(
              keyboardType: TextInputType.number,
              cursorColor: Colors.white,
              controller: tfController_sayi1,
              decoration: InputDecoration(
                hintText: "İlk sayıyı giriniz:"
              ),
            ),
            TextField(
              keyboardType: TextInputType.number,
              cursorColor: Colors.white,
              controller: tfController_sayi2,
              decoration: InputDecoration(
                  hintText: "İkinci sayıyı giriniz:",
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10, left: 10),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      child: Text("+"),
                      onPressed: (){
                        setState(() {
                          result = int.parse(tfController_sayi1.text) + int.parse(tfController_sayi2.text);
                          tfControllerSifirla();
                        });
                      },
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      child: Text("-"),
                      onPressed: (){
                        setState(() {
                          result = int.parse(tfController_sayi1.text) - int.parse(tfController_sayi2.text);
                          tfControllerSifirla();
                        });
                      },
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      child: Text("/"),
                      onPressed: (){
                        setState(() {

                          if (int.parse(tfController_sayi2.text) == 0){
                            result = "Sıfıra Bölünme hatası";
                          } else {
                            result = int.parse(tfController_sayi1.text) / int.parse(tfController_sayi2.text);
                          }
                            tfControllerSifirla();
                        });
                      },
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      child: Text("*"),
                      onPressed: (){
                        setState(() {
                          result = int.parse(tfController_sayi1.text) * int.parse(tfController_sayi2.text);
                          tfControllerSifirla();
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.teal,
    );
  }
}

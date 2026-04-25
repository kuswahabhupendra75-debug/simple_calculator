import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyApp(),
      theme: ThemeData(
        primaryColor: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  TextEditingController text1 = TextEditingController();
  TextEditingController text2 = TextEditingController();

  var mymsg = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculator"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Input 1
              TextField(
                controller: text1,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter First Number",
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 15),

              // Input 2
              TextField(
                controller: text2,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter Second Number",
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 20),

              // Buttons Row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    onPressed: doSum,
                    child: Text("+"),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    onPressed: doSub,
                    child: Text("-"),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    onPressed: doMul,
                    child: Text("*"),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    onPressed: doDiv,
                    child: Text("/"),
                  ),
                ],
              ),

              SizedBox(height: 20),

              // Result
              Text(mymsg, style: TextStyle(fontSize: 20, color: Colors.black)),

              SizedBox(height: 40),

              // Developer Name
              Text(
                "DEVELOPED BY BHUPENDRA SINH",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void doSum() {
    var a = int.parse(text1.text);
    var b = int.parse(text2.text);
    setState(() {
      mymsg = "Sum is ${a + b}";
    });
  }

  void doSub() {
    var a = int.parse(text1.text);
    var b = int.parse(text2.text);
    setState(() {
      mymsg = "Sub is ${a - b}";
    });
  }

  void doMul() {
    var a = int.parse(text1.text);
    var b = int.parse(text2.text);
    setState(() {
      mymsg = "Mul is ${a * b}";
    });
  }

  void doDiv() {
    var a = int.parse(text1.text);
    var b = int.parse(text2.text);
    setState(() {
      mymsg = "Div is ${a / b}";
    });
  }
}

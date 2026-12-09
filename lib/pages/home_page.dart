import 'package:material_ui/material_ui.dart';

import 'dart:math';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int a = Random().nextInt(100) + 1;
  late int b = (a + Random().nextInt(99)) % 100 + 1;
  int correct = 0;
  int incorrect = 0;
  int round = 0;

  void pick(int picked, int other) {
    setState(() {
      picked > other ? correct++ : incorrect++;
      round++;
      a = Random().nextInt(100) + 1;
      b = (a + Random().nextInt(99)) % 100 + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Number Generator"),
        centerTitle: true,
        backgroundColor: Colors.lightBlue,
      ),
      body: Container(
        width: .infinity,
        height: .infinity,
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Row(
              mainAxisAlignment: .center,
              children: [
                ElevatedButton(
                  onPressed: round >= 10 ? null : () => pick(a, b),
                  child: Text("$a", style: TextStyle(fontSize: 40)),
                ),
                ElevatedButton(
                  onPressed: round >= 10 ? null : () => pick(b, a),
                  child: Text("$b", style: TextStyle(fontSize: 40)),
                ),
              ],
            ),

            SizedBox(height: 30),
            Text("result", style: TextStyle(fontSize: 22)),
            Text("correct; $correct"),
            Text("incorrect; $incorrect"),
            if (round >= 10)
              Text(
                correct > incorrect ? "you win " : "you loose ",
                style: TextStyle(fontSize: 28),
              ),
            if (round >= 10)
              ElevatedButton(
                onPressed: () => setState(() {
                  correct = 0;
                  incorrect = 0;
                  round = 0;
                }),
                child: Text("Reset "),
              ),
          ],
        ),
      ),
    );
  }
}

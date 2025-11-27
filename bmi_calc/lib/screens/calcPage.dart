import 'package:flutter/material.dart';

class Calcpage extends StatefulWidget {
  const Calcpage({super.key});

  @override
  State<Calcpage> createState() => _CalcpageState();
}

class _CalcpageState extends State<Calcpage> {
  @override
  late double Bmi_inidcator2;
  late String sentence2;
  late String State2;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    Bmi_inidcator2 = args['Bmi_Indicator'];
    State2 = args['State'];
    sentence2 = args['Sentence'];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'BMI Calculator',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        backgroundColor: Color.fromRGBO(46, 45, 61, 1),
      ),
      backgroundColor: Color.fromRGBO(23, 24, 38, 1),
      body: Column(
        children: [
          Container(
            alignment: Alignment.topLeft,
            margin: EdgeInsets.fromLTRB(20, 10, 0, 15),
            child: Text(
              "Your Result",
              style: TextStyle(
                color: Colors.white,
                fontSize: 50,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Center(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: Color.fromRGBO(51, 50, 68, 1),
              ),
              height: 380,
              width: 310,
              child: Column(
                children: [
                  SizedBox(height: 15),
                  Text(
                    "${State2}",
                    style: TextStyle(
                      color: State2 == 'Normal' ? Colors.green : Colors.red,
                      fontSize: 25,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "${Bmi_inidcator2.toInt()}",
                    style: TextStyle(fontSize: 25, color: Colors.white),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "${sentence2}",
                    style: TextStyle(fontSize: 16, color: Colors.blueAccent),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 15),
          Expanded(
            child: SizedBox(
              height: double.infinity,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/MainPage');
                },
                child: Text(
                  "Re - Calculate",
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromRGBO(232, 61, 103, 1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

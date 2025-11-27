import 'package:flutter/material.dart';

class mainPage extends StatefulWidget {
  mainPage({super.key});

  @override
  State<mainPage> createState() => _mainPageState();
}

class _mainPageState extends State<mainPage> {
  String Gender = "";
  double Height = 150;
  double weight = 0;
  int age = 0;
  double Bmi_Indecitor = 0;
  double Height_Metre = 0;
  String state = "";
  String sentence = "";
  TextEditingController weightController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  @override
  void initState() {
    super.initState();
    weightController.text = weight.toInt().toString();
    ageController.text = age.toString();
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
      body: Center(
        child: Expanded(
          child: Column(
            children: [
              Row(
                //row of choose male or female
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        Gender = "male";
                      });
                    },
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide(
                          color: Gender == "male"
                              ? Colors.blueAccent.withOpacity(1)
                              : Color.fromRGBO(36, 38, 59, 1),
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      color: Color.fromRGBO(36, 38, 59, 1),
                      child: Container(
                        height: 173,
                        width: 145,
                        color: Colors.transparent,
                        child: Column(
                          children: [
                            Image.asset('assets/images/male.png'),
                            Text(
                              'Male',
                              style: TextStyle(
                                color: const Color.fromRGBO(139, 140, 158, 1),
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // End of Male Card
                  //Start of Female Card
                  InkWell(
                    onTap: () {
                      setState(() {
                        Gender = "female";
                      });
                    },
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide(
                          color: Gender == "female"
                              ? Colors.pinkAccent.withOpacity(1)
                              : Color.fromRGBO(51, 50, 69, 1),
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      color: Color.fromRGBO(51, 50, 69, 1),
                      child: Container(
                        height: 173,
                        width: 145,
                        color: Colors.transparent,
                        child: Column(
                          children: [
                            Image.asset('assets/images/femal.png'),
                            Text(
                              'Female',
                              style: TextStyle(
                                color: const Color.fromRGBO(139, 140, 158, 1),
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ), //End of Female card And choosing
                ],
              ),
              SizedBox(height: 10),
              // Container of Height
              Container(
                height: 110,
                width: 300,
                padding: EdgeInsets.fromLTRB(0, 6, 0, 5),
                decoration: BoxDecoration(
                  color: Color.fromRGBO(51, 50, 68, 1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Text(
                      'Height',
                      style: TextStyle(
                        color: Color.fromRGBO(139, 140, 158, 1),
                        fontWeight: FontWeight.w200,
                        fontSize: 25,
                      ),
                    ),
                    SizedBox(height: 3),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "${Height.toInt()}",
                            style: TextStyle(
                              fontSize: 30,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(text: "Cm", style: TextStyle(fontSize: 16)),
                        ],
                      ),
                    ),
                    SizedBox(height: 12),
                    SizedBox(
                      height: 5,
                      width: 300,
                      child: Slider(
                        value: Height,
                        min: 140,
                        max: 200,
                        activeColor: Color.fromRGBO(232, 61, 103, 1),
                        onChanged: (newval) {
                          setState(() {
                            Height = newval;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              // end of Container of Height
              SizedBox(height: 10),
              // Row of Weight and Age
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: Color.fromRGBO(51, 50, 68, 1),
                    ),
                    height: 160,
                    width: 140,
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        Text(
                          'Weight',
                          style: TextStyle(
                            color: Color.fromRGBO(139, 140, 158, 1),
                            fontWeight: FontWeight.w200,
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(height: 5),
                        TextField(
                          controller: weightController,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                            enabledBorder: InputBorder.none,
                          ),
                          style: TextStyle(fontSize: 25, color: Colors.white),
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          onChanged: (val) {
                            setState(() {
                              weight = double.tryParse(val) ?? 0;
                            });
                          },
                        ),
                        SizedBox(height: 10),
                        // Row of minus and Plus
                        Row(
                          children: [
                            // Icon of adding
                            Container(
                              margin: EdgeInsets.fromLTRB(15, 0, 15, 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                color: Colors.grey,
                              ),
                              child: IconButton(
                                onPressed: () {
                                  setState(() {
                                    weight++;
                                    weightController.text = weight
                                        .toInt()
                                        .toString();
                                  });
                                },
                                icon: Icon(Icons.add),
                                color: Colors.white,
                              ),
                            ),
                            // Icon of remove
                            Container(
                              margin: EdgeInsets.fromLTRB(20, 0, 10, 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                color: Colors.grey,
                              ),
                              child: IconButton(
                                onPressed: () {
                                  setState(() {
                                    if (weight <= 0) {
                                    } else
                                      weight--;
                                    weightController.text = weight
                                        .toInt()
                                        .toString();
                                  });
                                },
                                icon: Icon(Icons.remove),
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  //end of Weight
                  SizedBox(width: 20),
                  // start of Age
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: Color.fromRGBO(51, 50, 68, 1),
                    ),
                    height: 160,
                    width: 140,
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        Text(
                          'Age',
                          style: TextStyle(
                            color: Color.fromRGBO(139, 140, 158, 1),
                            fontWeight: FontWeight.w200,
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(height: 5),
                        TextField(
                          controller: ageController,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                            enabledBorder: InputBorder.none,
                          ),
                          style: TextStyle(fontSize: 25, color: Colors.white),
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          onChanged: (val) {
                            setState(() {
                              age = int.tryParse(val) ?? 0;
                            });
                          },
                        ),
                        SizedBox(height: 10),
                        // Removing Button
                        Row(
                          children: [
                            Container(
                              margin: EdgeInsets.fromLTRB(15, 0, 15, 3),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                color: Colors.grey,
                              ),
                              child: IconButton(
                                onPressed: () {
                                  setState(() {
                                    if (age <= 0) {
                                    } else
                                      age--;
                                    ageController.text = age.toString();
                                  });
                                },
                                icon: Icon(Icons.remove),
                                color: Colors.white,
                              ),
                            ),
                            // Adding Button
                            Container(
                              margin: EdgeInsets.fromLTRB(20, 0, 10, 3),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                color: Colors.grey,
                              ),
                              child: IconButton(
                                onPressed: () {
                                  setState(() {
                                    age++;
                                    ageController.text = age.toString();
                                  });
                                },
                                icon: Icon(Icons.add),
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Expanded(
                child: SizedBox(
                  height: double.infinity,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Height_Metre = Height / 100;
                      Bmi_Indecitor = weight / (Height_Metre * Height_Metre);
                      if (Bmi_Indecitor < 18.5) {
                        sentence = "Your Weight is too Low";
                        state = "Low";
                      } else if (Bmi_Indecitor >= 18.5 && Bmi_Indecitor <= 25) {
                        sentence = "You Have a Normal Body Weight,Good Job.";
                        state = "Normal";
                      } else {
                        sentence = "Your Weight is too High";
                        state = "High";
                      }

                      if (Gender == "") {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Chosse Gender")),
                        );
                      } else {
                        Navigator.pushNamed(
                          context,
                          '/CalcPage',
                          arguments: {
                            'Bmi_Indicator': Bmi_Indecitor,
                            'Sentence': sentence,
                            'State': state,
                          },
                        );
                      }
                    },
                    child: Text(
                      "Calculate",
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
        ),
      ),
    );
  }
}

import 'dart:math';

import 'package:bmi/colors.dart';
import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  double height;
  double weight;
  bool isMale;
  ResultPage({
    super.key,
    required this.height,
    required this.weight,
    required this.isMale,
  });

  // we can not call key word widget here
  @override
  Widget build(BuildContext context) {
    double bmiCalculate =
        weight / pow(height / 100, 2); //key word widget call whithin context

    String result = '...';

    switch (bmiCalculate) {
      case < 16:
        result = 'Severe Thinness';
        break;
      case > 18.5 && < 25:
        result = "Normal";
        break;
      case > 25 && < 30:
        result = 'OverWeight';
        break;
      case >= 30:
        result = 'Obese';
        break;
      default:
    }

    return Scaffold(
      backgroundColor: isMale ? blueColor : redColor,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Text(
                'Result : ',
                style: TextStyle(color: Colors.white, fontSize: 32),
              ),
              SizedBox(height: 12),
              Text(
                bmiCalculate.toStringAsFixed(1),
                style: TextStyle(color: Colors.white, fontSize: 26),
              ),
              SizedBox(height: 12),

              Text(result, style: TextStyle(color: Colors.white, fontSize: 26)),
              SizedBox(height: 12),

              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.refresh, color: Colors.white, size: 24),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

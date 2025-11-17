import 'package:flutter/material.dart';

class BMIResult {
  final double? bmi;
  final String? category;
  final Color? color;
  final String? error;

  BMIResult({this.bmi, this.category, this.color, this.error});
}

class BMIFunctionality {
  static BMIResult calculateBMI(
    String weight,
    String height,
    String feet,
    String inch,
    String weightUnit,
    String heightUnit,
  ) {
    double? weightVal = double.tryParse(weight);
    double? heightVal = double.tryParse(height);
    double? feetVal = double.tryParse(feet);
    double? inchVal = double.tryParse(inch);

    // Weight validation
    if (weightVal == null) {
      return BMIResult(error: "Please enter a valid weight.");
    }

    // Convert weight to kg
    double weightKg = weightUnit == 'kg' ? weightVal : weightVal * 0.45359237;

    // Convert height to meters
    double heightM;

    if (heightUnit == 'm') {
      if (heightVal == null) return BMIResult(error: "Please enter a valid height.");
      heightM = heightVal;
    } else if (heightUnit == 'cm') {
      if (heightVal == null) return BMIResult(error: "Please enter a valid height.");
      heightM = heightVal / 100;
    } else {
      // Feet + Inches
      if (feetVal == null || inchVal == null) {
        return BMIResult(error: "Please enter valid feet and inches.");
      }
      heightM = ((feetVal * 12) + inchVal) * 0.0254;
    }

    if (heightM <= 0) {
      return BMIResult(error: "Height must be greater than zero.");
    }

    double bmi = weightKg / (heightM * heightM);

    String category;
    Color color;

    if (bmi < 18.5) {
      category = 'Underweight';
      color = Colors.blue;
    } else if (bmi < 24.9) {
      category = 'Normal';
      color = Colors.green;
    } else if (bmi < 29.9) {
      category = 'Overweight';
      color = Colors.orange;
    } else {
      category = 'Obese';
      color = Colors.red;
    }

    return BMIResult(bmi: bmi, category: category, color: color);
  }
}

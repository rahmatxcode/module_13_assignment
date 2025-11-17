import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'functionality.dart';

class BMICalculatorUI extends StatefulWidget {
  const BMICalculatorUI({super.key});

  @override
  State<BMICalculatorUI> createState() => _BMICalculatorUIState();
}

class _BMICalculatorUIState extends State<BMICalculatorUI> {
  final TextEditingController weightCtrl = TextEditingController();
  final TextEditingController heightCtrl = TextEditingController();
  final TextEditingController feetCtrl = TextEditingController();
  final TextEditingController inchCtrl = TextEditingController();

  String weightUnit = 'kg';
  String heightUnit = 'cm';

  double? bmi;
  String category = '';
  Color categoryColor = Colors.grey;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'BMI Calculator',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Enter Weight',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: weightCtrl,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          // allow digits and decimal point
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                        ],
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'Weight',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ToggleButtons(
                      isSelected: [weightUnit == 'kg', weightUnit == 'lb'],
                      onPressed: (index) {
                        setState(() {
                          weightUnit = index == 0 ? 'kg' : 'lb';
                        });
                      },
                      children: const [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text('kg'),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text('lb'),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 20),
                const Text(
                  'Enter Height',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),

                ToggleButtons(
                  isSelected: [
                    heightUnit == 'm',
                    heightUnit == 'cm',
                    heightUnit == 'ft',
                  ],
                  onPressed: (index) {
                    setState(() {
                      heightUnit = ['m', 'cm', 'ft'][index];
                    });
                  },
                  children: const [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text('m'),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text('cm'),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text('ft+in'),
                    ),
                  ],
                ),

                const SizedBox(height: 10),
                if (heightUnit == 'm' || heightUnit == 'cm')
                  TextField(
                    controller: heightCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                    ],
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      labelText:
                          'Height (${heightUnit == 'm' ? 'meters' : 'cm'})',
                    ),
                  ),

                if (heightUnit == 'ft')
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: feetCtrl,
                          keyboardType: TextInputType.number,
                          // feet usually whole numbers; restrict to digits only
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'Feet',
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: inchCtrl,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9.]'),
                            ),
                          ],
                          onChanged: (val) {
                            double? inch = double.tryParse(val);
                            if (inch != null && inch >= 12) {
                              // ~/ returns an int (truncating division). Keep extraFeet as int
                              // to match the operator result and avoid type errors.
                              int extraFeet = inch ~/ 12;
                              double remainingInch = inch % 12;
                              feetCtrl.text =
                                  ((double.tryParse(feetCtrl.text) ?? 0) +
                                          extraFeet)
                                      .toString();
                              inchCtrl.text = remainingInch.toStringAsFixed(1);
                            }
                          },
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'Inches',
                          ),
                        ),
                      ),
                    ],
                  ),

                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      final result = BMIFunctionality.calculateBMI(
                        weightCtrl.text,
                        heightCtrl.text,
                        feetCtrl.text,
                        inchCtrl.text,
                        weightUnit,
                        heightUnit,
                      );

                      if (result.error != null) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(result.error!)));
                        return;
                      }

                      setState(() {
                        bmi = result.bmi;
                        category = result.category!;
                        categoryColor = result.color!;
                      });
                    },
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Text(
                        'Calculate BMI',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),
                if (bmi != null)
                  SizedBox(
                    width: double.infinity,
                    child: Card(
                      // Make the card background even lighter so it reads as subtle
                      color: categoryColor.withOpacity(0.03),
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'BMI: ${bmi!.toStringAsFixed(1)}',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: categoryColor,
                                // slight shadow to help pop against faint background
                                shadows: [
                                  Shadow(
                                    offset: Offset(0, 1),
                                    blurRadius: 2,
                                    color: categoryColor.withOpacity(0.25),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),
                            Chip(
                              elevation: 4,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              backgroundColor: categoryColor,
                              label: Text(
                                category,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

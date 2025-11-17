# BMI Calculator (module_13_assignment)

This Flutter sample calculates Body Mass Index (BMI) from user inputs and displays a category with a color-coded badge.

## BMI formula and unit conversions used

- BMI formula:
	- BMI = weight_kg / (height_m * height_m)

- Weight conversions:
	- If the user enters weight in kilograms (kg) the value is used directly.
	- If the user enters weight in pounds (lb) it's converted to kilograms using:
		- weight_kg = weight_lb * 0.45359237

- Height conversions:
	- If user enters height in meters (m) the value is used directly.
	- If user enters height in centimeters (cm) it's converted to meters by dividing by 100:
		- height_m = height_cm / 100
	- If user enters height as feet + inches (ft + in) the code first converts feet to inches, adds inches, and converts to meters:
		- total_inches = (feet * 12) + inches
		- height_m = total_inches * 0.0254

(These conversions and the formula are implemented in `lib/functionality.dart`.)

## Category → color mapping

The app maps BMI values to categories and colors as follows (implemented in `BMIFunctionality.calculateBMI`):

- BMI < 18.5: "Underweight" — color: blue
- 18.5 ≤ BMI < 24.9: "Normal" — color: green
- 24.9 ≤ BMI < 29.9: "Overweight" — color: orange
- BMI ≥ 29.9: "Obese" — color: red

These colors are used to tint the result Card background and the Chip label.

## How to run the app

1. Ensure you have Flutter installed and set up. (Test with `flutter --version`.)

2. From this workspace open a terminal and run:

```bash
cd /Users/shakib/development/Project/Assignments/module_13_assignment
flutter pub get
flutter analyze
```

3. Run on a connected device or simulator:

```bash
flutter run
```

Or run from your IDE (VS Code or Android Studio) by opening the `module_13_assignment` folder and launching the app.

## Important files

- `lib/main.dart` — app entrypoint (creates `MaterialApp` and shows `BMICalculatorUI`).
- `lib/ui.dart` — UI for entering weight/height and showing results.
- `lib/functionality.dart` — contains `BMIFunctionality.calculateBMI` and `BMIResult` class; this is where formula and unit conversions live.
- `pubspec.yaml` — Flutter project configuration and dependencies.

## Notes & tweaks you may want

- The UI constrains content width via `BoxConstraints(maxWidth: 600)` in `lib/ui.dart`. If you want the button and result card to fill the entire screen width, remove or change this constraint.
- The result Card background uses a color tint based on the category color with a low opacity. Adjust `categoryColor.withOpacity(...)` in `lib/ui.dart` to fine-tune contrast.
- To add tests, consider adding widget tests to `test/` that validate conversion logic and the presence of the result Card after input.

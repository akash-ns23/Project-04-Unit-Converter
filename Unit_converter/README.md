# Unitly — Unit Converter with Navigation

An InternCircle Project 04 app-development project built with Flutter. Unitly provides a polished, responsive interface for converting length, weight, and temperature through a home screen and a reusable converter screen.

## Features

- Home screen with three category cards: Length, Weight, and Temperature.
- Screen navigation using `Navigator.push` and `Navigator.pop`.
- One reusable `ConverterPage` receives category data instead of duplicating screens.
- Dropdown menus for selecting source and destination units.
- Length and weight conversions use factors to a base unit.
- Temperature conversions correctly handle Celsius, Fahrenheit, and Kelvin.
- Live conversion results, numeric-input validation, four-decimal display rounding, unit swapping, and reset.
- Basic assertions check key conversion functions when assertions are enabled.

## Run in DartPad (no Flutter installation required)

1. Open **https://dartpad.dev/**.
2. Choose **Flutter** as the project type (not Dart).
3. Open `main.dart` from this repository and copy its entire contents.
4. Replace the starter code in DartPad's editor with the copied code.
5. Press **Run** and wait for the app preview.
6. Test the three cards, change units, enter numbers, swap units, and use the back arrow to return home.
7. Use DartPad's **Share** option to create a link for your submission.

> DartPad does not import a ZIP file as a project. Extract the ZIP on your computer, then copy `main.dart` into a Flutter DartPad editor. The project is intentionally kept in one Dart file so it can run directly in DartPad without packages or extra assets.

## Run locally (optional)

With Flutter installed, create a Flutter project and replace `lib/main.dart` with this file:

```bash
flutter create unitly
cd unitly
# Replace lib/main.dart with the supplied main.dart
flutter run
```

## Project structure

```text
interncircle_project_04_unit_converter/
├── main.dart
├── README.md
└── project-4-guide.pdf
```

## Conversion coverage

**Length:** meter, kilometer, centimeter, millimeter, mile, foot, inch.  
**Weight:** kilogram, gram, milligram, pound, ounce, metric tonne.  
**Temperature:** Celsius, Fahrenheit, Kelvin.

Linear units convert through a base unit. Temperature uses dedicated formulas. Values are rounded only for display; the conversion calculations retain full precision.

## Submission checklist

- [ ] Publish this folder in a GitHub repository.
- [ ] Add the public DartPad share link to the submission.
- [ ] Capture screenshots of the home screen and at least one converter screen.
- [ ] Keep the conversion assertions in `main.dart`.
- [ ] Submit the repository/DartPad links through the InternCircle My Tasks page.

## Source guide

`project-4-guide.pdf` is the supplied InternCircle Project 04 learner guide. It describes the required navigation, dropdowns, tested conversion functions, reusable screen, invalid-input handling, and submission items.

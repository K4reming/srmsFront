@echo off
echo Testing SRMS Flutter App...
echo.

echo Step 1: Cleaning project...
flutter clean
echo.

echo Step 2: Getting dependencies...
flutter pub get
echo.

echo Step 3: Running analysis...
flutter analyze
echo.

echo Step 4: Running tests...
flutter test
echo.

echo If all steps pass, you can run the app with:
echo flutter run
echo.
pause

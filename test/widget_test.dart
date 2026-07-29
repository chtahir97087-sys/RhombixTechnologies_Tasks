import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task1/main.dart';

void main() {
  testWidgets('College Alert App SignUp to Home flow test', (WidgetTester tester) async {
    // 1. Build our app and trigger a frame.
    await tester.pumpWidget(const CollegeAlertApp());

    // 2. Verify that we start at the Sign Up Screen.
    // SignUpScreen has the title "Create Account".
    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('Agr aap pehle se register hain toh'), findsOneWidget);

    // 3. Tap the 'Login Karo' text button to navigate to the Login Screen.
    await tester.tap(find.text('Login Karo'));
    await tester.pumpAndSettle(); // Wait for navigation animation

    // 4. Verify we are now on the Login Screen (shows "Welcome Back").
    expect(find.text('Welcome Back'), findsOneWidget);

    // 5. Tap the main 'Login' elevated button to enter the app.
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle(); // Wait for navigation animation

    // 6. Verify that the Home Screen (AppBar title: 'College Alerts') is displayed.
    expect(find.text('College Alerts'), findsOneWidget);

    // 7. Verify that the professional navigation labels are present in the BottomNavigationBar.
    expect(find.text('Home'), findsWidgets);
    expect(find.text('Search'), findsWidgets);
    expect(find.text('Favorites'), findsWidgets);
    expect(find.text('Profile'), findsWidgets);
  });
}

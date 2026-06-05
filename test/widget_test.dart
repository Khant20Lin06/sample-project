// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'dart:convert';

// import '../../4/lib/app/app.dart';

// void main() {
//   testWidgets('shows setup page when there is no saved server url', (
//     WidgetTester tester,
//   ) async {
//     SharedPreferences.setMockInitialValues(const <String, Object>{});

//     await tester.pumpWidget(const ProviderScope(child: SampleProjectApp()));
//     await tester.pumpAndSettle();

//     expect(find.text('1. Connect URL'), findsOneWidget);
//     expect(find.text('Save and Continue'), findsOneWidget);
//   });

//   testWidgets('shows login page when server url is already saved', (
//     WidgetTester tester,
//   ) async {
//     SharedPreferences.setMockInitialValues(const <String, Object>{
//       'preferred_base_url': 'https://example.com',
//     });

//     await tester.pumpWidget(const ProviderScope(child: SampleProjectApp()));
//     await tester.pumpAndSettle();

//     expect(find.text('2. Login'), findsOneWidget);
//     expect(find.text('Login'), findsOneWidget);
//   });

//   testWidgets('shows home page when session is already saved', (
//     WidgetTester tester,
//   ) async {
//     SharedPreferences.setMockInitialValues(<String, Object>{
//       'preferred_base_url': 'https://example.com',
//       'session_payload': jsonEncode(<String, String>{
//         'baseUrl': 'https://example.com',
//         'username': 'demo@example.com',
//         'cookieHeader': 'sid=test',
//       }),
//     });

//     await tester.pumpWidget(const ProviderScope(child: SampleProjectApp()));
//     await tester.pumpAndSettle();

//     expect(find.text('Home Screen'), findsOneWidget);
//     expect(find.text('Logout'), findsOneWidget);
//   });

//   testWidgets('logout from home goes back to login page', (
//     WidgetTester tester,
//   ) async {
//     SharedPreferences.setMockInitialValues(<String, Object>{
//       'preferred_base_url': 'https://example.com',
//       'session_payload': jsonEncode(<String, String>{
//         'baseUrl': 'https://example.com',
//         'username': 'demo@example.com',
//         'cookieHeader': 'sid=test',
//       }),
//     });

//     await tester.pumpWidget(const ProviderScope(child: SampleProjectApp()));
//     await tester.pumpAndSettle();

//     await tester.tap(find.text('Logout'));
//     await tester.pumpAndSettle();

//     expect(find.text('2. Login'), findsOneWidget);
//   });
// }

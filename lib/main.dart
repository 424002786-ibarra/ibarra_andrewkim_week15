import 'package:flutter/material.dart';
import 'models/form_submission.dart';
import 'screens/confirmation_screen.dart';
import 'screens/form_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const EbookConnectApp());
}

class EbookConnectApp extends StatelessWidget {
  const EbookConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EbookConnect',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/welcome',
      routes: {
        '/welcome': (_) => const WelcomeScreen(),
        '/': (_) => const FormScreen(),
        '/confirmation': (context) {
          final arguments = ModalRoute.of(context)?.settings.arguments;
          if (arguments is! FormSubmission) {
            throw ArgumentError.value(
              arguments,
              'arguments',
              'Expected a FormSubmission.',
            );
          }
          return ConfirmationScreen(submission: arguments);
        },
      },
    );
  }
}

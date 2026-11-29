import 'package:flutter/material.dart';

import '../models/form_submission.dart';

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({
    required this.submission,
    super.key,
  });

  final FormSubmission submission;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirmation')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Your submission:'),
              const SizedBox(height: 16),
              Text('Full Name: ${submission.fullName}'),
              const SizedBox(height: 8),
              Text('Email Address: ${submission.emailAddress}'),
              const SizedBox(height: 24),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../models/registration_args.dart';
import '../theme/app_theme.dart';

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Read the data sent by Navigator.pushNamed()
    final args = ModalRoute.of(context)!.settings.arguments;

    return Scaffold(
      appBar: AppBar(
        foregroundColor: AppColors.purple,
        title: const Text('Confirmation'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(30, 24, 30, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // args is missing if the page is refreshed in a browser
              if (args is RegistrationArgs) ...[
                const Icon(
                  Icons.check_circle,
                  color: AppColors.purple,
                  size: 72,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Details Submitted',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.purple,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 24),
                DetailTile(label: 'Full Name', value: args.name),
                const SizedBox(height: 12),
                DetailTile(label: 'Email Address', value: args.email),
              ] else
                const Text(
                  'No details to show. Please submit the form first.',
                  textAlign: TextAlign.center,
                ),
              const SizedBox(height: 24),
              FilledButton(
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

class DetailTile extends StatelessWidget {
  const DetailTile({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.field,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: AppColors.grey, fontSize: 12),
          ),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}

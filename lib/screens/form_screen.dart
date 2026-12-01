import 'package:material_ui/material_ui.dart';

import '../models/registration_args.dart';
import '../theme/app_theme.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your full name';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) {
      return 'Please enter your email address';
    }
    // Requires text, then @, then a domain such as example.com
    final pattern = RegExp(r'^[^@\s]+@[^@\s.]+(\.[^@\s.]+)+$');
    if (!pattern.hasMatch(email)) {
      return 'Enter a valid email, like name@example.com';
    }
    return null;
  }

  void _submit() {
    // Navigate only when every field is valid
    if (_formKey.currentState!.validate()) {
      Navigator.pushNamed(
        context,
        '/confirmation',
        arguments: RegistrationArgs(
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
        ),
      );
    }
  }

  InputDecoration _fieldDecoration(String hint) {
    OutlineInputBorder border(Color color) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide(color: color),
      );
    }

    final errorColor = Theme.of(context).colorScheme.error;

    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.grey, fontSize: 14),
      filled: true,
      fillColor: AppColors.field,
      contentPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
      errorMaxLines: 2,
      enabledBorder: border(Colors.transparent),
      focusedBorder: border(AppColors.purple),
      errorBorder: border(errorColor),
      focusedErrorBorder: border(errorColor),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90,
        titleSpacing: 30,
        centerTitle: false,
        title: const Text(
          'Create Account',
          style: TextStyle(
            color: AppColors.purple,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Scrolls so the keyboard never causes an overflow
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(30, 16, 30, 16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _nameController,
                        decoration: _fieldDecoration('Full Name'),
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        validator: _validateName,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _emailController,
                        decoration: _fieldDecoration('Email Address'),
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.done,
                        onFieldSubmitted: (_) => _submit(),
                        validator: _validateEmail,
                      ),
                      const SizedBox(height: 20),
                      FilledButton(
                        onPressed: _submit,
                        child: const Text('Submit'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 24),
              child: Text(
                'MEADOW',
                style: TextStyle(
                  color: AppColors.grey,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

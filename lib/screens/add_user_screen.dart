import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/validators.dart';
import '../widgets/app_back_button.dart';
import '../widgets/app_snackbar.dart';
import '../widgets/labeled_text_field.dart';
import '../widgets/primary_button.dart';

class AddUserScreen extends StatefulWidget {
  const AddUserScreen({super.key});

  @override
  State<AddUserScreen> createState() => _AddUserScreenState();
}

class _AddUserScreenState extends State<AddUserScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _isSubmitting = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _isSubmitting.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    _isSubmitting.value = true;
    final success = await context.read<UserProvider>().createUser(
          name: _nameController.text,
          email: _emailController.text,
          phone: _phoneController.text,
        );
    _isSubmitting.value = false;

    if (!mounted) return;

    if (success) {
      Navigator.pop(context, true);
    } else {
      AppSnackBar.showError(context, 'Could not add user. Please try again.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppBackButton(),
                const SizedBox(height: 24),
                const Text('Add user', style: AppTextStyles.title),
                const SizedBox(height: 4),
                const Text(
                  'Fill in the details to create a new user.',
                  style: AppTextStyles.subtitle,
                ),
                const SizedBox(height: 24),
                LabeledTextField(
                  label: 'Name',
                  hintText: 'Name',
                  controller: _nameController,
                  textInputAction: TextInputAction.next,
                  validator: Validators.validateName,
                ),
                const SizedBox(height: 16),
                LabeledTextField(
                  label: 'Email',
                  hintText: 'Email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: Validators.validateEmail,
                ),
                const SizedBox(height: 16),
                LabeledTextField(
                  label: 'Phone number',
                  hintText: 'Phone number',
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                  validator: Validators.validatePhone,
                ),
                const SizedBox(height: 24),
                ValueListenableBuilder<bool>(
                  valueListenable: _isSubmitting,
                  builder: (context, isSubmitting, child) {
                    return PrimaryButton(
                      label: 'Add user',
                      isLoading: isSubmitting,
                      onPressed: _submitForm,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

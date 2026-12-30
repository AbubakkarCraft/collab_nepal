import 'package:flutter/material.dart';
import 'package:collab_nepal/utils/my_snackbar.dart';

import 'creator_login_page.dart';

class CreatorSignupPage extends StatefulWidget {
  const CreatorSignupPage({super.key});

  @override
  State<CreatorSignupPage> createState() => _CreatorSignupPageState();
}

class _CreatorSignupPageState extends State<CreatorSignupPage> {
  final formKey = GlobalKey<FormState>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final nameController = TextEditingController();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final socialUsernameController = TextEditingController();

  bool hidePassword = true;
  bool hideConfirmPassword = true;
  bool agreeTerms = false;

  String? selectedPlatform;
  String? selectedGender;

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    nameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    socialUsernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0E6),
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Form(
              key: formKey,
              child: DefaultTextStyle(
                style: const TextStyle(fontFamily: 'Poppins'),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(
                            Icons.arrow_back,
                            size: 28,
                            color: Color(0xFF142D2B),
                          ),
                        ),

                        Expanded(
                          child: Center(
                            child: Text(
                              'Creator Registration',
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF142D2B),
                              ),
                            ),
                          ),
                        ),

                        Image.asset(
                          'assets/images/cn_logo.png',
                          width: 42,
                          height: 42,
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // Gold Line
                    Container(
                      width: 45,
                      height: 5,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD6A85F),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // Heading
                    const Text(
                      'Create Your\nCreator Account',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF142D2B),
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Join our creative community, discover campaigns, and collaborate with brands across Nepal.',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 17,
                        height: 1.5,
                        color: Color(0xFF526B68),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // First Name
                    const Text('First Name', style: TextStyle(fontSize: 16, color: Color(0xFF142D2B))),
                    const SizedBox(height: 8),
                    _nameField(firstNameController, 'Enter your first name', 'Please enter your first name'),
                    const SizedBox(height: 18),
                    const Text('Last Name', style: TextStyle(fontSize: 16, color: Color(0xFF142D2B))),
                    const SizedBox(height: 8),
                    _nameField(lastNameController, 'Enter your last name', 'Please enter your last name'),
                    const SizedBox(height: 18),
                    const Text('Gender', style: TextStyle(fontSize: 16, color: Color(0xFF142D2B))),
                    const SizedBox(height: 8),
                    _genderField(),
                    const SizedBox(height: 18),

                    // Full Name
                    const Text(
                      'Full Name',
                      style: TextStyle(fontSize: 16, color: Color(0xFF142D2B)),
                    ),

                    const SizedBox(height: 8),

                    TextFormField(
                      controller: nameController,
                      style: const TextStyle(fontFamily: 'Poppins'),
                      decoration: InputDecoration(
                        hintText: 'Enter your full name',
                        hintStyle: const TextStyle(
                          fontFamily: 'Poppins',
                          color: Color(0xFF526B68),
                        ),
                        errorStyle: const TextStyle(fontFamily: 'Poppins'),
                        filled: true,
                        fillColor: const Color(0xFFFFFBFC),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 18,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0C9C0),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0C9C0),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFF142D2B),
                            width: 2,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your full name';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 18),

                    // Username
                    const Text(
                      'Username',
                      style: TextStyle(fontSize: 16, color: Color(0xFF142D2B)),
                    ),

                    const SizedBox(height: 8),

                    TextFormField(
                      controller: usernameController,
                      style: const TextStyle(fontFamily: 'Poppins'),
                      decoration: InputDecoration(
                        hintText: 'Choose a unique username',
                        hintStyle: const TextStyle(
                          fontFamily: 'Poppins',
                          color: Color(0xFF526B68),
                        ),
                        errorStyle: const TextStyle(fontFamily: 'Poppins'),
                        filled: true,
                        fillColor: const Color(0xFFFFFBFC),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 18,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0C9C0),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0C9C0),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFF142D2B),
                            width: 2,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please choose a username';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 18),

                    // Email Address
                    const Text(
                      'Email Address',
                      style: TextStyle(fontSize: 16, color: Color(0xFF142D2B)),
                    ),

                    const SizedBox(height: 8),

                    TextFormField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      style: const TextStyle(fontFamily: 'Poppins'),
                      decoration: InputDecoration(
                        hintText: 'Enter your email address',
                        hintStyle: const TextStyle(
                          fontFamily: 'Poppins',
                          color: Color(0xFF526B68),
                        ),
                        errorStyle: const TextStyle(fontFamily: 'Poppins'),
                        filled: true,
                        fillColor: const Color(0xFFFFFBFC),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 18,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0C9C0),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0C9C0),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFF142D2B),
                            width: 2,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email address';
                        }

                        if (!value.contains('@') || !value.contains('.')) {
                          return 'Please enter a valid email address';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 18),

                    // Phone Number
                    const Text(
                      'Phone Number',
                      style: TextStyle(fontSize: 16, color: Color(0xFF142D2B)),
                    ),

                    const SizedBox(height: 8),

                    TextFormField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      style: const TextStyle(fontFamily: 'Poppins'),
                      decoration: InputDecoration(
                        hintText: 'Enter your phone number',
                        hintStyle: const TextStyle(
                          fontFamily: 'Poppins',
                          color: Color(0xFF526B68),
                        ),
                        errorStyle: const TextStyle(fontFamily: 'Poppins'),
                        filled: true,
                        fillColor: const Color(0xFFFFFBFC),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 18,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0C9C0),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0C9C0),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFF142D2B),
                            width: 2,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your phone number';
                        }

                        if (value.length < 10) {
                          return 'Please enter a valid phone number';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 18),

                    // Password
                    const Text(
                      'Password',
                      style: TextStyle(fontSize: 16, color: Color(0xFF142D2B)),
                    ),

                    const SizedBox(height: 8),

                    TextFormField(
                      controller: passwordController,
                      obscureText: hidePassword,
                      style: const TextStyle(fontFamily: 'Poppins'),
                      decoration: InputDecoration(
                        hintText: 'Create a password',
                        hintStyle: const TextStyle(
                          fontFamily: 'Poppins',
                          color: Color(0xFF526B68),
                        ),
                        errorStyle: const TextStyle(fontFamily: 'Poppins'),
                        filled: true,
                        fillColor: const Color(0xFFFFFBFC),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 18,
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          },
                          icon: Icon(
                            hidePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: const Color(0xFF526B68),
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0C9C0),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0C9C0),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFF142D2B),
                            width: 2,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please create a password';
                        }

                        if (value.length < 8 ||
                            !RegExp(r'[A-Z]').hasMatch(value) ||
                            !RegExp(r'[a-z]').hasMatch(value) ||
                            !RegExp(r'[0-9]').hasMatch(value) ||
                            !RegExp(r'[!@#$%^&*(),.?":{}|<>_\-+=\[\]\\\/;]')
                                .hasMatch(value)) {
                          return 'Use a stronger password';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 18),

                    // Confirm Password
                    const Text(
                      'Confirm Password',
                      style: TextStyle(fontSize: 16, color: Color(0xFF142D2B)),
                    ),

                    const SizedBox(height: 8),

                    TextFormField(
                      controller: confirmPasswordController,
                      obscureText: hideConfirmPassword,
                      style: const TextStyle(fontFamily: 'Poppins'),
                      decoration: InputDecoration(
                        hintText: 'Re-enter your password',
                        hintStyle: const TextStyle(
                          fontFamily: 'Poppins',
                          color: Color(0xFF526B68),
                        ),
                        errorStyle: const TextStyle(fontFamily: 'Poppins'),
                        filled: true,
                        fillColor: const Color(0xFFFFFBFC),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 18,
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              hideConfirmPassword = !hideConfirmPassword;
                            });
                          },
                          icon: Icon(
                            hideConfirmPassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: const Color(0xFF526B68),
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0C9C0),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0C9C0),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFF142D2B),
                            width: 2,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please confirm your password';
                        }

                        if (value != passwordController.text) {
                          return 'Passwords do not match';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 22),

                    const Divider(color: Color(0xFFD0C9C0)),

                    const SizedBox(height: 10),

                    // Optional Social Media Details
                    const Text(
                      'Optional Social Media Details',
                      style: TextStyle(fontSize: 17, color: Color(0xFF526B68)),
                    ),

                    const SizedBox(height: 22),

                    // Primary Social Media Platform
                    const Text(
                      'Primary Social Media Platform',
                      style: TextStyle(fontSize: 16, color: Color(0xFF142D2B)),
                    ),

                    const SizedBox(height: 8),

                    DropdownButtonFormField<String>(
                      value: selectedPlatform,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        color: Color(0xFF142D2B),
                      ),
                      decoration: InputDecoration(
                        hintText: 'Select a platform',
                        hintStyle: const TextStyle(
                          fontFamily: 'Poppins',
                          color: Color(0xFF526B68),
                        ),
                        errorStyle: const TextStyle(fontFamily: 'Poppins'),
                        filled: true,
                        fillColor: const Color(0xFFFFFBFC),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 18,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0C9C0),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0C9C0),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFF142D2B),
                            width: 2,
                          ),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'Instagram',
                          child: Text(
                            'Instagram',
                            style: TextStyle(fontFamily: 'Poppins'),
                          ),
                        ),
                        DropdownMenuItem(
                          value: 'TikTok',
                          child: Text(
                            'TikTok',
                            style: TextStyle(fontFamily: 'Poppins'),
                          ),
                        ),
                        DropdownMenuItem(
                          value: 'YouTube',
                          child: Text(
                            'YouTube',
                            style: TextStyle(fontFamily: 'Poppins'),
                          ),
                        ),
                        DropdownMenuItem(
                          value: 'Facebook',
                          child: Text(
                            'Facebook',
                            style: TextStyle(fontFamily: 'Poppins'),
                          ),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedPlatform = value;
                        });
                      },
                    ),

                    const SizedBox(height: 18),

                    // Social Media Username
                    const Text(
                      'Social Media Username',
                      style: TextStyle(fontSize: 16, color: Color(0xFF142D2B)),
                    ),

                    const SizedBox(height: 8),

                    TextFormField(
                      controller: socialUsernameController,
                      style: const TextStyle(fontFamily: 'Poppins'),
                      decoration: InputDecoration(
                        hintText: 'Enter your social media username',
                        hintStyle: const TextStyle(
                          fontFamily: 'Poppins',
                          color: Color(0xFF526B68),
                        ),
                        errorStyle: const TextStyle(fontFamily: 'Poppins'),
                        filled: true,
                        fillColor: const Color(0xFFFFFBFC),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 18,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0C9C0),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0C9C0),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: Color(0xFF142D2B),
                            width: 2,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Terms and Conditions
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Checkbox(
                          value: agreeTerms,
                          activeColor: const Color(0xFF142D2B),
                          onChanged: (value) {
                            setState(() {
                              agreeTerms = value!;
                            });
                          },
                        ),

                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Wrap(
                              children: [
                                const Text(
                                  'I agree to the ',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF526B68),
                                  ),
                                ),

                                const Text(
                                  'Terms & Conditions',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF142D2B),
                                    decoration: TextDecoration.underline,
                                    decorationColor: Color(0xFFD6A85F),
                                  ),
                                ),

                                const Text(
                                  ' and ',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF526B68),
                                  ),
                                ),

                                const Text(
                                  'Privacy Policy',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF142D2B),
                                    decoration: TextDecoration.underline,
                                    decorationColor: Color(0xFFD6A85F),
                                  ),
                                ),

                                const Text(
                                  '.',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF526B68),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    // Create Creator Account Button
                    SizedBox(
                      width: double.infinity,
                      height: 58,
                      child: ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            if (!agreeTerms) {
                              MySnackBar.showError(
                                context,
                                'Please agree to Terms and Conditions',
                              );
                            } else {
                              MySnackBar.showSuccess(
                                context,
                                'Registration successful! Welcome, '
                                '${firstNameController.text.trim()} '
                                '${lastNameController.text.trim()}. '
                                'Gender: $selectedGender.',
                              );
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF142D2B),
                          foregroundColor: const Color(0xFFF5F0E6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40),
                          ),
                        ),
                        child: const Text(
                          'Create Creator Account',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Login Navigation
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Text(
                          'Already have an account? ',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16,
                            color: Color(0xFF526B68),
                          ),
                        ),

                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const CreatorLoginPage(),
                              ),
                            );
                          },
                          child: const Text(
                            'Log In',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF142D2B),
                              decoration: TextDecoration.underline,
                              decorationColor: Color(0xFFD6A85F),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _nameField(TextEditingController controller, String hint, String error) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(fontFamily: 'Poppins'),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontFamily: 'Poppins', color: Color(0xFF526B68)),
        errorStyle: const TextStyle(fontFamily: 'Poppins'),
        filled: true,
        fillColor: const Color(0xFFFFFBFC),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(22)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(22), borderSide: const BorderSide(color: Color(0xFFD0C9C0))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(22), borderSide: const BorderSide(color: Color(0xFF142D2B), width: 2)),
      ),
      validator: (value) => value == null || value.isEmpty ? error : null,
    );
  }

  Widget _genderField() {
    return DropdownButtonFormField<String>(
      value: selectedGender,
      style: const TextStyle(fontFamily: 'Poppins', color: Color(0xFF142D2B)),
      decoration: InputDecoration(
        hintText: 'Select your gender',
        hintStyle: const TextStyle(fontFamily: 'Poppins', color: Color(0xFF526B68)),
        errorStyle: const TextStyle(fontFamily: 'Poppins'),
        filled: true,
        fillColor: const Color(0xFFFFFBFC),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(22)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(22), borderSide: const BorderSide(color: Color(0xFFD0C9C0))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(22), borderSide: const BorderSide(color: Color(0xFF142D2B), width: 2)),
      ),
      items: const ['Male', 'Female', 'Other', 'Prefer not to say'].map((gender) => DropdownMenuItem(value: gender, child: Text(gender, style: TextStyle(fontFamily: 'Poppins')))).toList(),
      onChanged: (value) => setState(() => selectedGender = value),
      validator: (value) => value == null ? 'Please select your gender' : null,
    );
  }
}


import 'package:flutter/material.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/utils/validators.dart';

import 'dashboard_screen.dart';

class RegisterScreen extends StatefulWidget {
  static const routeName = '/register';

  const RegisterScreen({
    super.key,
  });

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _fullNameCtrl =
      TextEditingController();

  final _phoneCtrl =
      TextEditingController();

  final _emailCtrl =
      TextEditingController();

  final _passwordCtrl =
      TextEditingController();

  final _confirmPasswordCtrl =
      TextEditingController();

  bool _loading = false;

  String _selectedRole = 'student';

  Future<void> _onRegister() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _loading = true;
    });

    final success =
        await AuthService.instance.register(
      email: _emailCtrl.text.trim(),
      password:
          _passwordCtrl.text.trim(),
      role: _selectedRole,
      fullName:
          _fullNameCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
    );

    if (mounted) {
      setState(() {
        _loading = false;
      });
    }

    if (success) {
      if (!mounted) return;

      Navigator.pushReplacementNamed(
        context,
        DashboardScreen.routeName,
      );
    } else {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Registration failed. Please try again.',
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _fullNameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmPasswordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Register',
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(
            maxWidth: 500,
          ),
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.all(
              20,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const SizedBox(
                    height: 20,
                  ),

                  Text(
                    'Create an Account',
                    style:
                        Theme.of(context)
                            .textTheme
                            .headlineSmall,
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  const Text(
                    'Join as a Student or Teacher',
                  ),

                  const SizedBox(
                    height: 30,
                  ),

                  TextFormField(
                    controller:
                        _fullNameCtrl,
                    decoration:
                        const InputDecoration(
                      labelText:
                          'Full Name',
                      prefixIcon: Icon(
                        Icons.person,
                      ),
                    ),
                    validator: (value) {
                      if (value ==
                              null ||
                          value
                              .trim()
                              .isEmpty) {
                        return 'Please enter your full name';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  TextFormField(
                    controller:
                        _phoneCtrl,
                    keyboardType:
                        TextInputType.phone,
                    decoration:
                        const InputDecoration(
                      labelText:
                          'Phone Number',
                      prefixIcon: Icon(
                        Icons.phone,
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  TextFormField(
                    controller:
                        _emailCtrl,
                    keyboardType:
                        TextInputType
                            .emailAddress,
                    decoration:
                        const InputDecoration(
                      labelText:
                          'Email',
                      prefixIcon: Icon(
                        Icons.email,
                      ),
                    ),
                    validator:
                        Validators
                            .validateEmail,
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  TextFormField(
                    controller:
                        _passwordCtrl,
                    obscureText: true,
                    decoration:
                        const InputDecoration(
                      labelText:
                          'Password',
                      prefixIcon: Icon(
                        Icons.lock,
                      ),
                    ),
                    validator:
                        Validators
                            .validatePassword,
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  TextFormField(
                    controller:
                        _confirmPasswordCtrl,
                    obscureText: true,
                    decoration:
                        const InputDecoration(
                      labelText:
                          'Confirm Password',
                      prefixIcon: Icon(
                        Icons.lock_outline,
                      ),
                    ),
                    validator: (
                      value,
                    ) {
                      if (value !=
                          _passwordCtrl
                              .text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(
                    height: 24,
                  ),

                  const Align(
                    alignment:
                        Alignment
                            .centerLeft,
                    child: Text(
                      'Select Role',
                      style: TextStyle(
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  SizedBox(
                    width:
                        double.infinity,
                    child:
                        SegmentedButton<
                            String>(
                      segments:
                          const [
                        ButtonSegment<
                            String>(
                          value:
                              'student',
                          label: Text(
                            'Student',
                          ),
                          icon: Icon(
                            Icons.school,
                          ),
                        ),
                        ButtonSegment<
                            String>(
                          value:
                              'teacher',
                          label: Text(
                            'Teacher',
                          ),
                          icon: Icon(
                            Icons.person,
                          ),
                        ),
                      ],
                      selected: {
                        _selectedRole,
                      },
                      onSelectionChanged:
                          (
                        selection,
                      ) {
                        setState(() {
                          _selectedRole =
                              selection
                                  .first;
                        });
                      },
                    ),
                  ),

                  const SizedBox(
                    height: 30,
                  ),

                  SizedBox(
                    width:
                        double.infinity,
                    child:
                        ElevatedButton(
                      onPressed:
                          _loading
                              ? null
                              : _onRegister,
                      child: _loading
                          ? const SizedBox(
                              width:
                                  20,
                              height:
                                  20,
                              child:
                                  CircularProgressIndicator(
                                strokeWidth:
                                    2,
                              ),
                            )
                          : const Text(
                              'Register',
                            ),
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment
                            .center,
                    children: [
                      const Text(
                        'Already have an account?',
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(
                            context,
                          );
                        },
                        child:
                            const Text(
                          'Login',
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
    );
  }
}

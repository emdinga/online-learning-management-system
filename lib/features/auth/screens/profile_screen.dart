import 'package:flutter/material.dart';

import '../../../core/services/profile_services.dart';

class ProfileScreen extends StatefulWidget {
  static const routeName = '/profile';

  const ProfileScreen({
    super.key,
  });

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final _fullNameController =
      TextEditingController();

  final _phoneController =
      TextEditingController();

  String email = '';
  String role = '';

  bool loading = true;
  bool saving = false;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    try {
      final profile =
          await ProfileService.instance
              .getCurrentProfile();

      if (!mounted) return;

      if (profile != null) {
        _fullNameController.text =
            profile['full_name'] ?? '';

        _phoneController.text =
            profile['phone'] ?? '';

        email = profile['email'] ?? '';
        role = profile['role'] ?? '';
      }

      setState(() {
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Failed to load profile: $e',
          ),
        ),
      );
    }
  }

  Future<void> saveProfile() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    try {
      setState(() {
        saving = true;
      });

      await ProfileService.instance
          .updateProfile(
        fullName:
            _fullNameController.text.trim(),
        phone:
            _phoneController.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Profile updated successfully',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Failed to update profile: $e',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          saving = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Profile',
        ),
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : SingleChildScrollView(
              padding:
                  const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      child: Icon(
                        Icons.person,
                        size: 50,
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    Card(
                      child: Padding(
                        padding:
                            const EdgeInsets.all(
                          16,
                        ),
                        child: Column(
                          children: [
                            ListTile(
                              leading:
                                  const Icon(
                                Icons.email,
                              ),
                              title:
                                  const Text(
                                'Email',
                              ),
                              subtitle:
                                  Text(email),
                            ),
                            ListTile(
                              leading:
                                  const Icon(
                                Icons.badge,
                              ),
                              title:
                                  const Text(
                                'Role',
                              ),
                              subtitle:
                                  Text(role),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    TextFormField(
                      controller:
                          _fullNameController,
                      decoration:
                          const InputDecoration(
                        labelText:
                            'Full Name',
                        border:
                            OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null ||
                            value
                                .trim()
                                .isEmpty) {
                          return 'Enter your name';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(
                      height: 16,
                    ),

                    TextFormField(
                      controller:
                          _phoneController,
                      decoration:
                          const InputDecoration(
                        labelText:
                            'Phone Number',
                        border:
                            OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(
                      height: 24,
                    ),

                    SizedBox(
                      width:
                          double.infinity,
                      child:
                          ElevatedButton(
                        onPressed: saving
                            ? null
                            : saveProfile,
                        child: saving
                            ? const CircularProgressIndicator()
                            : const Text(
                                'Save Profile',
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
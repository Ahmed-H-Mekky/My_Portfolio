import 'dart:convert';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactMeSection extends StatefulWidget {
  const ContactMeSection({super.key});

  @override
  State<ContactMeSection> createState() => _ContactMeSectionState();
}

class _ContactMeSectionState extends State<ContactMeSection> {
  Map<String, dynamic>? _profileData;

  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _serviceController = TextEditingController();
  final _timelineController = TextEditingController();
  final _detailsController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _serviceController.dispose();
    _timelineController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  // Load Profile Data
  Future<void> loadData() async {
    try {
      final jsonString = await DefaultAssetBundle.of(
        context,
      ).loadString('assets/cv_info.json');

      if (!mounted) return;

      setState(() {
        _profileData = json.decode(jsonString);
      });
    } catch (e) {
      debugPrint('Failed to load profile data: $e');
    }
  }

  // Open Email
  Future<void> _openEmail(String email) async {
    final Uri uri;

    if (kIsWeb) {
      uri = Uri.https('mail.google.com', '/mail/', {
        'view': 'cm',
        'fs': '1',
        'to': email,
      });
    } else {
      uri = Uri(scheme: 'mailto', path: email);
    }

    await _launchUrl(uri);
  }

  // Open Phone Dialer
  Future<void> _openPhone(String phone) async {
    final cleanPhone = phone.replaceAll(RegExp(r'[\s()-]'), '');

    final uri = Uri(scheme: 'tel', path: cleanPhone);

    await _launchUrl(uri);
  }

  // Launch URL
  Future<void> _launchUrl(Uri uri) async {
    try {
      final launched = await launchUrl(uri, mode: LaunchMode.platformDefault);

      if (!launched) {
        _showMessage('Could not open the application');
      }
    } catch (e) {
      debugPrint('URL launch error: $e');
      _showMessage('Something went wrong');
    }
  }

  // Show Message
  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  // Send Email From Form
  Future<void> _sendEmail() async {
    if (!_formKey.currentState!.validate()) return;

    final myEmail = _profileData?['email'];

    if (myEmail == null || myEmail.toString().isEmpty) {
      _showMessage('Email address is not available');
      return;
    }

    final emailBody = '''
Name: ${_nameController.text}
Email: ${_emailController.text}
Phone: ${_phoneController.text}
Service: ${_serviceController.text}
Timeline: ${_timelineController.text}

Project Details:
${_detailsController.text}
''';

    final subject = 'New Project Inquiry';

    final Uri uri;

    if (kIsWeb) {
      uri = Uri.https('mail.google.com', '/mail/', {
        'view': 'cm',
        'fs': '1',
        'to': myEmail.toString(),
        'su': subject,
        'body': emailBody,
      });
    } else {
      uri = Uri(
        scheme: 'mailto',
        path: myEmail.toString(),
        queryParameters: {'subject': subject, 'body': emailBody},
      );
    }

    await _launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 700;

    final myEmail = _profileData?['email'] ?? 'example@email.com';
    final myNumber = _profileData?['phone_number'] ?? '+201000000000';

    final inputDecoration = InputDecoration(
      filled: true,
      fillColor: const Color(0xFF1A1A1A),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
      hintStyle: const TextStyle(color: Colors.white54),
    );

    Widget buildRow(List<Widget> children) {
      if (isWide) {
        return Row(
          children: [
            for (int i = 0; i < children.length; i++) ...[
              Expanded(child: children[i]),
              if (i < children.length - 1) const SizedBox(width: 16),
            ],
          ],
        );
      }

      return Column(
        children: [
          for (int i = 0; i < children.length; i++) ...[
            children[i],
            if (i < children.length - 1) const SizedBox(height: 16),
          ],
        ],
      );
    }

    return Container(
      color: Colors.black,
      padding: const EdgeInsets.all(24),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Contact me",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Cultivating Connections: Reach Out And Connect With Me",
                style: TextStyle(color: Colors.white54),
              ),

              const SizedBox(height: 24),

              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Name & Email
                    buildRow([
                      TextFormField(
                        controller: _nameController,
                        decoration: inputDecoration.copyWith(hintText: "Name"),
                        style: const TextStyle(color: Colors.white),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Required';
                          }
                          return null;
                        },
                      ),

                      TextFormField(
                        controller: _emailController,
                        decoration: inputDecoration.copyWith(hintText: "Email"),
                        style: const TextStyle(color: Colors.white),
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Required';
                          }

                          if (!RegExp(
                            r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                          ).hasMatch(v.trim())) {
                            return 'Invalid email';
                          }

                          return null;
                        },
                      ),
                    ]),

                    const SizedBox(height: 16),

                    // Phone & Service
                    buildRow([
                      TextFormField(
                        controller: _phoneController,
                        decoration: inputDecoration.copyWith(
                          hintText: "Phone Number",
                        ),
                        style: const TextStyle(color: Colors.white),
                        keyboardType: TextInputType.phone,
                      ),

                      TextFormField(
                        controller: _serviceController,
                        decoration: inputDecoration.copyWith(
                          hintText: "Service Of Interest",
                        ),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ]),

                    const SizedBox(height: 16),

                    // Timeline & Project Details
                    buildRow([
                      TextFormField(
                        controller: _timelineController,
                        decoration: inputDecoration.copyWith(
                          hintText: "Timeline",
                        ),
                        style: const TextStyle(color: Colors.white),
                      ),

                      TextFormField(
                        controller: _detailsController,
                        decoration: inputDecoration.copyWith(
                          hintText: "Project Details...",
                        ),
                        style: const TextStyle(color: Colors.white),
                        maxLines: isWide ? 4 : 5,
                      ),
                    ]),

                    const SizedBox(height: 24),

                    // Send Button
                    Align(
                      alignment:
                          isWide ? Alignment.centerRight : Alignment.center,
                      child: ElevatedButton(
                        onPressed: _sendEmail,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A1A1A),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: const BorderSide(color: Colors.white24),
                          ),
                        ),
                        child: const Text("Send"),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              const Divider(color: Colors.white24),

              const SizedBox(height: 20),

              // Contact Information
              if (isWide)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildContactItem(
                      const Icon(Icons.email, color: Colors.grey),
                      myEmail.toString(),
                      onTap: () => _openEmail(myEmail.toString()),
                    ),

                    const SizedBox(width: 40),

                    _buildContactItem(
                      const FaIcon(FontAwesomeIcons.phone, color: Colors.grey),
                      myNumber.toString(),
                      onTap: () => _openPhone(myNumber.toString()),
                    ),
                  ],
                )
              else
                Column(
                  children: [
                    _buildContactItem(
                      const Icon(Icons.email, color: Colors.grey),
                      myEmail.toString(),
                      onTap: () => _openEmail(myEmail.toString()),
                    ),

                    const SizedBox(height: 12),

                    _buildContactItem(
                      const FaIcon(FontAwesomeIcons.phone, color: Colors.grey),
                      myNumber.toString(),
                      onTap: () => _openPhone(myNumber.toString()),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  // Clickable Contact Item
  Widget _buildContactItem(
    Widget icon,
    String text, {
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon,
            const SizedBox(width: 8),
            SelectableText(
              text,
              style: const TextStyle(color: Colors.white70, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

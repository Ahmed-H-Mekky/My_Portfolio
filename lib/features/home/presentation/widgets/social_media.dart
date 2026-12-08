import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class SocialMedia extends StatelessWidget {
  const SocialMedia({super.key, required this.icon, required this.link});

  final FaIconData icon;
  final String link;

  Future<void> _openLink() async {
    final uri = Uri.tryParse(link);

    if (uri == null || !uri.hasScheme) return;

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _openLink,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white70, width: 1),
        ),
        padding: const EdgeInsets.all(8),
        child: FaIcon(icon, color: Colors.white70, size: 22),
      ),
    );
  }
}

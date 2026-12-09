import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:web/web.dart' as web;

class DownloadCVButton extends StatelessWidget {
  const DownloadCVButton({super.key});

  static const String filePath = 'assets/ahmed_hussein_cv.pdf';

  void _downloadCV(BuildContext context) {
    if (!kIsWeb) {
      debugPrint('CV download is supported on web only.');
      return;
    }

    try {
      final anchor =
          web.HTMLAnchorElement()
            ..href = filePath
            ..download = 'ahmed_hussein_cv.pdf'
            ..style.display = 'none';

      web.document.body?.append(anchor);
      anchor.click();
      anchor.remove();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('CV download started successfully!'),
          duration: Duration(seconds: 2),
        ),
      );
    } catch (e) {
      debugPrint('CV download error: $e');

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to download CV.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: Colors.white.withOpacity(0.6)),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: () => _downloadCV(context),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.download, size: 18),
          SizedBox(width: 8),
          Text('Download CV'),
        ],
      ),
    );
  }
}

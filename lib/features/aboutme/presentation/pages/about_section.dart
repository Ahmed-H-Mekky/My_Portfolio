import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final skills = [
      {'name': 'Flutter', 'percent': 1.0},
      {'name': 'Dart', 'percent': 1.0},
      {'name': 'REST APIs', 'percent': 1},
      {'name': 'Firebase', 'percent': 1},
      {'name': 'BLoC & Cubit & Provider', 'percent': 1},
      {'name': 'Clean Architecture & MVVM', 'percent': 1},
      {'name': 'Git / GitHub', 'percent': 1.0},
      {'name': 'UI Implementation', 'percent': 1.0},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "About Me",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.blueAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "I'm Ahmed Hussein, a Flutter Developer with 3 years of professional experience in mobile application development. "
              "I have successfully developed 12+ mobile applications across different industries, including CRM, E-commerce, Healthcare, Marketplaces, Sports, and more. "
              "I specialize in Flutter and Dart, with strong experience in Clean Architecture, MVVM, BLoC, Cubit, REST APIs, and Firebase. "
              "Throughout my career, I've focused on building scalable, high-performance applications with clean, reusable, and maintainable code. "
              "I'm passionate about creating pixel-perfect user interfaces, solving complex technical challenges, and turning ideas into reliable mobile solutions. "
              "I always strive to deliver high-quality work, follow best coding practices, and build applications that provide excellent user experiences.",

              textAlign: TextAlign.start,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 40),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 40,
              runSpacing: 40,
              children:
                  skills.map((skill) {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularPercentIndicator(
                          radius: 45,
                          lineWidth: 8,
                          percent: skill['percent'] as double,
                          animation: true,
                          circularStrokeCap: CircularStrokeCap.round,
                          backgroundColor: Colors.grey.shade800,
                          progressColor: Colors.blueAccent,
                          center: Text(
                            "${((skill['percent'] as double) * 100).toInt()}%",
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          skill['name'] as String,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    );
                  }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

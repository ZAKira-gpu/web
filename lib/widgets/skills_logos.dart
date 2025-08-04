import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SkillsLogos extends StatefulWidget {
  const SkillsLogos({super.key});

  @override
  State<SkillsLogos> createState() => _SkillsLogosState();
}

class _SkillsLogosState extends State<SkillsLogos>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  double scrollSpeed = 50; // pixels per second
  double position = 0.0;
  bool _isMobile = false;

  final List<Map<String, String>> skills = [
    {'name': 'Flutter', 'logo': 'assets/flutter.svg'},
    {'name': 'Python', 'logo': 'assets/python.svg'},
    {'name': 'Git', 'logo': 'assets/git.svg'},
    {'name': 'MySQL', 'logo': 'assets/mysql.svg'},
    {'name': 'Firebase', 'logo': 'assets/firebase.svg'},
    {'name': 'Supabase', 'logo': 'assets/supabase.svg'},
    {'name': 'iOS', 'logo': 'assets/ios.svg'},
    {'name': 'Android', 'logo': 'assets/android.svg'},
    {'name': 'Figma', 'logo': 'assets/xd.svg'},
    {'name': 'Flask', 'logo': 'assets/flask.svg'},
    {'name': 'FastAPI', 'logo': 'assets/fast-api.svg'},
  ];

  @override
  void initState() {
    super.initState();

    // Check if we're on mobile
    _isMobile = kIsWeb ? false : true;

    _controller = AnimationController(
      vsync: this,
      duration: Duration(
        hours: _isMobile ? 2 : 1,
      ), // Slower on mobile for better performance
    );

    // Run animation on both mobile and desktop, but with different speeds
    _controller.addListener(() {
      setState(() {
        // Slower scroll speed on mobile for better performance
        double currentScrollSpeed = _isMobile ? scrollSpeed / 2 : scrollSpeed;
        position -= currentScrollSpeed / 60; // Assuming 60 FPS
        if (position <= -skills.length * 140) {
          position = 0;
        }
      });
    });
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    _isMobile = isMobile;

    return Container(
      height: isMobile ? 100 : 120,
      width: double.infinity,
      margin: const EdgeInsets.only(top: 40, bottom: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            Positioned(
              left: position,
              child: Row(
                children: [
                  ...skills.map((skill) => _buildSkillLogo(skill, isMobile)),
                  // Repeat skills for seamless scrolling
                  ...skills.map((skill) => _buildSkillLogo(skill, isMobile)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillLogo(Map<String, String> skill, bool isMobile) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 24,
        vertical: isMobile ? 10 : 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // SVG Logo
          SvgPicture.asset(
            skill['logo']!,
            width: isMobile ? 50 : 65,
            height: isMobile ? 50 : 65,
            colorFilter: const ColorFilter.mode(
              Color(0xFF5ea092),
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            skill['name']!,
            style: TextStyle(
              color: const Color(0xFF5ea092),
              fontSize: isMobile ? 14 : 16,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_svg/flutter_svg.dart';

class project4 extends StatelessWidget {
  const project4({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Section with gradient and wave
            LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 900;
                return Stack(
                  children: [
                    // Gradient background with wave
                    SizedBox(
                      width: double.infinity,
                      height: isMobile ? 700 : height * 0.75,
                      child: ClipPath(
                        clipper: LandingWaveClipper(),
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFF4DB6AC), Color(0xFF00796B)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Hero content
                    SizedBox(
                      width: double.infinity,
                      height: isMobile ? 900 : height * 0.75,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 16 : 80,
                          vertical: isMobile ? 32 : 0,
                        ),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final isMobile = constraints.maxWidth < 900;
                            return isMobile
                                ? Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    // Title, subtitle, button
                                    Text(
                                      'Hoopoe News and AI Backend',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      'The Hoopoe News and AI Backend is a Python-based automated news article processing system.',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.white.withOpacity(0.9),
                                      ),
                                    ),
                                    const SizedBox(height: 24),
                                    _ProjectLinkButton(),
                                    const SizedBox(height: 16),
                                    // Images under text for mobile
                                    Container(
                                      margin: const EdgeInsets.only(top: 5),
                                      decoration: BoxDecoration(
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.18,
                                            ),
                                            blurRadius: 36,
                                            spreadRadius: 1,
                                            offset: Offset(32, 40),
                                          ),
                                        ],
                                      ),
                                      child: _ArchitectureDiagram(
                                        height: constraints.maxHeight * 0.6,
                                      ),
                                    ),
                                  ],
                                )
                                : Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    // Left: Title, subtitle, button
                                    Expanded(
                                      flex: 5,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Hoopoe News and AI Backend',
                                            style: TextStyle(
                                              fontSize: 54,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                          const SizedBox(height: 16),
                                          Text(
                                            'The Hoopoe News and AI Backend is a Python-based automated news article processing system.',
                                            style: TextStyle(
                                              fontSize: 20,
                                              color: Colors.white.withOpacity(
                                                0.9,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 32),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              left: 90,
                                            ),
                                            child: _ProjectLinkButton(),
                                          ),
                                          const SizedBox(height: 48),
                                        ],
                                      ),
                                    ),
                                    // Right: Phone mockup
                                    Expanded(
                                      flex: 5,
                                      child: Align(
                                        alignment: Alignment.center,
                                        child: Container(
                                          margin: const EdgeInsets.only(
                                            top: 20,
                                          ),
                                          decoration: BoxDecoration(
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black.withOpacity(
                                                  0.18,
                                                ),
                                                blurRadius: 36,
                                                spreadRadius: 1,
                                                offset: Offset(32, 40),
                                              ),
                                            ],
                                          ),
                                          child: _ArchitectureDiagram(
                                            height: height * 0.6,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                          },
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            // Why Is It Special Section
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 64, horizontal: 24),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isMobile = constraints.maxWidth < 900;
                  return Column(
                    children: [
                      Text(
                        'Why Is It Special',
                        style: TextStyle(
                          fontSize: isMobile ? 24 : 32,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF00796B),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        height: 3,
                        width: 60,
                        color: Color(0xFFFF4F81),
                      ),
                      const SizedBox(height: 32),
                      Flex(
                        direction: isMobile ? Axis.vertical : Axis.horizontal,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          isMobile
                              ? _FeatureCard(
                                icon: Icons.phone_iphone,
                                title: 'Platforms',
                                description: 'Mobile: Android and Ios.',
                                isMobile: true,
                              )
                              : Expanded(
                                child: _FeatureCard(
                                  icon: Icons.phone_iphone,
                                  title: 'Platforms',
                                  description: 'Mobile: Android and Ios.',
                                  isMobile: false,
                                ),
                              ),
                          SizedBox(
                            width: isMobile ? 0 : 32,
                            height: isMobile ? 32 : 0,
                          ),
                          isMobile
                              ? _FeatureCard(
                                icon: Icons.tag,
                                title: 'Tags',
                                description:
                                    '🚀 #Flutter💻 #WebDevelopment📱 #MobileApps👨‍💻 #Api #AI #supabase #mySQL #FreelanceDeveloper🌍 #CrossPlatformApps🛠️ #FlutterWeb📦 #AppDevelopment💼 #HireMe.',
                                isMobile: true,
                              )
                              : Expanded(
                                child: _FeatureCard(
                                  icon: Icons.tag,
                                  title: 'Tags',
                                  description:
                                      '🚀 #Flutter💻 #WebDevelopment📱 #MobileApps👨‍💻 #Api #AI #supabase #mySQL #FreelanceDeveloper🌍 #CrossPlatformApps🛠️ #FlutterWeb📦 #AppDevelopment💼 #HireMe.',
                                  isMobile: false,
                                ),
                              ),
                          SizedBox(
                            width: isMobile ? 0 : 32,
                            height: isMobile ? 32 : 0,
                          ),
                          isMobile
                              ? _FeatureCard(
                                icon: Icons.settings,
                                title: 'Technologies',
                                description:
                                    'Flask:Lightweight web framework for building APIs and web applications, python-dateutil:Powerful extensions to Python datetime for parsing and manipulating dates, News api:to fetch news, Hugging face ai model: to summarize the news, mySQL : database language .',
                                isMobile: true,
                              )
                              : Expanded(
                                child: _FeatureCard(
                                  icon: Icons.settings,
                                  title: 'Technologies',
                                  description:
                                      'Flask:Lightweight web framework for building APIs and web applications, python-dateutil:Powerful extensions to Python datetime for parsing and manipulating dates, News api:to fetch news, Hugging face ai model: to summarize the news, mySQL : database language .',
                                  isMobile: false,
                                ),
                              ),
                          SizedBox(
                            width: isMobile ? 0 : 32,
                            height: isMobile ? 32 : 0,
                          ),
                          isMobile
                              ? _FeatureCard(
                                icon: Icons.person_outline_outlined,
                                title: 'Developer',
                                description:
                                    'Zaki: Mobile App Developer | AI Enthusiast | Computer Vision Specialist | Metrology Engineer.',
                                isMobile: true,
                              )
                              : Expanded(
                                child: _FeatureCard(
                                  icon: Icons.person_outline_outlined,
                                  title: 'Developer',
                                  description:
                                      'Zaki: Mobile App Developer | AI Enthusiast | Computer Vision Specialist | Metrology Engineer.',
                                  isMobile: false,
                                ),
                              ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool isMobile;
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
    this.isMobile = false,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      margin: EdgeInsets.symmetric(
        horizontal: isMobile ? 0 : 8,
        vertical: isMobile ? 8 : 0,
      ),
      padding: const EdgeInsets.all(32),
      constraints: isMobile ? const BoxConstraints(maxWidth: 400) : null,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(color: Colors.grey.withOpacity(0.08)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48, color: Color(0xFF00796B)),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF00796B),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15, color: Colors.black87),
          ),
        ],
      ),
    );
    return isMobile ? Center(child: card) : card;
  }
}

class LandingWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 80);
    path.quadraticBezierTo(
      size.width / 4,
      size.height,
      size.width / 2,
      size.height - 40,
    );
    path.quadraticBezierTo(
      size.width * 3 / 4,
      size.height - 120,
      size.width,
      size.height - 40,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class _ProjectLinkButton extends StatefulWidget {
  @override
  State<_ProjectLinkButton> createState() => _ProjectLinkButtonState();
}

class _ProjectLinkButtonState extends State<_ProjectLinkButton> {
  bool _hovering = false;
  static const String url =
      'https://github.com/ZAKira-gpu/hoopoe_backend_render'; // Replace with your project link

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(_hovering ? 0.12 : 0.07),
              blurRadius: _hovering ? 16 : 8,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: _hovering ? const Color(0xFFFF4F81) : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(28),
            onTap: () async {
              if (await canLaunch(url)) {
                await launch(url);
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FaIcon(
                    FontAwesomeIcons.github,
                    color:
                        _hovering ? const Color(0xFFFF4F81) : Color(0xFF00796B),
                    size: 22,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Project Link',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color:
                          _hovering
                              ? const Color(0xFFFF4F81)
                              : Color(0xFF00796B),
                      letterSpacing: 0.5,
                    ),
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

class _ArchitectureDiagram extends StatelessWidget {
  final double height;

  const _ArchitectureDiagram({required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'System Architecture',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF00796B),
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                child: SelectableText(
                  '''                    ┌─────────────────┐
                    │    NewsAPI      │
                    │ (Article Fetch) │
                    └─────────────────┘
                              │
                              ▼
                    ┌─────────────────┐
                    │  Hugging Face   │
                    │ (AI Summarize)  │
                    └─────────────────┘
                              │
                              ▼
                    ┌─────────────────┐
                    │    Supabase     │
                    │   (Database)    │
                    └─────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                    Python Backend System                        │
│                                                                 │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐  │
│  │  Scheduler  │  │  Flask Web  │  │  Article    │  │  User       │  │
│  │ (Daily Task)│  │ (REST API)  │  │ Processor   │  │ Detection   │  │
│  │             │  │             │  │ (Fetch/Sum) │  │ (Auto Detect)│  │
│  └─────────────┘  └─────────────┘  └─────────────┘  └─────────────┘  │
└─────────────────────────────────────────────────────────────────┘''',
                  style: TextStyle(
                    fontSize: 12,
                    fontFamily: 'monospace',
                    color: Colors.black87,
                    height: 1.3,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

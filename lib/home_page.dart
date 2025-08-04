import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:website_portfolio/theme/gradient_theme.dart';
import 'package:website_portfolio/widgets/certifcates section_page.dart';
import 'package:website_portfolio/widgets/footer.dart';
import 'package:website_portfolio/widgets/navbar.dart';
import 'package:website_portfolio/widgets/hero_section.dart';
import 'package:website_portfolio/widgets/projects_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  bool _isMobile = false;

  final GlobalKey homeKey = GlobalKey();
  final GlobalKey certificatesKey = GlobalKey();
  final GlobalKey projectsKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    // Check if we're on mobile for performance optimizations
    _isMobile = kIsWeb ? false : true;
  }

  void scrollToSection(String section) {
    final sectionMap = {
      "Home": homeKey,
      "Certificates": certificatesKey,
      "Projects": projectsKey,
      "Contact": contactKey,
    };

    final targetContext = sectionMap[section]?.currentContext;
    if (targetContext != null) {
      Scrollable.ensureVisible(
        targetContext,
        duration: Duration(
          milliseconds: _isMobile ? 300 : 500,
        ), // Faster on mobile
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final gradient = Theme.of(context).extension<GradientTheme>()?.background;
    _isMobile = MediaQuery.of(context).size.width < 600; // Update mobile check

    return Scaffold(
      endDrawer:
          _isMobile
              ? Drawer(
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    _buildDrawerItem("Home"),
                    _buildDrawerItem("Certificate"),
                    _buildDrawerItem("Projects"),
                    _buildDrawerItem("Contact"),
                  ],
                ),
              )
              : null,
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(gradient: gradient),
        child: SingleChildScrollView(
          controller: _scrollController,
          // Optimize scrolling for mobile
          physics:
              _isMobile
                  ? const ClampingScrollPhysics()
                  : const BouncingScrollPhysics(),
          child: Column(
            children: [
              NavBar(onItemTap: scrollToSection),

              Container(
                key: homeKey,
                child: HeroSection(onViewMyWorkTap: scrollToSection),
              ),

              const SectionDivider(title: "Certificates", icon: Icons.school),

              Container(key: certificatesKey, child: CertificateSection()),

              const SectionDivider(title: "Projects", icon: Icons.code),

              Container(key: projectsKey, child: const ProjectsSection()),

              CustomFooter(key: contactKey),
            ],
          ),
        ),
      ),
    );
  }

  ListTile _buildDrawerItem(String title) {
    return ListTile(
      title: Text(title),
      onTap: () {
        Navigator.of(context).pop();
        scrollToSection(title);
      },
    );
  }
}

// Section Divider Widget - Optimized for mobile
class SectionDivider extends StatefulWidget {
  final String title;
  final IconData icon;

  const SectionDivider({Key? key, required this.title, this.icon = Icons.star})
    : super(key: key);

  @override
  State<SectionDivider> createState() => _SectionDividerState();
}

class _SectionDividerState extends State<SectionDivider>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<Offset> _slide;
  bool _isMobile = false;

  @override
  void initState() {
    super.initState();

    // Check if we're on mobile or web
    _isMobile = kIsWeb ? false : true;

    _controller = AnimationController(
      duration: Duration(
        milliseconds: _isMobile ? 500 : 2000,
      ), // Much faster on mobile
      vsync: this,
    );

    // Simplified animation behavior for mobile
    if (!_isMobile) {
      _controller.repeat(); // continuous shimmer only on desktop
    } else {
      _controller.forward(); // single quick animation on mobile
    }

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(_fade);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildShimmerLine() {
    return Expanded(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          // Simpler animation on mobile for better performance
          if (_isMobile) {
            return Container(
              height: 2,
              decoration: const BoxDecoration(color: Color(0xFF5ea092)),
            );
          }

          // Full shimmer effect on desktop
          final shimmerWidth = 0.3;
          final shimmerOffset =
              (_controller.value * (1 + shimmerWidth)) - shimmerWidth;

          return ShaderMask(
            shaderCallback: (bounds) {
              return LinearGradient(
                colors: const [
                  Color(0xFF1f3f3a),
                  Color(0xFF5ea092),
                  Color(0xFF1f3f3a),
                ],
                stops: const [0.0, 0.5, 1.0],
                begin: Alignment(-1.0 + shimmerOffset, 0),
                end: Alignment(1.0 + shimmerOffset, 0),
              ).createShader(bounds);
            },
            blendMode: BlendMode.srcATop,
            child: Container(
              height: 2,
              decoration: const BoxDecoration(color: Color(0xFF5ea092)),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Update mobile check based on actual screen size
    _isMobile = MediaQuery.of(context).size.width < 600;

    // For very small screens, disable animations completely for maximum performance
    bool isVerySmallScreen = MediaQuery.of(context).size.width < 400;

    if (isVerySmallScreen) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Container(
                height: 2,
                decoration: const BoxDecoration(color: Color(0xFF5ea092)),
              ),
            ),
            const SizedBox(width: 12),
            Icon(widget.icon, size: 20, color: const Color(0xFF5ea092)),
            const SizedBox(width: 8),
            Text(
              widget.title.toUpperCase(),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                fontFamily: 'Montserrat',
                color: Color(0xFF5ea092),
                letterSpacing: 2,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Container(
                height: 2,
                decoration: const BoxDecoration(color: Color(0xFF5ea092)),
              ),
            ),
          ],
        ),
      );
    }

    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildShimmerLine(),
              const SizedBox(width: 12),
              Icon(widget.icon, size: 20, color: const Color(0xFF5ea092)),
              const SizedBox(width: 8),
              Text(
                widget.title.toUpperCase(),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Montserrat',
                  color: Color(0xFF5ea092),
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(width: 8),
              _buildShimmerLine(),
            ],
          ),
        ),
      ),
    );
  }
}

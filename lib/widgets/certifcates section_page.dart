import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class CertificateSection extends StatelessWidget {
  const CertificateSection({super.key});

  @override
  Widget build(BuildContext context) {
    final brandColor = const Color(0xFF5ea092);
    final isMobile = MediaQuery.of(context).size.width < 700;

    final List<Map<String, String>> certificates = [
      {
        "image": "assets/mtf.webp",
        "title": "DevOps Certificate",
        "issuer": "MTF Institute",
        "url":
            "https://edu.gtf.pt/pluginfile.php/1/tool_certificate/issues/1743439939/3178026125MC.pdf",
      },
      {
        "image": "assets/flu.webp",
        "title": "Flutter Programming",
        "issuer": "Udemy",
        "url":
            "https://www.udemy.com/certificate/UC-fb4001a5-4da0-4714-8ebe-6b86d7a6e139/",
      },
      {
        "image": "assets/Ai.webp",
        "title": "AI Essentials",
        "issuer": "MTF Institute",
        "url":
            "https://edu.gtf.pt/pluginfile.php/1/tool_certificate/issues/1749671058/5688672423MC.pdf",
      },
      {
        "image": "assets/agil.webp",
        "title": "AGILE Methodology",
        "issuer": "MTf Institute",
        "url":
            "https://edu.gtf.pt/pluginfile.php/1/tool_certificate/issues/1749671525/0820710689MC.pdf",
      },
      {
        "image": "assets/FLUTTER.webp",
        "title": "Mobile App Development",
        "issuer": "IBM",
        "url":
        "https://www.coursera.org/account/accomplishments/certificate/HHURFW00H3Q0",
      },
      {
        "image": "assets/GOOGLE.webp",
        "title": "Ai Essentials",
        "issuer": "Google",
        "url":
        "https://www.coursera.org/account/accomplishments/specialization/certificate/4H54MV7COMVB",
      },
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 80),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 48, 16, 80),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFfafcfb), Color(0xFF45a99d)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "My Certificates",
              style: GoogleFonts.montserrat(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 40),
            isMobile
                ? Column(
                  children: List.generate(certificates.length, (index) {
                    final cert = certificates[index];
                    return AnimationConfiguration.staggeredList(
                      position: index,
                      duration: const Duration(milliseconds: 600),
                      child: SlideAnimation(
                        verticalOffset: 50,
                        child: FadeInAnimation(
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 24),
                            child: HoverCard(
                              imageUrl: cert['image']!,
                              title: cert['title']!,
                              issuer: cert['issuer']!,
                              url: cert['url']!,
                              brandColor: brandColor,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                )
                : SizedBox(
                  height: 520,
                  width: double.infinity,
                  child: ScrollConfiguration(
                    behavior: const ScrollBehavior().copyWith(scrollbars: true),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: List.generate(certificates.length, (index) {
                            final cert = certificates[index];
                            return Padding(
                              padding: const EdgeInsets.only(right: 36),
                              child: AnimationConfiguration.staggeredList(
                                position: index,
                                duration: const Duration(milliseconds: 600),
                                child: SlideAnimation(
                                  horizontalOffset: 50,
                                  child: FadeInAnimation(
                                    child: HoverCard(
                                      imageUrl: cert['image']!,
                                      title: cert['title']!,
                                      issuer: cert['issuer']!,
                                      url: cert['url']!,
                                      brandColor: brandColor,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

class HoverCard extends StatefulWidget {
  final String imageUrl;
  final String title;
  final String issuer;
  final String url;
  final Color brandColor;

  const HoverCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.issuer,
    required this.url,
    required this.brandColor,
  });

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool isHovered = false;

  void _launchUrl() async {
    final uri = Uri.parse(widget.url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        transform: Matrix4.identity()..scale(isHovered ? 1.05 : 1.0),
        curve: Curves.easeInOut,
        width: isMobile ? double.infinity : 380,
        constraints: isMobile ? const BoxConstraints(maxWidth: 350) : null,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: isHovered ? Colors.black26 : Colors.black12,
              blurRadius: isHovered ? 14 : 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: InkWell(
          onTap: _launchUrl,
          borderRadius: BorderRadius.circular(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(18),
                ),
                child: Image.asset(
                  widget.imageUrl,
                  height: isMobile ? 200 : 280,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder:
                      (context, error, stackTrace) => Container(
                        height: isMobile ? 200 : 280,
                        color: Colors.grey[300],
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.broken_image,
                          size: 40,
                          color: Colors.grey,
                        ),
                      ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(isMobile ? 16 : 20),
                child: Column(
                  children: [
                    Text(
                      widget.title,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.montserrat(
                        fontSize: isMobile ? 18 : 22,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF222222),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      widget.issuer,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.montserrat(
                        fontSize: isMobile ? 14 : 16,
                        color: widget.brandColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

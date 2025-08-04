import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:website_portfolio/widgets/project%20details_page%202.dart';
import 'package:website_portfolio/widgets/project%20details_page%203.dart';
import 'package:website_portfolio/widgets/project%20details_page%204.dart';
import 'package:website_portfolio/widgets/project%20details_page%205.dart';
import 'package:website_portfolio/widgets/project%20details_page.dart';

class ProjectCard extends StatefulWidget {
  final String imageUrl, title, description;
  final VoidCallback onTap;

  const ProjectCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()..translate(0.0, _hover ? -8 : 0),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF4DB6AC), Color(0xFF00796B)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.teal.withOpacity(0.3),
              offset: const Offset(0, 4),
              blurRadius: 10,
            ),
          ],
        ),
        margin: EdgeInsets.all(isMobile ? 8 : 12),
        width: isMobile ? double.infinity : 420,
        constraints: isMobile ? const BoxConstraints(maxWidth: 400) : null,
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child: Image.network(
                  widget.imageUrl,
                  height: isMobile ? 200 : 260,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      height: isMobile ? 200 : 260,
                      width: double.infinity,
                      color: Colors.grey[300],
                      child: Center(
                        child: CircularProgressIndicator(
                          value:
                              loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                  : null,
                          color: const Color(0xFF5ea092),
                        ),
                      ),
                    );
                  },
                  errorBuilder:
                      (context, error, stackTrace) => Container(
                        height: isMobile ? 200 : 260,
                        width: double.infinity,
                        color: Colors.grey[300],
                        child: const Center(
                          child: Icon(
                            Icons.error_outline,
                            size: 50,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(isMobile ? 16 : 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.montserrat(
                        fontSize: isMobile ? 18 : 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.description,
                      style: GoogleFonts.montserrat(
                        fontSize: isMobile ? 14 : 16,
                        color: Colors.white,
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

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    final projects = [
      ProjectCard(
        imageUrl:
            'https://9to5mac.com/wp-content/uploads/sites/6/2023/04/Apple-Weather-app.jpg?quality=82&strip=all&w=1024/300x200',
        title: ' Weather App',
        description:
            'A beautifully animated weather application built using Flutter.',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ProjectDetailsPage()),
          );
        },
      ),
      ProjectCard(
        imageUrl:
            'https://images.unsplash.com/photo-1522071820081-009f0129c71c?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D/300x200',
        title: ' Website for startup',
        description:
            'A responsive modern website for startup called orama using Flutter.',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ProjectDetailsPage2()),
          );
        },
      ),
      ProjectCard(
        imageUrl:
        'https://images.unsplash.com/photo-1585241936939-be4099591252?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D/300x200',
        title: 'Hoopoe App',
        description:
        'News app that give you daily articles, enhanced and powered by AI.',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => project3()),
          );
        },
      ),
      ProjectCard(
        imageUrl:
        'https://images.unsplash.com/photo-1641156803026-0b819059b04d?q=80&w=1332&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D/300x200',
        title: ' Hoopoe News and AI Backend',
        description:
        'A backend that fetches news and powered by AI ',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => project4()),
          );
        },
      ),
      ProjectCard(
        imageUrl:
        'https://plus.unsplash.com/premium_photo-1683141047802-524f4100f656?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D/300x200',
        title: 'CV-AI backend',
        description:
        'A backend that detect weapons in cctv footage using yolo',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => project5()),
          );
        },
      ),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 48),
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
          // Centered Title
          Center(
            child: Text(
              "My Projects",
              style: GoogleFonts.montserrat(
                fontSize: isMobile ? 28 : 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.5,
              ),
            ),
          ),
          SizedBox(height: isMobile ? 32 : 54),

          // Responsive project cards layout
          isMobile
              ? Column(children: projects.map((project) => project).toList())
              : SizedBox(
                height: 420,
                width: double.infinity,
                child: ScrollConfiguration(
                  behavior: const ScrollBehavior().copyWith(scrollbars: true),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children:
                            projects
                                .map(
                                  (project) => Padding(
                                    padding: const EdgeInsets.only(right: 26),
                                    child: project,
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

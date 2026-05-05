import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../data/portfolio_data.dart';
import '../widgets/section_title.dart';
import '../widgets/animated_section.dart';
import '../widgets/project_card.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 768;
    final isTablet = size.width >= 768 && size.width < 1100;
    final crossAxisCount = isMobile ? 1 : (isTablet ? 2 : 3);
    final childAspectRatio = isMobile ? 0.65 : (isTablet ? 0.58 : 0.55);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      child: Column(
        children: [
          const AnimatedSection(
            child: SectionTitle(title: 'My Projects', subtitle: 'Recent work'),
          ),
          const SizedBox(height: 16),
          const AnimatedSection(
            delay: Duration(milliseconds: 100),
            child: Text(
              'Each project is a unique piece of development, built with passion and precision.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: AppColors.textSecondary, height: 1.6),
            ),
          ),
          const SizedBox(height: 48),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 24,
                mainAxisSpacing: 24,
                childAspectRatio: childAspectRatio,
              ),
              itemCount: PortfolioData.projects.length,
              itemBuilder: (context, index) {
                return AnimatedSection(
                  delay: Duration(milliseconds: 150 * index),
                  child: ProjectCard(project: PortfolioData.projects[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

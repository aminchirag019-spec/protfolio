import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../data/portfolio_data.dart';
import '../widgets/section_title.dart';
import '../widgets/animated_section.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 80, vertical: 80),
      decoration: BoxDecoration(color: AppColors.surface.withValues(alpha: 0.3)),
      child: Column(
        children: [
          const AnimatedSection(
            child: SectionTitle(title: 'Experience & Education', subtitle: 'My journey'),
          ),
          const SizedBox(height: 48),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Experience
                const AnimatedSection(
                  delay: Duration(milliseconds: 100),
                  child: Row(
                    children: [
                      Icon(Icons.work_rounded, color: AppColors.primary, size: 22),
                      SizedBox(width: 10),
                      Text('Professional Experience',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                ...List.generate(PortfolioData.experience.length, (i) {
                  final exp = PortfolioData.experience[i];
                  return AnimatedSection(
                    delay: Duration(milliseconds: 200 + (i * 150)),
                    child: _buildTimelineItem(exp, i == PortfolioData.experience.length - 1),
                  );
                }),
                const SizedBox(height: 40),
                // Education
                const AnimatedSection(
                  delay: Duration(milliseconds: 500),
                  child: Row(
                    children: [
                      Icon(Icons.school_rounded, color: AppColors.secondary, size: 22),
                      SizedBox(width: 10),
                      Text('Education',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                ...List.generate(PortfolioData.education.length, (i) {
                  final edu = PortfolioData.education[i];
                  return AnimatedSection(
                    delay: Duration(milliseconds: 600 + (i * 150)),
                    child: _buildTimelineItem(edu, i == PortfolioData.education.length - 1),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(ExperienceData data, bool isLast) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline line
          SizedBox(
            width: 40,
            child: Column(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: data.isEducation ? AppColors.accentGradient : AppColors.primaryGradient,
                    boxShadow: [
                      BoxShadow(
                        color: (data.isEducation ? AppColors.secondary : AppColors.primary).withValues(alpha: 0.4),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Content
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 24),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.cardBg.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(data.title,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(data.duration,
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.primaryLight)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(data.company,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.secondary)),
                  const SizedBox(height: 10),
                  Text(data.description,
                      style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.5)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

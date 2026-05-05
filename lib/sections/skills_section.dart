import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../data/portfolio_data.dart';
import '../widgets/section_title.dart';
import '../widgets/animated_section.dart';
import '../widgets/animated_skill_bar.dart';

class SkillsSection extends StatefulWidget {
  const SkillsSection({super.key});

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 768;
    final crossAxisCount = isMobile ? 1 : (size.width < 1100 ? 2 : 2);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.3),
      ),
      child: Column(
        children: [
          const AnimatedSection(
            child: SectionTitle(
              title: 'Technical Skills',
              subtitle: 'My expertise',
            ),
          ),
          const SizedBox(height: 48),
          // Skill bars
          AnimatedSection(
            delay: const Duration(milliseconds: 200),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: isMobile ? 3.5 : 3.8,
                ),
                itemCount: PortfolioData.skills.length,
                itemBuilder: (context, index) {
                  final skill = PortfolioData.skills[index];
                  return AnimatedSkillBar(
                    name: skill.name,
                    level: skill.level,
                    icon: skill.icon,
                    delay: Duration(milliseconds: 100 * index),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 48),
          // Tech stack chips
          AnimatedSection(
            delay: const Duration(milliseconds: 400),
            child: Column(
              children: [
                const Text(
                  'TECH STACK',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textMuted,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: PortfolioData.techCategories
                      .map((tech) => _buildTechChip(tech))
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTechChip(String tech) {
    return _TechChip(tech: tech);
  }
}

class _TechChip extends StatefulWidget {
  final String tech;
  const _TechChip({required this.tech});

  @override
  State<_TechChip> createState() => _TechChipState();
}

class _TechChipState extends State<_TechChip> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: _isHovering
              ? AppColors.primary.withValues(alpha: 0.15)
              : AppColors.cardBg,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: _isHovering
                ? AppColors.primary.withValues(alpha: 0.4)
                : Colors.white.withValues(alpha: 0.05),
          ),
          boxShadow: _isHovering
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    blurRadius: 15,
                  ),
                ]
              : [],
        ),
        child: Text(
          widget.tech,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: _isHovering ? AppColors.primaryLight : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_colors.dart';
import '../data/portfolio_data.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 80, vertical: 32),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.5),
        border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.05))),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildFooterLink(Icons.code, 'GitHub', PortfolioData.githubUrl),
              const SizedBox(width: 20),
              _buildFooterLink(Icons.work_outline, 'LinkedIn', PortfolioData.linkedinUrl),
              const SizedBox(width: 20),
              _buildFooterLink(Icons.email_outlined, 'Email', 'mailto:${PortfolioData.email}'),
            ],
          ),
          const SizedBox(height: 20),
          Container(width: 60, height: 1, color: Colors.white.withValues(alpha: 0.1)),
          const SizedBox(height: 20),
          RichText(
            textAlign: TextAlign.center,
            text: const TextSpan(
              style: TextStyle(fontSize: 13, color: AppColors.textMuted),
              children: [
                TextSpan(text: 'Designed & Built by '),
                TextSpan(
                  text: 'Chirag Amin',
                  style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                ),
                TextSpan(text: ' with ❤️ using '),
                TextSpan(
                  text: 'Flutter',
                  style: TextStyle(color: AppColors.secondary, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '© 2025 All rights reserved.',
            style: TextStyle(fontSize: 12, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterLink(IconData icon, String label, String url) {
    return _FooterIcon(icon: icon, label: label, url: url);
  }
}

class _FooterIcon extends StatefulWidget {
  final IconData icon;
  final String label;
  final String url;
  const _FooterIcon({required this.icon, required this.label, required this.url});

  @override
  State<_FooterIcon> createState() => _FooterIconState();
}

class _FooterIconState extends State<_FooterIcon> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: () async {
          final uri = Uri.parse(widget.url);
          if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: _hovering ? AppColors.primary.withValues(alpha: 0.15) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(widget.icon, size: 22, color: _hovering ? AppColors.primary : AppColors.textMuted),
        ),
      ),
    );
  }
}

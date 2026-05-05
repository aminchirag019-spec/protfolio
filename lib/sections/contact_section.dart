import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_colors.dart';
import '../data/portfolio_data.dart';
import '../widgets/section_title.dart';
import '../widgets/animated_section.dart';
import '../widgets/gradient_button.dart';
import '../widgets/glass_card.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 80, vertical: 80),
      child: Column(
        children: [
          const AnimatedSection(
            child: SectionTitle(title: 'Get In Touch', subtitle: 'Contact me'),
          ),
          const SizedBox(height: 16),
          const AnimatedSection(
            delay: Duration(milliseconds: 100),
            child: Text(
              "Have a project in mind or want to collaborate? Let's connect!",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: AppColors.textSecondary, height: 1.6),
            ),
          ),
          const SizedBox(height: 48),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: isMobile ? _buildMobileLayout() : _buildDesktopLayout(),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: AnimatedSection(delay: const Duration(milliseconds: 200), child: _buildContactInfo())),
        const SizedBox(width: 40),
        Expanded(flex: 2, child: AnimatedSection(delay: const Duration(milliseconds: 300), child: _buildContactForm())),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        AnimatedSection(delay: const Duration(milliseconds: 200), child: _buildContactInfo()),
        const SizedBox(height: 32),
        AnimatedSection(delay: const Duration(milliseconds: 300), child: _buildContactForm()),
      ],
    );
  }

  Widget _buildContactInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Let's work together",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
        const SizedBox(height: 16),
        const Text(
          'Feel free to reach out for collaborations, internship opportunities, or just a friendly chat about Flutter development.',
          style: TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.6),
        ),
        const SizedBox(height: 32),
        _buildContactItem(Icons.email_rounded, 'Email', PortfolioData.email, 'mailto:${PortfolioData.email}'),
        const SizedBox(height: 16),
        _buildContactItem(Icons.phone_rounded, 'Phone', PortfolioData.phone, 'tel:${PortfolioData.phone}'),
        const SizedBox(height: 16),
        _buildContactItem(Icons.location_on_rounded, 'Location', PortfolioData.location, ''),
        const SizedBox(height: 32),
        // Social links
        Row(
          children: [
            _buildSocialButton(Icons.code, 'GitHub', PortfolioData.githubUrl),
            const SizedBox(width: 12),
            _buildSocialButton(Icons.work_outline, 'LinkedIn', PortfolioData.linkedinUrl),
          ],
        ),
      ],
    );
  }

  Widget _buildContactItem(IconData icon, String label, String value, String url) {
    return InkWell(
      onTap: url.isNotEmpty ? () => _launchUrl(url) : null,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: Colors.white),
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textMuted, fontWeight: FontWeight.w500)),
                Text(value, style: const TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.w500)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialButton(IconData icon, String label, String url) {
    return _SocialBtn(icon: icon, label: label, url: url);
  }

  Widget _buildContactForm() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Send a Message',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 24),
          _buildTextField('Your Name', Icons.person_outline, _nameController),
          const SizedBox(height: 16),
          _buildTextField('Your Email', Icons.email_outlined, _emailController),
          const SizedBox(height: 16),
          _buildTextField('Your Message', Icons.message_outlined, _messageController, maxLines: 5),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: GradientButton(
              text: 'Send Message',
              icon: Icons.send_rounded,
              onPressed: _sendMessage,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String hint, IconData icon, TextEditingController controller, {int maxLines = 1}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white, fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
        prefixIcon: maxLines == 1 ? Icon(icon, color: AppColors.textMuted, size: 20) : null,
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: maxLines > 1 ? 16 : 0),
      ),
    );
  }

  void _sendMessage() async {
    final name = _nameController.text;
    final email = _emailController.text;
    final message = _messageController.text;
    if (name.isEmpty || email.isEmpty || message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please fill all fields'),
          backgroundColor: AppColors.primary,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }
    final mailUrl = 'mailto:${PortfolioData.email}?subject=Portfolio Contact from $name&body=$message\n\nFrom: $name ($email)';
    await _launchUrl(mailUrl);
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

class _SocialBtn extends StatefulWidget {
  final IconData icon;
  final String label;
  final String url;
  const _SocialBtn({required this.icon, required this.label, required this.url});

  @override
  State<_SocialBtn> createState() => _SocialBtnState();
}

class _SocialBtnState extends State<_SocialBtn> {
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
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: _hovering ? AppColors.primary.withValues(alpha: 0.15) : AppColors.cardBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _hovering ? AppColors.primary.withValues(alpha: 0.4) : Colors.white.withValues(alpha: 0.05)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, size: 18, color: _hovering ? AppColors.primary : AppColors.textSecondary),
              const SizedBox(width: 8),
              Text(widget.label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: _hovering ? AppColors.primary : AppColors.textSecondary)),
            ],
          ),
        ),
      ),
    );
  }
}

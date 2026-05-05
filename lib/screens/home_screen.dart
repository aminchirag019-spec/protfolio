import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_colors.dart';
import '../data/portfolio_data.dart';
import '../sections/hero_section.dart';
import '../sections/about_section.dart';
import '../sections/skills_section.dart';
import '../sections/projects_section.dart';
import '../sections/experience_section.dart';
import '../sections/contact_section.dart';
import '../sections/footer_section.dart';
import '../bloc/portfolio_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  // Section keys for scroll navigation
  final _heroKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _contactKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    context.read<PortfolioBloc>().add(ScrollChanged(_scrollController.offset));
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PortfolioBloc, PortfolioState>(
      builder: (context, state) {
        if (state.status == PortfolioStatus.loading || state.status == PortfolioStatus.initial) {
          return const _LoadingScreen();
        }

        final isMobile = MediaQuery.of(context).size.width < 768;
        return Scaffold(
          backgroundColor: AppColors.background,
          extendBodyBehindAppBar: true,
          appBar: _buildAppBar(isMobile),
          drawer: isMobile ? _Drawer(
            aboutKey: _aboutKey,
            skillsKey: _skillsKey,
            projectsKey: _projectsKey,
            experienceKey: _experienceKey,
            contactKey: _contactKey,
            onScrollToSection: _scrollToSection,
          ) : null,
          body: Stack(
            children: [
              // Main content
              SingleChildScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    RepaintBoundary(
                      child: SizedBox(key: _heroKey, child: HeroSection(
                        onViewProjects: () => _scrollToSection(_projectsKey),
                        onContact: () => _scrollToSection(_contactKey),
                      )),
                    ),
                    SizedBox(key: _aboutKey, child: const AboutSection()),
                    SizedBox(key: _skillsKey, child: const SkillsSection()),
                    SizedBox(key: _projectsKey, child: const ProjectsSection()),
                    SizedBox(key: _experienceKey, child: const ExperienceSection()),
                    SizedBox(key: _contactKey, child: const ContactSection()),
                    const FooterSection(),
                  ],
                ),
              ),
              // Back to top FAB
              if (state.showBackToTop)
                Positioned(
                  bottom: 24,
                  right: 24,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 300),
                    builder: (context, value, child) {
                      return Transform.scale(scale: value, child: child);
                    },
                    child: FloatingActionButton.small(
                      onPressed: () {
                        _scrollController.animateTo(
                          0,
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.easeOutCubic,
                        );
                      },
                      backgroundColor: AppColors.primary,
                      child: const Icon(Icons.keyboard_arrow_up, color: Colors.white),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(bool isMobile) {
    return AppBar(
      backgroundColor: AppColors.background.withValues(alpha: 0.85),
      elevation: 0,
      scrolledUnderElevation: 0,
      title: ShaderMask(
        shaderCallback: (bounds) => AppColors.primaryGradient.createShader(bounds),
        child: const Text(
          'CA',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 2),
        ),
      ),
      actions: isMobile
          ? null
          : [
              _buildNavItem('About', _aboutKey),
              _buildNavItem('Skills', _skillsKey),
              _buildNavItem('Projects', _projectsKey),
              _buildNavItem('Experience', _experienceKey),
              _buildNavItem('Contact', _contactKey),
              const SizedBox(width: 16),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                child: OutlinedButton.icon(
                  onPressed: () => _launchUrl(PortfolioData.githubUrl),
                  icon: const Icon(Icons.code, size: 16),
                  label: const Text('GitHub', style: TextStyle(fontSize: 13)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: BorderSide(color: AppColors.primary.withValues(alpha: 0.5)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                ),
              ),
              const SizedBox(width: 8),
            ],
    );
  }

  Widget _buildNavItem(String label, GlobalKey key) {
    return _NavItem(label: label, onTap: () => _scrollToSection(key));
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

class _LoadingScreen extends StatelessWidget {
  const _LoadingScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 800),
              builder: (context, value, child) {
                return Transform.scale(
                  scale: value,
                  child: Opacity(opacity: value, child: child),
                );
              },
              child: ShaderMask(
                shaderCallback: (bounds) => AppColors.heroGradient.createShader(bounds),
                child: const Text(
                  'CA',
                  style: TextStyle(fontSize: 64, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 4),
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: 200,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 1800),
                curve: Curves.easeInOut,
                builder: (context, value, child) {
                  return LinearProgressIndicator(
                    value: value,
                    backgroundColor: AppColors.surface,
                    valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                    borderRadius: BorderRadius.circular(4),
                    minHeight: 3,
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Loading portfolio...',
              style: TextStyle(fontSize: 13, color: AppColors.textMuted, letterSpacing: 1),
            ),
          ],
        ),
      ),
    );
  }
}

class _Drawer extends StatelessWidget {
  final GlobalKey aboutKey;
  final GlobalKey skillsKey;
  final GlobalKey projectsKey;
  final GlobalKey experienceKey;
  final GlobalKey contactKey;
  final Function(GlobalKey) onScrollToSection;

  const _Drawer({
    required this.aboutKey,
    required this.skillsKey,
    required this.projectsKey,
    required this.experienceKey,
    required this.contactKey,
    required this.onScrollToSection,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surface,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 24),
            ShaderMask(
              shaderCallback: (bounds) => AppColors.primaryGradient.createShader(bounds),
              child: const Text(
                'CA',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 2),
              ),
            ),
            const SizedBox(height: 8),
            const Text('Chirag Amin', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
            const SizedBox(height: 32),
            const Divider(color: Colors.white10),
            _buildDrawerItem(context, Icons.person_outline, 'About', aboutKey),
            _buildDrawerItem(context, Icons.code, 'Skills', skillsKey),
            _buildDrawerItem(context, Icons.rocket_launch_outlined, 'Projects', projectsKey),
            _buildDrawerItem(context, Icons.work_outline, 'Experience', experienceKey),
            _buildDrawerItem(context, Icons.mail_outline, 'Contact', contactKey),
            const Spacer(),
            const Divider(color: Colors.white10),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Built with Flutter ❤️',
                style: TextStyle(fontSize: 12, color: AppColors.textMuted),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context, IconData icon, String label, GlobalKey key) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary, size: 22),
      title: Text(label, style: const TextStyle(color: Colors.white, fontSize: 15)),
      onTap: () {
        Navigator.pop(context);
        onScrollToSection(key);
      },
    );
  }
}

class _NavItem extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _NavItem({required this.label, required this.onTap});

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: _hovering ? FontWeight.w600 : FontWeight.w400,
                  color: _hovering ? AppColors.primary : AppColors.textSecondary,
                ),
                child: Text(widget.label),
              ),
              const SizedBox(height: 2),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: _hovering ? 20 : 0,
                height: 2,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

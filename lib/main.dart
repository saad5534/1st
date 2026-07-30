import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:ui' as ui;
import 'dart:math';

void main() {
  runApp(const MyPortfolio());
}

class MyPortfolio extends StatelessWidget {
  const MyPortfolio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Saad Masood · AI Engineer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter',
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0A1628),
          brightness: Brightness.light,
          primary: const Color(0xFF0A1628),
          secondary: const Color(0xFF2563EB),
          tertiary: const Color(0xFF3B82F6),
          surface: const Color(0xFFF8FAFC),
          background: const Color(0xFFF1F5F9),
        ),
        scaffoldBackgroundColor: const Color(0xFFF1F5F9),
      ),
      home: const PortfolioHome(),
    );
  }
}

class PortfolioImage extends StatelessWidget {
  final String assetPath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? placeholder;

  const PortfolioImage({
    super.key,
    required this.assetPath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.placeholder,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: const Color(0xFFF1F5F9),
          child: Center(
            child: Icon(
              Icons.image,
              color: const Color(0xFF94A3B8),
              size: width != null && width! < 50 ? 20 : 30,
            ),
          ),
        );
      },
    );
  }
}

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  bool _isAnimated = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _animationController.forward();
        setState(() {
          _isAnimated = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const AnimatedBackground(),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1400),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isMobile = constraints.maxWidth < 900;
                    return isMobile
                        ? _buildMobileLayout()
                        : _buildDesktopLayout();
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: AnimatedOpacity(
            opacity: _isAnimated ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 600),
            child: Transform.translate(
              offset: Offset(0, _isAnimated ? 0 : 30),
              child: Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage('assets/images/background.png'),
                    fit: BoxFit.cover,
                    opacity: 0.08,
                  ),
                  color: Colors.white.withOpacity(0.92),
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.6),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF001428).withOpacity(0.06),
                      blurRadius: 60,
                      offset: const Offset(0, 30),
                      spreadRadius: -15,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(32),
                  child: BackdropFilter(
                    filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: _buildMainContent(),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 20),
        AnimatedOpacity(
          opacity: _isAnimated ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 800),
          child: Transform.translate(
            offset: Offset(_isAnimated ? 0 : 30, 0),
            child: Container(
              width: 280,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.92),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(
                  color: Colors.white.withOpacity(0.6),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF001428).withOpacity(0.06),
                    blurRadius: 60,
                    offset: const Offset(0, 30),
                    spreadRadius: -15,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: BackdropFilter(
                  filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: _buildProfileSidebar(),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        AnimatedOpacity(
          opacity: _isAnimated ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 500),
          child: Transform.translate(
            offset: Offset(0, _isAnimated ? 0 : -20),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.92),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Colors.white.withOpacity(0.6),
                  width: 1.5,
                ),
              ),
              child: _buildProfileSidebar(),
            ),
          ),
        ),
        const SizedBox(height: 16),
        AnimatedOpacity(
          opacity: _isAnimated ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 600),
          child: Transform.translate(
            offset: Offset(0, _isAnimated ? 0 : 20),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: AssetImage('assets/images/background.png'),
                  fit: BoxFit.cover,
                  opacity: 0.08,
                ),
                color: Colors.white.withOpacity(0.92),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Colors.white.withOpacity(0.6),
                  width: 1.5,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: BackdropFilter(
                  filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: _buildMainContent(),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileSidebar() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TweenAnimationBuilder<double>(
          duration: const Duration(seconds: 2),
          tween: Tween(begin: 0.0, end: 1.0),
          curve: Curves.easeInOut,
          builder: (context, value, child) {
            return Transform.scale(
              scale: 0.85 + (0.15 * value),
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF2563EB),
                      const Color(0xFF3B82F6),
                      const Color(0xFF60A5FA),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2563EB).withOpacity(0.3),
                      blurRadius: 30,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: ClipOval(
                    child: PortfolioImage(
                      assetPath: 'assets/images/ss.jpeg',
                      fit: BoxFit.cover,
                      width: 142,
                      height: 142,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 14),
        ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              colors: [
                const Color(0xFF0A1628),
                const Color(0xFF2563EB),
                const Color(0xFF0A1628),
              ],
              stops: const [0.2, 0.5, 0.8],
            ).createShader(bounds);
          },
          child: const Text(
            'Saad Masood',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF2563EB).withOpacity(0.08),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'AI Engineer · CV Specialist',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF2563EB),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFF22C55E).withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFF22C55E).withOpacity(0.2)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: const Color(0xFF22C55E),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(width: 6),
              const Text(
                'Available for opportunities',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF166534),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        const Divider(color: Color(0xFFE2E8F0), thickness: 1),
        const SizedBox(height: 12),
        ...[
          'Rawalpindi, Pakistan',
          '0300-9854073',
          'saadmasoodrajag@gmail.com',
        ].asMap().entries.map((entry) {
          final index = entry.key;
          final text = entry.value;
          final isClickable = index > 0;
          return Padding(
            padding: EdgeInsets.only(bottom: index < 2 ? 8 : 0),
            child: _SidebarInfoItem(
              icon: [
                Icons.location_on_rounded,
                Icons.phone_rounded,
                Icons.email_rounded,
              ][index],
              label: text,
              onTap: isClickable
                  ? () => _launchUrl(
                      index == 1
                          ? 'tel:03009854073'
                          : 'mailto:saadmasoodrajag@gmail.com',
                    )
                  : null,
            ),
          );
        }).toList(),
        const SizedBox(height: 12),
        const Divider(color: Color(0xFFE2E8F0), thickness: 1),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            _SidebarSocialButtonWithIcon(
              iconPath: 'assets/images/github.png',
              label: 'GitHub',
              onTap: () => _launchUrl('https://github.com/saadmasood'),
            ),
            _SidebarSocialButtonWithIcon(
              iconPath: 'assets/images/linkedin.png',
              label: 'LinkedIn',
              onTap: () => _launchUrl('https://linkedin.com/in/saadmasood'),
            ),
            _SidebarSocialButtonWithIcon(
              iconPath: 'assets/images/whatsapp.png',
              label: 'WhatsApp',
              onTap: () => _launchUrl('https://wa.me/923009854073'),
            ),
          ],
        ),
        const SizedBox(height: 14),
        const Divider(color: Color(0xFFE2E8F0), thickness: 1),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF2563EB).withOpacity(0.08),
                const Color(0xFF3B82F6).withOpacity(0.04),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFF2563EB).withOpacity(0.15),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.bolt_rounded,
                    color: const Color(0xFF2563EB),
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Quick Facts',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF0A1628),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ...const [
                _QuickFactItem(
                  icon: Icons.school_rounded,
                  text: 'BS Artificial Intelligence',
                ),
                _QuickFactItem(
                  icon: Icons.star_rounded,
                  text: '8+ Projects Completed',
                ),
                _QuickFactItem(
                  icon: Icons.work_rounded,
                  text: '1 Industry Internship',
                ),
                _QuickFactItem(
                  icon: Icons.code_rounded,
                  text: 'YOLOv8 · TensorFlow · OpenCV',
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 4),
      ],
    );
  }

  static void _launchUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (_) {}
  }

  Widget _buildMainContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF2563EB).withOpacity(0.08),
                const Color(0xFF3B82F6).withOpacity(0.04),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFF2563EB).withOpacity(0.15),
            ),
          ),
          child: Row(
            children: [
              const Icon(Icons.note, color: Color(0xFF2563EB), size: 22),
              const SizedBox(width: 14),
              Expanded(
                child: const Text(
                  'Building production-ready computer vision systems with YOLOv8, OpenCV, and TensorFlow. Specialized in deep learning models and real-time object detection.',
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xFF334155),
                    height: 1.6,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const StatsSection(),
        const SizedBox(height: 24),
        const SectionHeader(
          title: 'Featured Projects',
          icon: Icons.code_rounded,
          subtitle: 'Selected work',
        ),
        const SizedBox(height: 16),
        const ProjectGrid(),
        const SizedBox(height: 24),
        const SectionHeader(
          title: 'Experience',
          icon: Icons.work_outline_rounded,
          subtitle: 'Professional journey',
        ),
        const SizedBox(height: 16),
        const ExperienceSection(),
        const SizedBox(height: 24),
        const SectionHeader(
          title: 'Technical Skills',
          icon: Icons.psychology_rounded,
          subtitle: 'Tech stack',
        ),
        const SizedBox(height: 16),
        const SkillsSection(),
        const SizedBox(height: 24),
        const SectionHeader(
          title: "Let's Connect",
          icon: Icons.rocket_launch_rounded,
          subtitle: 'Get in touch',
        ),
        const SizedBox(height: 16),
        const ContactSection(),
        const SizedBox(height: 10),
        const FooterSection(),
      ],
    );
  }
}

class _QuickFactItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _QuickFactItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Icon(icon, size: 14, color: const Color(0xFF2563EB).withOpacity(0.7)),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF475569),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarInfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _SidebarInfoItem({required this.icon, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          children: [
            Icon(icon, size: 18, color: const Color(0xFF2563EB)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  color: onTap != null
                      ? const Color(0xFF2563EB)
                      : const Color(0xFF475569),
                  fontWeight: onTap != null ? FontWeight.w500 : FontWeight.w400,
                  decoration: onTap != null ? TextDecoration.underline : null,
                  decorationColor: const Color(0xFF2563EB).withOpacity(0.3),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SidebarSocialButtonWithIcon extends StatelessWidget {
  final String iconPath;
  final String label;
  final VoidCallback onTap;

  const _SidebarSocialButtonWithIcon({
    required this.iconPath,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9).withOpacity(0.7),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE2E8F0).withOpacity(0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              PortfolioImage(
                assetPath: iconPath,
                width: 18,
                height: 18,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF475569),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AnimatedBackground extends StatefulWidget {
  const AnimatedBackground({super.key});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<_Particle> _particles = [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    final random = Random();
    for (int i = 0; i < 35; i++) {
      _particles.add(
        _Particle(
          x: random.nextDouble(),
          y: random.nextDouble(),
          size: random.nextDouble() * 5 + 1.5,
          speed: random.nextDouble() * 0.3 + 0.1,
          opacity: random.nextDouble() * 0.25 + 0.05,
          dx: (random.nextDouble() - 0.5) * 0.3,
          dy: (random.nextDouble() - 0.5) * 0.3,
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        for (var p in _particles) {
          p.x += p.dx * 0.001;
          p.y += p.dy * 0.001;
          if (p.x < 0) p.x = 1;
          if (p.x > 1) p.x = 0;
          if (p.y < 0) p.y = 1;
          if (p.y > 1) p.y = 0;
        }

        return CustomPaint(
          painter: _BackgroundPainter(_particles),
          size: Size.infinite,
        );
      },
    );
  }
}

class _Particle {
  double x, y, size, speed, opacity, dx, dy;
  _Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.opacity,
    required this.dx,
    required this.dy,
  });
}

class _BackgroundPainter extends CustomPainter {
  final List<_Particle> particles;
  _BackgroundPainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (var p in particles) {
      paint.color = const Color(0xFF2563EB).withOpacity(p.opacity);
      canvas.drawCircle(
        Offset(p.x * size.width, p.y * size.height),
        p.size,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC).withOpacity(0.6),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0).withOpacity(0.3)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 500;
          return Wrap(
            spacing: isMobile ? 16 : 32,
            runSpacing: 10,
            alignment: WrapAlignment.spaceEvenly,
            children: const [
              StatItem(
                icon: Icons.code_rounded,
                value: '8+',
                label: 'Projects',
              ),
              StatItem(
                icon: Icons.work_rounded,
                value: '1',
                label: 'Internship',
              ),
              StatItem(
                icon: Icons.school_rounded,
                value: 'BS AI',
                label: 'Education',
              ),
              StatItem(
                icon: Icons.rocket_launch_rounded,
                value: '6',
                label: 'Tech Stack',
              ),
            ],
          );
        },
      ),
    );
  }
}

class StatItem extends StatefulWidget {
  final IconData icon;
  final String value;
  final String label;
  const StatItem({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  State<StatItem> createState() => _StatItemState();
}

class _StatItemState extends State<StatItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));
    _opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Opacity(
            opacity: _opacityAnimation.value,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2563EB).withOpacity(0.08),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    widget.icon,
                    size: 20,
                    color: const Color(0xFF2563EB),
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.value,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 20,
                        color: Color(0xFF0A1628),
                      ),
                    ),
                    Text(
                      widget.label,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF64748B),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final String subtitle;

  const SectionHeader({
    super.key,
    required this.title,
    required this.icon,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF2563EB).withOpacity(0.08),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: const Color(0xFF2563EB), size: 22),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0A1628),
                letterSpacing: -0.01,
              ),
            ),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF64748B),
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ========== PROJECT GRID - DECREASED CONTAINER SIZE ==========
class ProjectGrid extends StatelessWidget {
  const ProjectGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      const Project(
        title: 'Missing Children Detection',
        description: 'Facial recognition using YOLOv8 & DeepFace',
        tech: ['YOLOv8', 'DeepFace', 'FaceNet'],
        icon: Icons.face_rounded,
        imagePath: 'assets/images/project1.png',
        codeLink: 'https://github.com/saadmasood/missing-children-detection',
        accentColor: Color(0xFF2563EB),
      ),
      const Project(
        title: 'Car Counting System',
        description: 'Real-time vehicle counting using YOLOv8',
        tech: ['YOLOv8', 'OpenCV', 'Python'],
        icon: Icons.directions_car_rounded,
        imagePath: 'assets/images/project2.png',
        codeLink: 'https://github.com/saadmasood/car-counting-system',
        accentColor: Color(0xFF7C3AED),
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth < 600 ? 1 : 2;
        return GridView.count(
          crossAxisCount: crossAxisCount,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 2.4,
          children: projects.map((p) => ProjectCard(project: p)).toList(),
        );
      },
    );
  }
}

class Project {
  final String title;
  final String description;
  final List<String> tech;
  final IconData icon;
  final String imagePath;
  final String codeLink;
  final Color accentColor;

  const Project({
    required this.title,
    required this.description,
    required this.tech,
    required this.icon,
    required this.imagePath,
    required this.codeLink,
    required this.accentColor,
  });
}

class ProjectCard extends StatefulWidget {
  final Project project;
  const ProjectCard({super.key, required this.project});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.03,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() => _isHovered = true);
        _controller.forward();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _controller.reverse();
      },
      child: GestureDetector(
        onTap: () => _launchUrl(widget.project.codeLink),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: _isHovered
                        ? const Color(0xFF2563EB).withOpacity(0.3)
                        : const Color(0xFFE2E8F0).withOpacity(0.2),
                  ),
                  boxShadow: _isHovered
                      ? [
                          BoxShadow(
                            color: const Color(0xFF2563EB).withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                            spreadRadius: -4,
                          ),
                        ]
                      : [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.02),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                            spreadRadius: -4,
                          ),
                        ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Project Image - Smaller size
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: PortfolioImage(
                        assetPath: widget.project.imagePath,
                        height: 50,
                        width: 70,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Content - Right side
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  color: widget.project.accentColor.withOpacity(
                                    0.08,
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Icon(
                                  widget.project.icon,
                                  size: 10,
                                  color: widget.project.accentColor,
                                ),
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 1,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFF2563EB,
                                  ).withOpacity(0.06),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text(
                                  'View Code',
                                  style: TextStyle(
                                    fontSize: 6,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF2563EB),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.project.title,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF0A1628),
                              height: 1.0,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            widget.project.description,
                            style: const TextStyle(
                              fontSize: 8,
                              color: Color(0xFF64748B),
                              height: 1.1,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 3),
                          Wrap(
                            spacing: 2,
                            runSpacing: 2,
                            children: widget.project.tech
                                .map(
                                  (t) => Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 3,
                                      vertical: 1,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF1F5F9),
                                      borderRadius: BorderRadius.circular(3),
                                      border: Border.all(
                                        color: const Color(
                                          0xFFE2E8F0,
                                        ).withOpacity(0.2),
                                      ),
                                    ),
                                    child: Text(
                                      t,
                                      style: const TextStyle(
                                        fontSize: 6,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF475569),
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _launchUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (_) {}
  }
}

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC).withOpacity(0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0).withOpacity(0.2)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: PortfolioImage(
                  assetPath: 'assets/images/dione.png',
                  width: 44,
                  height: 44,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'AI/Computer Vision Intern',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0A1628),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Text(
                          'Dione Pakistan',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF475569),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2563EB).withOpacity(0.06),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            'Jun 2024 - Aug 2024',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF2563EB),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: Color(0xFFE2E8F0), thickness: 1),
          const SizedBox(height: 12),
          const _BulletPoint(
            text: 'Developed CV pipelines using YOLOv8 & OpenCV',
          ),
          const SizedBox(height: 6),
          const _BulletPoint(text: 'Model training and performance evaluation'),
          const SizedBox(height: 6),
          const _BulletPoint(
            text: 'Integrated AI modules into production apps',
          ),
        ],
      ),
    );
  }
}

class _BulletPoint extends StatelessWidget {
  final String text;
  const _BulletPoint({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 5),
          width: 5,
          height: 5,
          decoration: BoxDecoration(
            color: const Color(0xFF2563EB),
            borderRadius: BorderRadius.circular(2.5),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF475569),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final skillCategories = [
      SkillCategory(
        title: 'AI / ML',
        icon: Icons.psychology_rounded,
        skills: ['YOLOv8', 'TensorFlow', 'DeepFace', 'OpenCV'],
      ),
      SkillCategory(
        title: 'Languages',
        icon: Icons.code_rounded,
        skills: ['Python', 'SQL', 'Dart'],
      ),
      SkillCategory(
        title: 'Tools',
        icon: Icons.build_rounded,
        skills: ['Flutter', 'PyCharm', 'VS Code'],
      ),
      SkillCategory(
        title: 'Core Skills',
        icon: Icons.star_rounded,
        skills: ['Model Training', 'Annotation', 'Integration'],
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth < 600
            ? 1
            : constraints.maxWidth < 900
            ? 2
            : 4;
        return GridView.count(
          crossAxisCount: crossAxisCount,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 2.8,
          children: skillCategories
              .map((category) => _SkillCard(category: category))
              .toList(),
        );
      },
    );
  }
}

class SkillCategory {
  final String title;
  final IconData icon;
  final List<String> skills;

  const SkillCategory({
    required this.title,
    required this.icon,
    required this.skills,
  });
}

class _SkillCard extends StatefulWidget {
  final SkillCategory category;
  const _SkillCard({required this.category});

  @override
  State<_SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<_SkillCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovered = true);
        _controller.forward();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _controller.reverse();
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _isHovered
                  ? const Color(0xFF2563EB).withOpacity(0.04)
                  : const Color(0xFFF8FAFC).withOpacity(0.5),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _isHovered
                    ? const Color(0xFF2563EB).withOpacity(0.2)
                    : const Color(0xFFE2E8F0).withOpacity(0.2),
              ),
              boxShadow: _isHovered
                  ? [
                      BoxShadow(
                        color: const Color(0xFF2563EB).withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2563EB).withOpacity(0.06),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(
                        widget.category.icon,
                        size: 14,
                        color: const Color(0xFF2563EB),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      widget.category.title,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF0A1628),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: widget.category.skills
                      .map(
                        (skill) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: _isHovered
                                ? const Color(0xFF2563EB).withOpacity(0.06)
                                : Colors.white.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: const Color(0xFFE2E8F0).withOpacity(0.2),
                            ),
                          ),
                          child: Text(
                            skill,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF475569),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ========== CONTACT SECTION ==========
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFF0A1628), const Color(0xFF1E3A5F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0A1628).withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 6),
            spreadRadius: -6,
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 500;
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isMobile) ...[
                const _ContactText(),
                const SizedBox(height: 6),
                const _ContactButtons(),
              ] else ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [_ContactText(), _ContactButtons()],
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _ContactText extends StatelessWidget {
  const _ContactText();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ready to build something amazing?',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 11,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 1),
        Text(
          'Available for AI/Computer Vision projects',
          style: TextStyle(fontSize: 8, color: Colors.white.withOpacity(0.7)),
        ),
      ],
    );
  }
}

class _ContactButtons extends StatelessWidget {
  const _ContactButtons();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 2,
      runSpacing: 2,
      alignment: WrapAlignment.end,
      children: [
        _ContactButton(
          label: 'Email',
          icon: Icons.email_rounded,
          color: Colors.white,
          bgColor: Colors.white.withOpacity(0.1),
          onTap: () => _launchUrl('mailto:saadmasoodrajag@gmail.com'),
        ),
        _ContactButton(
          label: 'WhatsApp',
          icon: Icons.chat_rounded,
          color: const Color(0xFF25D366),
          bgColor: const Color(0xFF25D366).withOpacity(0.15),
          onTap: () => _launchUrl('https://wa.me/923009854073'),
        ),
        _ContactButton(
          label: 'GitHub',
          icon: Icons.code_rounded,
          color: Colors.white,
          bgColor: Colors.white.withOpacity(0.1),
          onTap: () => _launchUrl('https://github.com/saadmasood'),
        ),
        _ContactButton(
          label: 'LinkedIn',
          icon: Icons.work_rounded,
          color: const Color(0xFF0A66C2),
          bgColor: const Color(0xFF0A66C2).withOpacity(0.15),
          onTap: () => _launchUrl('https://linkedin.com/in/saadmasood'),
        ),
      ],
    );
  }

  void _launchUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (_) {}
  }
}

class _ContactButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final Color color;
  final Color bgColor;
  final VoidCallback onTap;

  const _ContactButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.bgColor,
    required this.onTap,
  });

  @override
  State<_ContactButton> createState() => _ContactButtonState();
}

class _ContactButtonState extends State<_ContactButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() => _isHovered = true);
        _controller.forward();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _controller.reverse();
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.scale(
              scale: 1.0 + (_controller.value * 0.05),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  color: _isHovered
                      ? widget.color.withOpacity(0.2)
                      : widget.bgColor,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(
                    color: _isHovered
                        ? widget.color.withOpacity(0.3)
                        : widget.color.withOpacity(0.15),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(widget.icon, size: 7, color: widget.color),
                    const SizedBox(width: 1),
                    Text(
                      widget.label,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 7,
                        color: widget.color,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ========== FOOTER SECTION ==========
class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(color: Color(0xFFE2E8F0), thickness: 0.5),
          const SizedBox(height: 41),
          Text(
            '© 2024 Saad Masood · AI Engineer & Computer Vision Specialist',
            style: TextStyle(
              fontSize: 10,
              color: const Color(0xFF94A3B8),
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Built with Flutter · Open to opportunities',
            style: TextStyle(
              fontSize: 9,
              color: const Color(0xFFCBD5E1),
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 3),
        ],
      ),
    );
  }
}

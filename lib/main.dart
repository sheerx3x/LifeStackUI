import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: Colors.black,
    systemNavigationBarIconBrightness: Brightness.light,
  ));
  runApp(const ProtocolApp());
}

class AppColors {
  static const Color background = Color(0xFF010101);
  static const Color accentRed = Color(0xFFFF2D55);
  static const Color accentAmber = Color(0xFFFF9F0A);
  static const Color accentBlue = Color(0xFF0A84FF);
  static const Color accentWhite = Color(0xFFFFFFFF);
  
  static const Color glassBorder = Color(0x1AFFFFFF);
  static const Color glassSurface = Color(0x08FFFFFF);
}

class ProtocolApp extends StatelessWidget {
  const ProtocolApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Protocol 30',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        brightness: Brightness.dark,
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      ),
      home: const ProtocolScreen(),
    );
  }
}

class ProtocolScreen extends StatefulWidget {
  const ProtocolScreen({super.key});

  @override
  State<ProtocolScreen> createState() => _ProtocolScreenState();
}

class _ProtocolScreenState extends State<ProtocolScreen> {
  final List<bool> _toggles = [true, false, false];

  int get _currentPercentage {
    int activeCount = _toggles.where((t) => t).length;
    return 25 + (activeCount * 25);
  }

  Color get _currentColor {
    final pct = _currentPercentage;
    if (pct <= 25) return AppColors.accentRed;
    if (pct <= 50) return AppColors.accentAmber;
    if (pct <= 75) return AppColors.accentBlue;
    return AppColors.accentWhite;
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 25.0, end: _currentPercentage.toDouble()),
      duration: 800.ms,
      curve: Curves.easeOutQuart,
      builder: (context, animatedValue, child) {
        final animatedColor = Color.lerp(
          AppColors.accentRed, 
          _currentColor, 
          (_currentPercentage - 25) / 75.0
        ) ?? AppColors.accentRed;

        return Scaffold(
          body: Stack(
            children: [
              // 1. Organic Glow Background
              _buildAtmosphere(animatedColor),

              // 2. Vertical Accent Line
              Positioned(
                top: 0,
                bottom: 0,
                right: 0,
                child: Container(
                  width: 1,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white.withValues(alpha: 0.0),
                        Colors.white.withValues(alpha: 0.08),
                        Colors.white.withValues(alpha: 0.0),
                      ],
                    ),
                  ),
                ),
              ),

              // 3. Vertical Meta-Info
              Positioned(
                top: MediaQuery.of(context).size.height * 0.25,
                right: 12,
                child: RotatedBox(
                  quarterTurns: 1,
                  child: Text(
                    "CORE SYSTEM v1.0.4  //  MMXXIV",
                    style: GoogleFonts.spaceMono(
                      fontSize: 8,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 6.0,
                      color: Colors.white.withValues(alpha: 0.15),
                    ),
                  ),
                ),
              ),

              // 4. Content Mesh
              SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(animatedColor),
                    Expanded(
                      child: ListView(
                        padding: EdgeInsets.zero,
                        physics: const BouncingScrollPhysics(),
                        children: [
                          _buildHeroSection(animatedValue.toInt(), animatedColor),
                          const SizedBox(height: 48),
                          _buildProtocolList(animatedColor),
                        ],
                      ),
                    ),
                    _buildInitiateButton(animatedColor),
                    _buildHomeIndicator(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAtmosphere(Color color) {
    return Stack(
      children: [
        Positioned(
          top: -150,
          left: -150,
          child: Container(
            width: 500,
            height: 500,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.12),
            ),
          ),
        ).animate(target: 1).blur(begin: const Offset(80, 80), end: const Offset(100, 100)),
        Positioned(
          bottom: 100,
          right: -100,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.02),
            ),
          ),
        ).animate().blur(begin: const Offset(60, 60), end: const Offset(80, 80)),
      ],
    );
  }

  Widget _buildHeader(Color accentColor) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32.0, 32.0, 32.0, 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Animate(
            effects: const [FadeEffect(duration: Duration(milliseconds: 600)), MoveEffect(begin: Offset(-10, 0))],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "LIFESTACK / PROTOCOL 30",
                  style: GoogleFonts.outfit(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 4.0,
                    color: accentColor,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  height: 2,
                  width: 24,
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(2),
                  ),
                )
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.blur_on_rounded, color: Colors.white60, size: 28),
          ).animate().fadeIn(delay: 400.ms),
        ],
      ),
    );
  }

  Widget _buildHeroSection(int displayValue, Color accentColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 40),
          Animate(
            effects: [FadeEffect(duration: 800.ms), MoveEffect(begin: const Offset(0, 20))],
            child: Text(
              "PHASE 01",
              style: GoogleFonts.outfit(
                fontSize: 14,
                fontWeight: FontWeight.w300,
                letterSpacing: 2.0,
                color: Colors.white.withValues(alpha: 0.3),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                displayValue.toString(),
                style: GoogleFonts.outfit(
                  fontSize: 140,
                  fontWeight: FontWeight.w700,
                  height: 0.9,
                  letterSpacing: -6.0,
                  color: Colors.white,
                ),
              ).animate(target: displayValue.toDouble() / 100).shimmer(color: accentColor.withValues(alpha: 0.2)),
              const SizedBox(width: 4),
              Text(
                "%",
                style: GoogleFonts.outfit(
                  fontSize: 32,
                  fontWeight: FontWeight.w200,
                  color: Colors.white.withValues(alpha: 0.3),
                ),
              ),
            ],
          ),
          const SizedBox(height: 48),
          Container(
            padding: const EdgeInsets.only(left: 20, top: 4, bottom: 4),
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: accentColor.withValues(alpha: 0.3), width: 1.5),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Synchronization Level",
                  style: GoogleFonts.outfit(
                    fontSize: 22,
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "SYSTEM STATE: ${displayValue == 100 ? 'OPTIMIZED' : 'ALIGNING'}",
                  style: GoogleFonts.spaceMono(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.5,
                    color: accentColor.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.1),
        ],
      ),
    );
  }

  Widget _buildProtocolList(Color accentColor) {
    return Column(
      children: [
        _buildGlassItem(
          index: 0,
          title: "The Iron Wager",
          description: "QUANTUM PHYSICAL EXERTION",
          accentColor: accentColor,
        ),
        _buildGlassItem(
          index: 1,
          title: "The Crucible",
          description: "NEURAL FORTITUDE TEST",
          accentColor: accentColor,
        ),
        _buildGlassItem(
          index: 2,
          title: "The Social Oath",
          description: "EXTERNAL VECTOR VALIDATION",
          accentColor: accentColor,
        ),
      ].animate(interval: 100.ms).fadeIn().slideY(begin: 0.1),
    );
  }

  Widget _buildGlassItem({
    required int index, 
    required String title, 
    required String description,
    required Color accentColor,
  }) {
    bool isOn = _toggles[index];

    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        setState(() {
          _toggles[index] = !_toggles[index];
        });
      },
      child: AnimatedContainer(
        duration: 400.ms,
        curve: Curves.easeOutCubic,
        margin: const EdgeInsets.only(bottom: 1),
        padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 28.0),
        decoration: BoxDecoration(
          color: isOn ? accentColor.withValues(alpha: 0.04) : Colors.transparent,
          border: Border(
            left: BorderSide(color: isOn ? accentColor : Colors.white10, width: 2),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                    color: isOn ? Colors.white : Colors.white70,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: GoogleFonts.spaceMono(
                    fontSize: 9,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 2.0,
                    color: Colors.white24,
                  ),
                )
              ],
            ),
            _buildCustomSwitch(isOn, accentColor),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomSwitch(bool isOn, Color color) {
    return Container(
      width: 44,
      height: 24,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isOn ? color.withValues(alpha: 0.5) : Colors.white10),
        color: isOn ? color.withValues(alpha: 0.12) : Colors.white.withValues(alpha: 0.03),
      ),
      child: AnimatedAlign(
        duration: 300.ms,
        curve: Curves.easeOutBack,
        alignment: isOn ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isOn ? color : Colors.white24,
            boxShadow: isOn ? [BoxShadow(color: color.withValues(alpha: 0.4), blurRadius: 8)] : null,
          ),
        ),
      ),
    );
  }

  Widget _buildInitiateButton(Color accentColor) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: InkWell(
        onTap: () => HapticFeedback.heavyImpact(),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Container(
          width: double.infinity,
          height: 64,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              )
            ],
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "INITIATE SEQUENCE",
                  style: GoogleFonts.outfit(
                    color: Colors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 4.0,
                  ),
                ),
                const SizedBox(width: 12),
                const Icon(Icons.arrow_forward_ios_rounded, color: Colors.black, size: 14),
              ],
            ),
          ),
        ).animate(onPlay: (controller) => controller.repeat(reverse: true))
         .shimmer(delay: 2.seconds, duration: 1.5.seconds, color: Colors.black12),
      ),
    );
  }

  Widget _buildHomeIndicator() {
    return Center(
      child: Container(
        margin: const EdgeInsets.only(bottom: 12.0),
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
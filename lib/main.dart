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

  // Base is 25%. Wager adds 35%, Pack adds 20%, Oath adds 11%.
  int get _currentPercentage {
    int total = 25;
    if (_toggles[0]) total += 35; // The Iron Wager
    if (_toggles[1]) total += 20; // The Vanguard Pack
    if (_toggles[2]) total += 11; // The Social Oath
    return total;
  }

  Color get _currentColor {
    final pct = _currentPercentage;
    if (pct <= 35) return AppColors.accentRed;
    if (pct <= 60) return AppColors.accentAmber;
    if (pct <= 85) return AppColors.accentBlue;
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
              "ESTIMATED SUCCESS RATE",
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
                  "Success Alignment",
                  style: GoogleFonts.outfit(
                    fontSize: 22,
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "SYSTEM STATE: ${displayValue >= 90 ? 'OPTIMIZED' : 'ALIGNING'}",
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
          description: "FINANCIAL STAKE COMMITMENT (+35%)",
          accentColor: accentColor,
        ),
        _buildGlassItem(
          index: 1,
          title: "The Vanguard Pack",
          description: "SOCIAL ACCOUNTABILITY METRICS (+20%)",
          accentColor: accentColor,
        ),
        _buildGlassItem(
          index: 2,
          title: "The Social Oath",
          description: "PUBLIC OBSERVATION GALLERY (+11%)",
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
        if (index == 0) {
          _showWagerModal();
        } else if (index == 1) {
          _showPackModal(); 
        } else if (index == 2) {
          _showOathModal();
        }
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
            right: BorderSide(color: Colors.transparent, width: 2), // Keeps spacing consistent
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
                    color: isOn ? accentColor : Colors.white24,
                  ),
                )
              ],
            ),
            // Lock or Active Icon
            Icon(
              isOn ? Icons.check_circle_outline_rounded : Icons.lock_outline_rounded,
              color: isOn ? accentColor : Colors.white24,
              size: 20,
            ),
          ],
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

  // ==========================================
  // MODALS / SUB-SCREENS
  // ==========================================

  void _showWagerModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return const IronWagerModal();
      },
    ).then((confirmed) {
      if (confirmed == true) {
        setState(() {
          _toggles[0] = true;
        });
      }
    });
  }
  void _showPackModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return const VanguardPackModal();
      },
    ).then((confirmed) {
      if (confirmed == true) {
        setState(() {
          _toggles[1] = true;
        });
      }
    });
  }

  void _showOathModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return const SocialOathModal();
      },
    ).then((confirmed) {
      if (confirmed == true) {
        setState(() {
          _toggles[2] = true;
        });
      }
    });
  }
}

// ---------------------------------------------------------
// THE IRON WAGER MODAL (Premium Financial Stake UI)
// ---------------------------------------------------------

class IronWagerModal extends StatefulWidget {
  const IronWagerModal({super.key});

  @override
  State<IronWagerModal> createState() => _IronWagerModalState();
}

class _IronWagerModalState extends State<IronWagerModal> {
  double _stakeAmount = 100.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85, // Fill 85% of screen
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
        border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.1), width: 1)),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
        child: Stack(
          children: [
            // Background Glow Effect
            Positioned(
              top: -100,
              left: 0,
              right: 0,
              child: Container(
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.accentRed.withValues(alpha: 0.15),
                ),
              ).animate().blurXY(end: 60.0),
            ),
            
            Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    "THE IRON WAGER",
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 4.0,
                      color: AppColors.accentRed,
                    ),
                  ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.2),
                  const SizedBox(height: 12),
                  Text(
                    "Set Your Stake.",
                    style: GoogleFonts.outfit(
                      fontSize: 42,
                      fontWeight: FontWeight.w300,
                      height: 1.1,
                      color: Colors.white,
                    ),
                  ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
                  const SizedBox(height: 24),
                  Text(
                    "Anti-charity financial commitment. Funds are only retrieved upon 100% protocol completion. Failure distributes funds to an inversely aligned cause.",
                    style: GoogleFonts.spaceMono(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      height: 1.5,
                      color: Colors.white60,
                    ),
                  ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
                  const Spacer(),
                  
                  // Interactive Stake Selector
                  Center(
                    child: Column(
                      children: [
                        Text(
                          "\$${_stakeAmount.toInt()}",
                          style: GoogleFonts.outfit(
                            fontSize: 80,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -2.0,
                            color: Colors.white,
                            shadows: [
                              Shadow(color: AppColors.accentRed.withValues(alpha: 0.4), blurRadius: 30)
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            activeTrackColor: AppColors.accentRed,
                            inactiveTrackColor: Colors.white10,
                            thumbColor: Colors.white,
                            overlayColor: AppColors.accentRed.withValues(alpha: 0.2),
                            trackHeight: 2.0,
                            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10.0),
                            overlayShape: const RoundSliderOverlayShape(overlayRadius: 20.0),
                          ),
                          child: Slider(
                            value: _stakeAmount,
                            min: 10.0,
                            max: 1000.0,
                            divisions: 99,
                            onChanged: (value) {
                              HapticFeedback.selectionClick();
                              setState(() {
                                _stakeAmount = value;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 500.ms).scale(begin: const Offset(0.9, 0.9)),
                  
                  const Spacer(),
                  // Confirm Button
                  GestureDetector(
                    onTap: () {
                      HapticFeedback.heavyImpact();
                      Navigator.pop(context, true); // Return true to unlock the card
                    },
                    child: Container(
                      width: double.infinity,
                      height: 64,
                      decoration: BoxDecoration(
                        color: AppColors.accentRed.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: AppColors.accentRed.withValues(alpha: 0.5), width: 1.5),
                      ),
                      child: Center(
                        child: Text(
                          "PLEDGE \$${_stakeAmount.toInt()}",
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 3.0,
                          ),
                        ),
                      ),
                    ),
                  ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------
// THE VANGUARD PACK MODAL (Social Accountability)
// ---------------------------------------------------------

class VanguardPackModal extends StatefulWidget {
  const VanguardPackModal({super.key});

  @override
  State<VanguardPackModal> createState() => _VanguardPackModalState();
}

class _VanguardPackModalState extends State<VanguardPackModal> {
  final List<Map<String, dynamic>> _contacts = [
    {"name": "Elias Thorne", "selected": false},
    {"name": "Sarah Jenkins", "selected": false},
    {"name": "Marcus V.", "selected": false},
  ];

  @override
  Widget build(BuildContext context) {
    int selectedCount = _contacts.where((c) => c["selected"] as bool).length;

    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
        border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.1), width: 1)),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -100,
            right: 0,
            child: Container(
              height: 300,
              width: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accentAmber.withValues(alpha: 0.1),
              ),
            ).animate().blurXY(end: 60.0),
          ),
          Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  "THE VANGUARD PACK",
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 4.0,
                    color: AppColors.accentAmber,
                  ),
                ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.1),
                const SizedBox(height: 12),
                Text(
                  "Assemble Your Circle.",
                  style: GoogleFonts.outfit(
                    fontSize: 42,
                    fontWeight: FontWeight.w300,
                    height: 1.1,
                    color: Colors.white,
                  ),
                ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.1),
                const SizedBox(height: 24),
                Text(
                  "Direct social accountability. Selected contacts will be notified of your commitment and will track your adherence.",
                  style: GoogleFonts.spaceMono(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                    color: Colors.white60,
                  ),
                ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.1),
                const SizedBox(height: 40),
                
                // Contacts List
                Expanded(
                  child: ListView.builder(
                    itemCount: _contacts.length,
                    itemBuilder: (context, index) {
                      final contact = _contacts[index];
                      final isSelected = contact["selected"] as bool;
                      return GestureDetector(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          setState(() {
                            _contacts[index]["selected"] = !isSelected;
                          });
                        },
                        child: AnimatedContainer(
                          duration: 300.ms,
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.accentAmber.withValues(alpha: 0.1) : Colors.white.withValues(alpha: 0.03),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected ? AppColors.accentAmber.withValues(alpha: 0.5) : Colors.white10,
                            ),
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: isSelected ? AppColors.accentAmber : Colors.white10,
                                child: Text(
                                  contact["name"].substring(0, 1),
                                  style: TextStyle(color: isSelected ? Colors.black : Colors.white),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Text(
                                contact["name"],
                                style: GoogleFonts.outfit(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                              const Spacer(),
                              Icon(
                                isSelected ? Icons.check_circle : Icons.circle_outlined,
                                color: isSelected ? AppColors.accentAmber : Colors.white24,
                              )
                            ],
                          ),
                        ),
                      ).animate().fadeIn(delay: (400 + (index * 100)).ms).slideY(begin: 0.2);
                    },
                  ),
                ),
                
                // Invite Link Button
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.02),
                    border: Border.all(color: Colors.white10),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.link, color: Colors.white54, size: 18),
                      const SizedBox(width: 12),
                      Text(
                        "COPY INVITE LINK",
                        style: GoogleFonts.spaceMono(
                          fontSize: 11,
                          letterSpacing: 2.0,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 700.ms),
                const SizedBox(height: 24),
                
                // Confirm Button
                GestureDetector(
                  onTap: () {
                    HapticFeedback.heavyImpact();
                    Navigator.pop(context, true); // Unlock card
                  },
                  child: Container(
                    width: double.infinity,
                    height: 64,
                    decoration: BoxDecoration(
                      color: selectedCount > 0 ? AppColors.accentAmber.withValues(alpha: 0.15) : Colors.white10,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: selectedCount > 0 ? AppColors.accentAmber.withValues(alpha: 0.6) : Colors.transparent, 
                        width: 1.5
                      ),
                    ),
                    child: Center(
                      child: Text(
                        selectedCount > 0 ? "SEAL THE PACK ($selectedCount)" : "PROCEED WITHOUT PACK",
                        style: GoogleFonts.outfit(
                          color: selectedCount > 0 ? AppColors.accentAmber : Colors.white54,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 3.0,
                        ),
                      ),
                    ),
                  ),
                ).animate().fadeIn(delay: 800.ms),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------
// THE SOCIAL OATH MODAL (Public Spectator Gallery)
// ---------------------------------------------------------

class SocialOathModal extends StatelessWidget {
  const SocialOathModal({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
        border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.1), width: 1)),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: -100,
            left: -50,
            child: Container(
              height: 400,
              width: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accentBlue.withValues(alpha: 0.15),
              ),
            ).animate().blurXY(end: 80.0),
          ),
          Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  "THE SOCIAL OATH",
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 4.0,
                    color: AppColors.accentBlue,
                  ),
                ).animate().fadeIn(delay: 100.ms),
                const SizedBox(height: 12),
                Text(
                  "Enter The Gallery.",
                  style: GoogleFonts.outfit(
                    fontSize: 42,
                    fontWeight: FontWeight.w300,
                    height: 1.1,
                    color: Colors.white,
                  ),
                ).animate().fadeIn(delay: 200.ms),
                const SizedBox(height: 24),
                Text(
                  "Generate a public viewing gallery. Anyone with the link can monitor your progress in real-time. Public perception is the ultimate anchor.",
                  style: GoogleFonts.spaceMono(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                    color: Colors.white60,
                  ),
                ).animate().fadeIn(delay: 300.ms),
                
                const Spacer(),
                
                // Link Generation Visual
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.accentBlue.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColors.accentBlue.withValues(alpha: 0.2)),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.remove_red_eye_outlined, color: AppColors.accentBlue, size: 48),
                        const SizedBox(height: 16),
                        Text(
                          "lifestack.app/oath/ry7-x9k",
                          style: GoogleFonts.spaceMono(
                            fontSize: 14,
                            color: Colors.white,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ],
                    ),
                  ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                   .shimmer(duration: 3.seconds, color: AppColors.accentBlue.withValues(alpha: 0.2)),
                ),
                
                const Spacer(),
                
                // Share Buttons
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 56,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white10),
                        ),
                        child: const Center(child: Icon(Icons.share, color: Colors.white70)),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 3,
                      child: GestureDetector(
                        onTap: () {
                          HapticFeedback.heavyImpact();
                          Navigator.pop(context, true);
                        },
                        child: Container(
                          height: 56,
                          decoration: BoxDecoration(
                            color: AppColors.accentBlue,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.accentBlue.withValues(alpha: 0.4),
                                blurRadius: 16,
                                offset: const Offset(0, 4),
                              )
                            ]
                          ),
                          child: Center(
                            child: Text(
                              "INITIATE OATH",
                              style: GoogleFonts.outfit(
                                color: Colors.black,
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 2.0,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
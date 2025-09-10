
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math' as math;
import 'dart:convert';
// Level Game Pages (Assumed to exist in the project)
import 'level_one_game.dart';
import 'level_two.dart';
import 'level_three.dart';
import 'level_four.dart';
import 'level_five.dart';
import 'level_six.dart';
import 'level_seven.dart';
import 'level_eight.dart';
import 'level_nine.dart';
import 'level_ten.dart';
import 'level_eleven.dart';
import 'level_twelve.dart';
import 'level_thirteen.dart';
import 'level_fourteen.dart';
import 'level_fifteen.dart';
import 'level_sixteen.dart';

// ============================================================================
// PAINTERS AND ANIMATION WIDGETS
// ============================================================================

// Custom painter for cartoon background with clouds, sun, and rainbow
class CartoonBackgroundPainter extends CustomPainter {
  final double animation;

  CartoonBackgroundPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    _drawClouds(canvas, size);
    _drawSun(canvas, size);
    _drawRainbow(canvas, size);
    _drawStars(canvas, size);
  }

  void _drawClouds(Canvas canvas, Size size) {
    final cloudPaint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..style = PaintingStyle.fill;

    final clouds = [
      {'x': size.width * 0.15, 'y': size.height * 0.2, 'size': 40.0},
      {'x': size.width * 0.7, 'y': size.height * 0.15, 'size': 35.0},
      {'x': size.width * 0.85, 'y': size.height * 0.8, 'size': 30.0},
      {'x': size.width * 0.1, 'y': size.height * 0.85, 'size': 25.0},
    ];

    for (int i = 0; i < clouds.length; i++) {
      final cloud = clouds[i];
      double offsetY = math.sin(animation * 0.5 + i) * 8;
      double x = cloud['x']! as double;
      double y = (cloud['y']! as double) + offsetY;
      double size = cloud['size']! as double;

      for (int j = 0; j < 5; j++) {
        double circleX = x + (j - 2) * size * 0.3;
        double circleY = y + (j % 2 == 0 ? 0 : -size * 0.2);
        double circleSize = size * (0.8 + (j == 2 ? 0.4 : 0.0));
        canvas.drawCircle(Offset(circleX, circleY), circleSize, cloudPaint);
      }
    }
  }

  void _drawSun(Canvas canvas, Size size) {
    double sunX = size.width * 0.9;
    double sunY = size.height * 0.1;
    double rotation = animation * 0.3;

    final rayPaint = Paint()
      ..color = Colors.yellow.shade400
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < 12; i++) {
      double angle = (i * math.pi / 6) + rotation;
      double startRadius = 25;
      double endRadius = 40;

      Offset start = Offset(
        sunX + startRadius * math.cos(angle),
        sunY + startRadius * math.sin(angle),
      );
      Offset end = Offset(
        sunX + endRadius * math.cos(angle),
        sunY + endRadius * math.sin(angle),
      );

      canvas.drawLine(start, end, rayPaint);
    }

    final sunPaint = Paint()
      ..shader = RadialGradient(
        colors: [Colors.yellow.shade200, Colors.orange.shade300],
      ).createShader(Rect.fromCircle(center: Offset(sunX, sunY), radius: 25));

    canvas.drawCircle(Offset(sunX, sunY), 25, sunPaint);

    final facePaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(sunX - 8, sunY - 5), 3, facePaint);
    canvas.drawCircle(Offset(sunX + 8, sunY - 5), 3, facePaint);

    final smilePaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    canvas.drawArc(
      Rect.fromCenter(center: Offset(sunX, sunY + 5), width: 20, height: 15),
      0,
      math.pi,
      false,
      smilePaint,
    );
  }

  void _drawRainbow(Canvas canvas, Size size) {
    double centerX = size.width * 0.5;
    double centerY = size.height * 0.3;

    final rainbowColors = [
      Colors.red.withOpacity(0.6),
      Colors.orange.withOpacity(0.6),
      Colors.yellow.withOpacity(0.6),
      Colors.green.withOpacity(0.6),
      Colors.blue.withOpacity(0.6),
      Colors.indigo.withOpacity(0.6),
      Colors.purple.withOpacity(0.6),
    ];

    for (int i = 0; i < rainbowColors.length; i++) {
      final paint = Paint()
        ..color = rainbowColors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6;

      canvas.drawArc(
        Rect.fromCenter(
          center: Offset(centerX, centerY),
          width: 120 + i * 12,
          height: 120 + i * 12,
        ),
        math.pi * 0.2,
        math.pi * 0.6,
        false,
        paint,
      );
    }
  }

  void _drawStars(Canvas canvas, Size size) {
    final starPositions = [
      {'x': size.width * 0.2, 'y': size.height * 0.25},
      {'x': size.width * 0.8, 'y': size.height * 0.35},
      {'x': size.width * 0.15, 'y': size.height * 0.7},
      {'x': size.width * 0.9, 'y': size.height * 0.6},
    ];

    for (int i = 0; i < starPositions.length; i++) {
      double twinkle = math.sin(animation * 2 + i) * 0.3 + 0.7;
      double x = starPositions[i]['x']! as double;
      double y = starPositions[i]['y']! as double;

      _drawStar(canvas, Offset(x, y), 8 * twinkle,
          Colors.yellow.withOpacity(twinkle));
    }
  }

  void _drawStar(Canvas canvas, Offset center, double size, Color color) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    Path starPath = Path();
    for (int i = 0; i < 10; i++) {
      double angle = (i * math.pi / 5) - math.pi / 2;
      double radius = (i % 2 == 0) ? size : size * 0.5;
      double x = center.dx + radius * math.cos(angle);
      double y = center.dy + radius * math.sin(angle);

      if (i == 0) {
        starPath.moveTo(x, y);
      } else {
        starPath.lineTo(x, y);
      }
    }
    starPath.close();
    canvas.drawPath(starPath, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class CartoonChainPainter extends CustomPainter {
  final List<bool> unlockedLevels;
  final double animation;
  final List<Offset> levelPositions;

  CartoonChainPainter({
    required this.unlockedLevels,
    required this.animation,
    required this.levelPositions,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (int i = 0; i < levelPositions.length - 1; i++) {
      bool isUnlocked = unlockedLevels[i] && unlockedLevels[i + 1];
      _drawCartoonChain(
          canvas, levelPositions[i], levelPositions[i + 1], isUnlocked);
    }
  }

  void _drawCartoonChain(
      Canvas canvas, Offset start, Offset end, bool isUnlocked) {
    double distance = (end - start).distance;
    int numLinks = (distance / 25).round().clamp(1, 10);

    final chainPaint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < numLinks; i++) {
      double t = (i + 0.5) / numLinks;
      Offset linkPos = Offset.lerp(start, end, t)!;

      double curve = math.sin(t * math.pi) * 15;
      linkPos = Offset(linkPos.dx, linkPos.dy + curve);

      if (isUnlocked) {
        chainPaint.color = Colors.amber.shade400;

        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: linkPos, width: 12, height: 18),
            const Radius.circular(6),
          ),
          chainPaint,
        );

        chainPaint.color = Colors.yellow.shade200;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: linkPos, width: 8, height: 14),
            const Radius.circular(4),
          ),
          chainPaint,
        );

        if (i % 2 == 0) {
          double sparkleOffset = math.sin(animation * 3 + i) * 3;
          _drawSparkle(canvas, Offset(linkPos.dx + sparkleOffset, linkPos.dy));
        }
      } else {
        chainPaint.color = Colors.grey.shade400;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: linkPos, width: 10, height: 16),
            const Radius.circular(5),
          ),
          chainPaint,
        );
      }
    }
  }

  void _drawSparkle(Canvas canvas, Offset center) {
    final sparklePaint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..style = PaintingStyle.fill;

    Path sparklePath = Path();
    for (int i = 0; i < 4; i++) {
      double angle = i * math.pi / 2;
      double radius = 4;
      double x = center.dx + radius * math.cos(angle);
      double y = center.dy + radius * math.sin(angle);

      if (i == 0) {
        sparklePath.moveTo(x, y);
      } else {
        sparklePath.lineTo(center.dx, center.dy);
        sparklePath.lineTo(x, y);
      }
    }
    sparklePath.close();
    canvas.drawPath(sparklePath, sparklePaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

// ============================================================================
// DATA MODELS AND ENUMS
// ============================================================================
enum StarRating { zero, one, two, three }

enum LevelType {
  basic,
  recognition,
  freeplay,
  timed,
}

enum AccessoryCategory {
  hats,
  glasses,
  clothes,
  pets,
  toys,
  backgrounds,
  effects,
  special
}

class LevelResult {
  final int levelNumber;
  final bool completed;
  final int attempts;
  final int score;
  final int maxScore;
  final int targetCount;
  final int matchedCount;
  final Duration timeSpent;
  final bool isPerfect;
  final Map<String, dynamic> extraMetrics;

  LevelResult({
    required this.levelNumber,
    required this.completed,
    required this.attempts,
    required this.score,
    required this.maxScore,
    required this.targetCount,
    required this.matchedCount,
    required this.timeSpent,
    required this.isPerfect,
    this.extraMetrics = const {},
  });
}

class StarPerformance {
  final StarRating stars;
  final int score;
  final Duration timeSpent;
  final int attempts;
  final bool isPerfect;
  final Map<String, dynamic> extraData;

  StarPerformance({
    required this.stars,
    required this.score,
    required this.timeSpent,
    required this.attempts,
    required this.isPerfect,
    this.extraData = const {},
  });

  Map<String, dynamic> toJson() => {
    'stars': stars.index,
    'score': score,
    'timeSpent': timeSpent.inSeconds,
    'attempts': attempts,
    'isPerfect': isPerfect,
    'extraData': extraData,
  };

  factory StarPerformance.fromJson(Map<String, dynamic> json) =>
      StarPerformance(
        stars: StarRating.values[json['stars'] ?? 0],
        score: json['score'] ?? 0,
        timeSpent: Duration(seconds: json['timeSpent'] ?? 0),
        attempts: json['attempts'] ?? 1,
        isPerfect: json['isPerfect'] ?? false,
        extraData: Map<String, dynamic>.from(json['extraData'] ?? {}),
      );
}

class AccessoryItem {
  final String id;
  final String name;
  final String emoji;
  final AccessoryCategory category;
  final Color color;
  final int unlockLevel;
  final int? starsRequired;
  final bool isPerfectReward;
  final bool isSpecial;
  final String description;

  const AccessoryItem({
    required this.id,
    required this.name,
    required this.emoji,
    required this.category,
    required this.color,
    required this.unlockLevel,
    this.starsRequired,
    this.isPerfectReward = false,
    this.isSpecial = false,
    required this.description,
  });
}

class MascotCharacter {
  final String id;
  final String name;
  final String emoji;
  final Color primaryColor;
  final Color secondaryColor;
  final int unlockLevel;
  final String personality;

  const MascotCharacter({
    required this.id,
    required this.name,
    required this.emoji,
    required this.primaryColor,
    required this.secondaryColor,
    required this.unlockLevel,
    required this.personality,
  });
}

// ============================================================================
// SOUND MANAGER
// ============================================================================
class SoundManager {
  SoundManager._();
  static final SoundManager instance = SoundManager._();

  final AudioPlayer _bg = AudioPlayer();
  bool isMuted = false;
  bool _bgReady = false;

  Future<void> init() async {
    if (_bgReady) return;
    await _bg.setReleaseMode(ReleaseMode.loop);
    _bgReady = true;
  }

  Future<void> toggleMute() async {
    isMuted = !isMuted;
    if (isMuted) {
      await _bg.pause();
    } else {
      await _bg.resume();
    }
  }

  Future<void> playBg() async {
    if (isMuted) return;
    try {
      await _bg.stop();
      await _bg.play(AssetSource('sounds/bg_music.wav'));
    } catch (e) {
      debugPrint("Error playing bg: $e");
    }
  }

  Future<void> stopBg() async {
    try {
      await _bg.stop();
    } catch (_) {}
  }

  Future<void> _playFx(String file) async {
    if (isMuted) return;
    try {
      final player = AudioPlayer();
      await player.play(AssetSource('sounds/$file'));
    } catch (e) {
      debugPrint("Error playing fx $file: $e");
    }
  }

  Future<void> click() => _playFx('click.wav');
  Future<void> celebrate() => _playFx('celebrate.wav');
  Future<void> success() => _playFx('success.wav');
  Future<void> error() => _playFx('error.wav');
  Future<void> levelStart() => _playFx('level_start.wav');
}

// ============================================================================
// MASCOT AND ACCESSORY WIDGETS
// ============================================================================

/// Base mascot display widget (inner component)
class MascotDisplay extends StatefulWidget {
  final double size;
  final bool showAccessories;
  final bool showBackground;
  final bool isInteractive;
  final VoidCallback? onTap;

  const MascotDisplay({
    Key
    ? key,
    this.size = 120,
    this.showAccessories = true,
    this.showBackground = true,
    this.isInteractive = true,
    this.onTap,
  }) : super(key: key);

  @override
  State<MascotDisplay> createState() => _MascotDisplayState();
}

class _MascotDisplayState extends State<MascotDisplay>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _bounceAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _bounceAnimation = Tween<double>(
      begin: 0,
      end: 10,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticInOut,
    ));

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    if (widget.isInteractive) {
      _animationController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mascot = LevelManager.currentMascot;
    final allWornAccessories = LevelManager.currentAccessories;

// FIX: Separate accessories into rendering layers
    final backgroundItems = allWornAccessories.where((a) => a.category == AccessoryCategory.backgrounds).toList();
    final clothingItems = allWornAccessories.where((a) => a.category == AccessoryCategory.clothes).toList();
    final foregroundItems = allWornAccessories.where((a) => a.category != AccessoryCategory.backgrounds && a.category != AccessoryCategory.clothes).toList();

    return GestureDetector(
      onTap: widget.onTap ?? _onMascotTapped,
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.translate(
            offset: widget.isInteractive
                ? Offset(0, _bounceAnimation.value)
                : Offset.zero,
            child: Transform.scale(
              scale: widget.isInteractive ? _scaleAnimation.value : 1.0,
              child: SizedBox(
                width: widget.size,
                height: widget.size,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
// Layer 1: Background Gradient
                    if (widget.showBackground)
                      Container(
                        width: widget.size * 0.9,
                        height: widget.size * 0.9,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              mascot.primaryColor.withOpacity(0.3),
                              mascot.secondaryColor.withOpacity(0.1),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),

// Layer 2: Scenery / Background Accessories
                    if (widget.showAccessories && backgroundItems.isNotEmpty)
                      ...backgroundItems.map((accessory) => _buildAccessoryOverlay(
                        accessory,
                        widget.size,
                      )),

// Layer 3: Mascot Body
                    Container(
                      width: widget.size * 0.7,
                      height: widget.size * 0.7,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            mascot.primaryColor,
                            mascot.secondaryColor,
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: mascot.primaryColor.withOpacity(0.3),
                            blurRadius: 10,
                            spreadRadius: 2,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          mascot.emoji,
                          style: TextStyle(fontSize: widget.size * 0.4),
                        ),
                      ),
                    ),

// Layer 4: Clothes
                    if (widget.showAccessories && clothingItems.isNotEmpty)
                      ...clothingItems.map((accessory) => _buildAccessoryOverlay(
                        accessory,
                        widget.size,
                      )),

// Layer 5: Hats, Glasses, Pets, Toys etc.
                    if (widget.showAccessories && foregroundItems.isNotEmpty)
                      ...foregroundItems.map((accessory) => _buildAccessoryOverlay(
                        accessory,
                        widget.size,
                      )),

// Layer 6: Sparkle Effects
                    if (widget.isInteractive)
                      ..._buildSparkleEffects(widget.size),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAccessoryOverlay(AccessoryItem accessory, double size) {
    double offsetX = 0;
    double offsetY = 0;
    double accessorySize = size * 0.35;
    Widget accessoryWidget;

    switch (accessory.category) {
      case AccessoryCategory.hats:
        offsetY = -size * 0.3;
        accessorySize = size * 0.4;
        break;
      case AccessoryCategory.glasses:
        offsetY = -size * 0.08;
        accessorySize = size * 0.4;
        break;
      case AccessoryCategory.clothes:
        offsetY = size * 0.28;
        accessorySize = size * 0.5;
        break;
      case AccessoryCategory.pets:
        offsetX = size * 0.35;
        offsetY = size * 0.25;
        accessorySize = size * 0.3;
        break;
      case AccessoryCategory.toys:
        offsetX = -size * 0.35;
        offsetY = size * 0.25;
        accessorySize = size * 0.3;
        break;
// FIX: Added positioning for backgrounds to be centered
      case AccessoryCategory.backgrounds:
        accessorySize = size * 0.75;
        break;
      default:
        break;
    }

    accessoryWidget = Text(
      accessory.emoji,
      style: TextStyle(fontSize: accessorySize * 0.7),
    );

    return Positioned(
      left: (size / 2) + offsetX - (accessorySize / 2),
      top: (size / 2) + offsetY - (accessorySize / 2),
      child: SizedBox(
        width: accessorySize,
        height: accessorySize,
        child: Center(child: accessoryWidget),
      ),
    );
  }


  List<Widget> _buildSparkleEffects(double size) {
    return List.generate(3, (index) {
      final random = math.Random(index);
      return Positioned(
        left: random.nextDouble() * size,
        top: random.nextDouble() * size,
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            final opacity =
                (math.sin(_animationController.value * 2 * math.pi + index) +
                    1) /
                    2;
            return Opacity(
              opacity: opacity * 0.6,
              child: Icon(
                Icons.star,
                size: 8 + (index * 2),
                color: Colors.yellow,
              ),
            );
          },
        ),
      );
    });
  }

  void _onMascotTapped() {
    _animationController.forward(from: 0);
    LevelManager._playSound('click.wav');
  }
}

/// Enhanced Talking Tom style animated mascot display
class TalkingTomMascotDisplay extends StatelessWidget {
  final double size;
  final bool showAccessories;
  final bool showBackground;
  final bool isInteractive;
  final VoidCallback? onTap;

  const TalkingTomMascotDisplay({
    super.key,
    this.size = 120,
    this.showAccessories = true,
    this.showBackground = true,
    this.isInteractive = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return _TalkingTomMascotDisplay(
      size: size,
      showAccessories: showAccessories,
      showBackground: showBackground,
      isInteractive: isInteractive,
      onTap: onTap,
    );
  }
}

class _TalkingTomMascotDisplay extends StatefulWidget {
  final double size;
  final bool showAccessories;
  final bool showBackground;
  final bool isInteractive;
  final VoidCallback? onTap;

  const _TalkingTomMascotDisplay({
    required this.size,
    required this.showAccessories,
    required this.showBackground,
    required this.isInteractive,
    this.onTap,
  });

  @override
  State<_TalkingTomMascotDisplay> createState() =>
      _TalkingTomMascotDisplayState();
}

class _TalkingTomMascotDisplayState extends State<_TalkingTomMascotDisplay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _idle;
  late final Animation<double> _bounce;

  @override
  void initState() {
    super.initState();
    _idle = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1800))
      ..repeat(reverse: true);
    _bounce = Tween(begin: 0.96, end: 1.04).animate(
      CurvedAnimation(parent: _idle, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _idle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.size;
    return GestureDetector(
      onTap: widget.isInteractive
          ? () {
        SoundManager.instance.click();
        widget.onTap?.call();
      }
          : null,
      child: AnimatedBuilder(
        animation: _idle,
        builder: (context, child) {
          return Transform.scale(
            scale: widget.isInteractive ? _bounce.value : 1.0,
            child: child,
          );
        },
        child: Container(
          width: s * 1.2,
          height: s * 1.2,
          decoration: BoxDecoration(
            gradient: widget.showBackground
                ? const LinearGradient(
              colors: [Color(0xFFB3E5FC), Color(0xFFE1BEE7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
                : null,
            borderRadius: BorderRadius.circular(32),
            boxShadow: widget.showBackground
                ? const [
              BoxShadow(
                  blurRadius: 20,
                  spreadRadius: 4,
                  offset: Offset(0, 8),
                  color: Colors.black26)
            ]
                : [],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (widget.showBackground) const _FloatingStars(),
              Center(
                child: SizedBox(
                  width: s,
                  height: s,
                  child: MascotDisplay(
                    size: s,
                    showAccessories: widget.showAccessories,
                    showBackground: true,
                    isInteractive: widget.isInteractive,
                    onTap: widget.onTap,
                  ),
                ),
              ),
              Positioned(
                bottom: 16,
                child: Opacity(
                  opacity: 0.25,
                  child: AnimatedBuilder(
                    animation: _idle,
                    builder: (context, child) {
                      return Transform.scale(
                          scale:
                          widget.isInteractive ? 1.0 / _bounce.value : 1.0,
                          child: child);
                    },
                    child: Container(
                      width: s * 0.7,
                      height: s * 0.12,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(s),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FloatingStars extends StatefulWidget {
  const _FloatingStars();

  @override
  State<_FloatingStars> createState() => _FloatingStarsState();
}

class _FloatingStarsState extends State<_FloatingStars>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(seconds: 6))
      ..repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        return CustomPaint(
          painter: _StarsPainter(progress: _c.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class _StarsPainter extends CustomPainter {
  final double progress;
  _StarsPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(0.25);
    const count = 18;
    for (int i = 0; i < count; i++) {
      final t = (i / count + progress) % 1.0;
      final x = size.width * (0.1 + 0.8 * t);
      final y = size.height *
          (0.2 + 0.6 * (0.5 + 0.5 * math.sin((i * 37 + progress * 2 * math.pi))));
      final r = 2.0 + 2.0 * math.sin((i * 17 + progress * 2 * math.pi));
      canvas.drawCircle(Offset(x, y), r.abs(), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _StarsPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

// ============================================================================
// CORE LOGIC: LEVEL MANAGER
// ============================================================================
class LevelManager {
  static String getCategoryDisplayName(String category) {
    switch (category) {
      case 'standard':
        return "Standard Levels";
      case 'dragdrop':
        return "Drag & Drop";
      case 'timed':
        return "Timed Challenge";
      case 'freeplay':
        return "Free Play";
      case 'hats':
        return "Hat";
      case 'glasses':
        return "Pair of Glasses";
      case 'clothes':
        return "Shirt";
      case 'pets':
        return "Pet";
      case 'toys':
        return "Toy";
      case 'backgrounds':
        return "Background";
      default:
        return category;
    }
  }

  static final AudioPlayer _audioPlayer = AudioPlayer();
  static const String _keyPrefix = 'star_performance_level_';

  static String _selectedMascot = 'buddy';
  static List<String> _selectedAccessories = [];
  static Set<String> _unlockedAccessories = {};
  static Set<String> _unlockedMascots = {'buddy'};
  static int _totalStars = 0;
  static int _perfectLevels = 0;
  static bool _initialized = false;

  static const List<AccessoryItem> allAccessories = [
    AccessoryItem(
      id: 'party_hat',
      name: 'Party Hat',
      emoji: '🎉',
      category: AccessoryCategory.hats,
      color: Colors.red,
      unlockLevel: 2,
      description: 'Perfect for celebrations!',
    ),
    AccessoryItem(
      id: 'baseball_cap',
      name: 'Baseball Cap',
      emoji: '🧢',
      category: AccessoryCategory.hats,
      color: Colors.blue,
      unlockLevel: 4,
      description: 'Sporty and cool!',
    ),
    AccessoryItem(
      id: 'crown',
      name: 'Golden Crown',
      emoji: '👑',
      category: AccessoryCategory.hats,
      color: Colors.amber,
      unlockLevel: 5,
      starsRequired: 15,
      description: 'For the royal learner!',
    ),
    AccessoryItem(
      id: 'wizard_hat',
      name: 'Wizard Hat',
      emoji: '🧙',
      category: AccessoryCategory.hats,
      color: Colors.purple,
      unlockLevel: 8,
      starsRequired: 24,
      description: 'Magical learning powers!',
    ),
    AccessoryItem(
      id: 'chef_hat',
      name: 'Chef Hat',
      emoji: '👨‍🍳',
      category: AccessoryCategory.hats,
      color: Colors.white,
      unlockLevel: 9,
      description: 'Cook up some knowledge!',
    ),
    AccessoryItem(
      id: 'pirate_hat',
      name: 'Pirate Hat',
      emoji: '🏴‍☠️',
      category: AccessoryCategory.hats,
      color: Colors.black,
      unlockLevel: 10,
      starsRequired: 28,
      description: 'Ahoy, matey learner!',
    ),
    AccessoryItem(
      id: 'graduation_cap',
      name: 'Graduation Cap',
      emoji: '🎓',
      category: AccessoryCategory.hats,
      color: Colors.black,
      unlockLevel: 12,
      description: 'Academic achievement!',
    ),
    AccessoryItem(
      id: 'cool_glasses',
      name: 'Cool Sunglasses',
      emoji: '😎',
      category: AccessoryCategory.glasses,
      color: Colors.black,
      unlockLevel: 3,
      description: 'Looking cool while learning!',
    ),
    AccessoryItem(
      id: 'smart_glasses',
      name: 'Smart Glasses',
      emoji: '🤓',
      category: AccessoryCategory.glasses,
      color: Colors.brown,
      unlockLevel: 7,
      starsRequired: 20,
      isPerfectReward: true,
      description: 'For the smartest learners!',
    ),
    AccessoryItem(
      id: 'safety_goggles',
      name: 'Safety Goggles',
      emoji: '🥽',
      category: AccessoryCategory.glasses,
      color: Colors.orange,
      unlockLevel: 11,
      description: 'Safety first in learning!',
    ),
    AccessoryItem(
      id: 'heart_glasses',
      name: 'Heart Glasses',
      emoji: '😍',
      category: AccessoryCategory.glasses,
      color: Colors.pink,
      unlockLevel: 14,
      starsRequired: 38,
      description: 'Love for learning!',
    ),
    AccessoryItem(
      id: 'school_uniform',
      name: 'School Uniform',
      emoji: '👔',
      category: AccessoryCategory.clothes,
      color: Colors.blue,
      unlockLevel: 1,
      description: 'Ready for learning!',
    ),
    AccessoryItem(
      id: 'superhero_cape',
      name: 'Hero Cape',
      emoji: '🦸',
      category: AccessoryCategory.clothes,
      color: Colors.red,
      unlockLevel: 6,
      starsRequired: 18,
      description: 'Every learner is a hero!',
    ),
    AccessoryItem(
      id: 'lab_coat',
      name: 'Lab Coat',
      emoji: '🥼',
      category: AccessoryCategory.clothes,
      color: Colors.white,
      unlockLevel: 8,
      description: 'Scientific explorer!',
    ),
    AccessoryItem(
      id: 'rainbow_shirt',
      name: 'Rainbow Shirt',
      emoji: '🌈',
      category: AccessoryCategory.clothes,
      color: Colors.pink,
      unlockLevel: 9,
      starsRequired: 26,
      description: 'Colorful and bright!',
    ),
    AccessoryItem(
      id: 'detective_coat',
      name: 'Detective Coat',
      emoji: '🕵️',
      category: AccessoryCategory.clothes,
      color: Colors.brown,
      unlockLevel: 10,
      description: 'Solve learning mysteries!',
    ),
    AccessoryItem(
      id: 'space_suit',
      name: 'Space Suit',
      emoji: '👨‍🚀',
      category: AccessoryCategory.clothes,
      color: Colors.white,
      unlockLevel: 13,
      starsRequired: 35,
      description: 'Ready for space adventures!',
    ),
    AccessoryItem(
      id: 'ninja_outfit',
      name: 'Ninja Suit',
      emoji: '🥷',
      category: AccessoryCategory.clothes,
      color: Colors.black,
      unlockLevel: 15,
      starsRequired: 42,
      description: 'Stealth learning mode!',
    ),
    AccessoryItem(
      id: 'formal_tuxedo',
      name: 'Fancy Tuxedo',
      emoji: '🤵',
      category: AccessoryCategory.clothes,
      color: Colors.black,
      unlockLevel: 16,
      starsRequired: 45,
      description: 'Dressed for success!',
    ),
    AccessoryItem(
      id: 'cute_dog',
      name: 'Friendly Puppy',
      emoji: '🐕',
      category: AccessoryCategory.pets,
      color: Colors.brown,
      unlockLevel: 4,
      description: 'Your learning buddy!',
    ),
    AccessoryItem(
      id: 'smart_cat',
      name: 'Wise Cat',
      emoji: '🐱',
      category: AccessoryCategory.pets,
      color: Colors.grey,
      unlockLevel: 6,
      description: 'Purr-fect companion!',
    ),
    AccessoryItem(
      id: 'colorful_parrot',
      name: 'Chatty Parrot',
      emoji: '🦜',
      category: AccessoryCategory.pets,
      color: Colors.green,
      unlockLevel: 11,
      starsRequired: 30,
      description: 'Repeats what you learn!',
    ),
    AccessoryItem(
      id: 'baby_dragon',
      name: 'Baby Dragon',
      emoji: '🐉',
      category: AccessoryCategory.pets,
      color: Colors.green,
      unlockLevel: 14,
      starsRequired: 40,
      isSpecial: true,
      description: 'Legendary learning companion!',
    ),
    AccessoryItem(
      id: 'magic_wand',
      name: 'Magic Wand',
      emoji: '🪄',
      category: AccessoryCategory.toys,
      color: Colors.purple,
      unlockLevel: 5,
      description: 'Cast learning spells!',
    ),
    AccessoryItem(
      id: 'teddy_bear',
      name: 'Cuddy Bear',
      emoji: '🧸',
      category: AccessoryCategory.toys,
      color: Colors.brown,
      unlockLevel: 7,
      description: 'Your soft learning buddy!',
    ),
    AccessoryItem(
      id: 'toy_rocket',
      name: 'Toy Rocket',
      emoji: '🚀',
      category: AccessoryCategory.toys,
      color: Colors.red,
      unlockLevel: 13,
      description: 'Blast off to knowledge!',
    ),
    AccessoryItem(
      id: 'puzzle_piece',
      name: 'Golden Puzzle',
      emoji: '🧩',
      category: AccessoryCategory.toys,
      color: Colors.amber,
      unlockLevel: 15,
      description: 'Piece together learning!',
    ),
    AccessoryItem(
      id: 'classroom_bg',
      name: 'Classroom',
      emoji: '🏫',
      category: AccessoryCategory.backgrounds,
      color: Colors.brown,
      unlockLevel: 2,
      description: 'Classic learning environment!',
    ),
    AccessoryItem(
      id: 'nature_bg',
      name: 'Forest Scene',
      emoji: '🌲',
      category: AccessoryCategory.backgrounds,
      color: Colors.green,
      unlockLevel: 6,
      starsRequired: 16,
      description: 'Learn in nature!',
    ),
    AccessoryItem(
      id: 'ocean_bg',
      name: 'Ocean View',
      emoji: '🌊',
      category: AccessoryCategory.backgrounds,
      color: Colors.blue,
      unlockLevel: 9,
      starsRequired: 24,
      description: 'Underwater adventures!',
    ),
    AccessoryItem(
      id: 'space_bg',
      name: 'Galaxy Background',
      emoji: '🌌',
      category: AccessoryCategory.backgrounds,
      color: Colors.deepPurple,
      unlockLevel: 12,
      starsRequired: 32,
      description: 'Learn among the stars!',
    ),
    AccessoryItem(
      id: 'sparkle_trail',
      name: 'Sparkle Trail',
      emoji: '✨',
      category: AccessoryCategory.effects,
      color: Colors.yellow,
      unlockLevel: 3,
      starsRequired: 8,
      description: 'Leave magical sparkles!',
    ),
    AccessoryItem(
      id: 'rainbow_trail',
      name: 'Rainbow Trail',
      emoji: '🌈',
      category: AccessoryCategory.effects,
      color: Colors.pink,
      unlockLevel: 8,
      starsRequired: 22,
      description: 'Colorful magic effects!',
    ),
    AccessoryItem(
      id: 'star_shower',
      name: 'Star Shower',
      emoji: '⭐',
      category: AccessoryCategory.effects,
      color: Colors.amber,
      unlockLevel: 14,
      starsRequired: 36,
      isSpecial: true,
      description: 'Shower of golden stars!',
    ),
    AccessoryItem(
      id: 'first_star_badge',
      name: 'First Star Badge',
      emoji: '⭐',
      category: AccessoryCategory.special,
      color: Colors.yellow,
      unlockLevel: 1,
      description: 'Your very first achievement!',
    ),
    AccessoryItem(
      id: 'birthday_badge',
      name: 'Birthday Badge',
      emoji: '🎂',
      category: AccessoryCategory.special,
      color: Colors.pink,
      unlockLevel: 11,
      starsRequired: 28,
      isSpecial: true,
      description: 'Celebrate your progress!',
    ),
    AccessoryItem(
      id: 'champion_trophy',
      name: 'Champion Trophy',
      emoji: '🏆',
      category: AccessoryCategory.special,
      color: Colors.amber,
      unlockLevel: 16,
      starsRequired: 44,
      isSpecial: true,
      description: 'Ultimate completion reward!',
    ),
    AccessoryItem(
      id: 'golden_medal',
      name: 'Golden Medal',
      emoji: '🥇',
      category: AccessoryCategory.special,
      color: Colors.amber,
      unlockLevel: 16,
      starsRequired: 48,
      isSpecial: true,
      isPerfectReward: true,
      description: 'Maximum achievement unlocked!',
    ),
    AccessoryItem(
      id: 'diamond_star',
      name: 'Diamond Star',
      emoji: '💎',
      category: AccessoryCategory.special,
      color: Colors.cyan,
      unlockLevel: 14,
      starsRequired: 41,
      isSpecial: true,
      description: 'Rare and precious achievement!',
    ),
    AccessoryItem(
      id: 'master_badge',
      name: 'Learning Master',
      emoji: '🌟',
      category: AccessoryCategory.special,
      color: Colors.amber,
      unlockLevel: 15,
      starsRequired: 43,
      isSpecial: true,
      description: 'True mastery achieved!',
    ),
  ];

  static const List<MascotCharacter> allMascots = [
    MascotCharacter(
      id: 'buddy',
      name: 'Buddy Bear',
      emoji: '🐻',
      primaryColor: Colors.brown,
      secondaryColor: Colors.orange,
      unlockLevel: 1,
      personality: 'Friendly and encouraging!',
    ),
    MascotCharacter(
      id: 'leo',
      name: 'Leo Lion',
      emoji: '🦁',
      primaryColor: Colors.orange,
      secondaryColor: Colors.yellow,
      unlockLevel: 3,
      personality: 'Brave and confident!',
    ),
    MascotCharacter(
      id: 'bella',
      name: 'Bella Bunny',
      emoji: '🐰',
      primaryColor: Colors.pink,
      secondaryColor: Colors.white,
      unlockLevel: 5,
      personality: 'Quick and curious!',
    ),
    MascotCharacter(
      id: 'stella',
      name: 'Stella Star',
      emoji: '🌟',
      primaryColor: Colors.yellow,
      secondaryColor: Colors.white,
      unlockLevel: 12,
      personality: 'Bright and inspiring!',
    ),
    MascotCharacter(
      id: 'cosmic',
      name: 'Cosmic Cat',
      emoji: '🚀',
      primaryColor: Colors.purple,
      secondaryColor: Colors.cyan,
      unlockLevel: 14,
      personality: 'Mysterious and wise!',
    ),
  ];

  static Future<void> initialize() async {
    if (_initialized) return;
    await reloadData();
    _initialized = true;
  }

  static Future<void> reloadData() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      _selectedMascot = prefs.getString('selected_mascot') ?? 'buddy';

      final accessoriesJson = prefs.getString('selected_accessories');
      if (accessoriesJson != null) {
        _selectedAccessories = List<String>.from(jsonDecode(accessoriesJson));
      } else {
        _selectedAccessories = [];
      }

      final unlockedAccessoriesJson = prefs.getString('unlocked_accessories');
      if (unlockedAccessoriesJson != null) {
        _unlockedAccessories = Set<String>.from(jsonDecode(unlockedAccessoriesJson));
      } else {
        _unlockedAccessories = {};
      }

      final unlockedMascotsJson = prefs.getString('unlocked_mascots');
      if (unlockedMascotsJson != null) {
        _unlockedMascots = Set<String>.from(jsonDecode(unlockedMascotsJson));
      } else {
        _unlockedMascots = {'buddy'};
      }

      _totalStars = await getTotalStars();
      _perfectLevels = prefs.getInt('perfect_levels') ?? 0;

      print('🔄 LevelManager reloaded data. Total stars: $_totalStars. Unlocked accessories: ${_unlockedAccessories.length}');
    } catch (e) {
      print('Error reloading LevelManager data: $e');
    }
  }


  static DateTime startLevel() {
    _playSound('level_start.wav');
    return DateTime.now();
  }

  static void onCorrectAction() {
    _playSound('click.wav');
  }

  static void onWrongAction() {
    _playSound('error.wav');
  }

  static void onLevelSuccess() {
    _playSound('success.wav');
    Future.delayed(const Duration(milliseconds: 500), () {
      _playSound('celebrate.wav');
    });
  }

  static Future<void> finishLevel(
      BuildContext context,
      LevelResult result, {
        bool showDialog = true,
      }) async {

    final stars = _calculateStars(
      levelNumber: result.levelNumber,
      timeSpent: result.timeSpent,
      attempts: result.attempts,
      completed: result.completed,
      score: result.score,
      maxScore: result.maxScore,
      targetCount: result.targetCount,
      matchedCount: result.matchedCount,
      isPerfect: result.isPerfect,
      extraMetrics: result.extraMetrics,
    );

    final performance = StarPerformance(
      stars: stars,
      score: result.score,
      timeSpent: result.timeSpent,
      attempts: result.attempts,
      isPerfect: result.isPerfect,
      extraData: result.extraMetrics,
    );

    await _saveStarPerformance(result.levelNumber, performance);

    if (result.isPerfect) {
      final prefs = await SharedPreferences.getInstance();
      int perfects = (prefs.getInt('perfect_levels') ?? 0) + 1;
      await prefs.setInt('perfect_levels', perfects);
    }

    if (result.completed) {
      await _unlockNextLevel(result.levelNumber);
    }

    final newUnlocks = await _onLevelCompleted(
      levelNumber: result.levelNumber,
      starsEarned: stars.index,
      isPerfectScore: result.isPerfect,
    );

    _totalStars = await getTotalStars();
    final prefs = await SharedPreferences.getInstance();
    _perfectLevels = prefs.getInt('perfect_levels') ?? 0;

    if (showDialog) {
      await _showCompletionDialog(
          context, stars, result.levelNumber, newUnlocks);
    }

    print(
        '🎯 Level ${result.levelNumber} completed with ${stars.index} stars! Total: $_totalStars');
  }

  static MascotCharacter get currentMascot {
    return allMascots.firstWhere(
          (m) => m.id == _selectedMascot,
      orElse: () => allMascots.first,
    );
  }

  static List<AccessoryItem> get currentAccessories {
    return _selectedAccessories
        .map((id) =>
    allAccessories.where((a) => a.id == id).firstOrNull)
        .whereType<AccessoryItem>()
        .toList();
  }

  static List<AccessoryItem> get unlockedAccessories {
    return allAccessories
        .where((a) => _unlockedAccessories.contains(a.id))
        .toList();
  }

  static List<MascotCharacter> get unlockedMascots {
    return allMascots
        .where((m) => _unlockedMascots.contains(m.id))
        .toList();
  }

  static Future<void> selectMascot(String mascotId) async {
    if (_unlockedMascots.contains(mascotId)) {
      _selectedMascot = mascotId;
      await _saveProgress();
    }
  }

  static Future<void> toggleAccessory(String accessoryId) async {
    if (!_unlockedAccessories.contains(accessoryId)) return;

    final toggledAccessory = allAccessories.firstWhere((a) => a.id == accessoryId);
    final category = toggledAccessory.category;

    if (_selectedAccessories.contains(accessoryId)) {
      _selectedAccessories.remove(accessoryId);
    } else {
      _selectedAccessories.removeWhere((selectedId) {
        final selectedAccessory = allAccessories.firstWhere((a) => a.id == selectedId);
        return selectedAccessory.category == category;
      });
      _selectedAccessories.add(accessoryId);
    }

    await _saveProgress();
  }


  static bool isAccessoryUnlocked(String accessoryId) {
    return _unlockedAccessories.contains(accessoryId);
  }

  static bool isMascotUnlocked(String mascotId) {
    return _unlockedMascots.contains(mascotId);
  }

  static int get totalStars => _totalStars;

  static int get perfectLevels => _perfectLevels;

  static Future<int> getTotalStars() async {
    int total = 0;
    for (int level = 1; level <= 16; level++) {
      final rating = await getStarRating(level);
      total += rating.index;
    }
    return total;
  }

  static Future<StarRating> getStarRating(int levelNumber) async {
    final performance = await _getStarPerformance(levelNumber);
    return performance?.stars ?? StarRating.zero;
  }

  static Future<bool> isLevelUnlocked(int levelNumber) async {
    final prefs = await SharedPreferences.getInstance();
    if (levelNumber == 1 || levelNumber == 13) return true;
    if (levelNumber >= 14 && levelNumber <= 16) {
      return prefs.getBool('level_12_completed') ?? false;
    }
    return prefs.getBool('level_${levelNumber}_unlocked') ?? false;
  }

  static Future<Map<String, dynamic>> getPerformanceStats() async {
    final totalStars = await getTotalStars();
    final completedLevels = await _getCompletedLevelsCount();
    final prefs = await SharedPreferences.getInstance();
    final perfects = prefs.getInt('perfect_levels') ?? 0;

    return {
      'totalStars': totalStars,
      'maxStars': 48,
      'completedLevels': completedLevels,
      'perfectLevels': perfects,
      'unlockedAccessories': _unlockedAccessories.length,
      'unlockedMascots': _unlockedMascots.length,
      'collectionProgress':
      _unlockedAccessories.length / allAccessories.length,
      'mascotProgress': _unlockedMascots.length / allMascots.length,
    };
  }

  static Widget buildLevelStarDisplay(int levelNumber, {double size = 20}) {
    return FutureBuilder<StarRating>(
      future: getStarRating(levelNumber),
      builder: (context, snapshot) {
        final rating = snapshot.data ?? StarRating.zero;
        return _buildStarDisplay(rating: rating, size: size);
      },
    );
  }

  static Widget _buildStarDisplay({
    required StarRating rating,
    double size = 30.0,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        final isEarned = index < rating.index;
        final starColor = isEarned ? _getStarColor(rating) : Colors.grey;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 1.0),
          child: Icon(
            isEarned ? Icons.star : Icons.star_border,
            size: size,
            color: starColor,
          ),
        );
      }),
    );
  }

  static void onLockedLevelTap() {
    _playSound('error.wav');
  }

  static LevelType _getLevelType(int levelNumber) {
    if (levelNumber >= 1 && levelNumber <= 6) return LevelType.basic;
    if (levelNumber >= 7 && levelNumber <= 12) return LevelType.recognition;
    if (levelNumber == 13) return LevelType.freeplay;
    if (levelNumber >= 14 && levelNumber <= 16) return LevelType.timed;
    return LevelType.basic;
  }

  static StarRating _calculateStars({
    required int levelNumber,
    required Duration timeSpent,
    required int attempts,
    required bool completed,
    int score = 0,
    int maxScore = 100,
    int targetCount = 0,
    int matchedCount = 0,
    bool isPerfect = false,
    Map<String, dynamic> extraMetrics = const {},
  }) {
    if (!completed) return StarRating.zero;

    final levelType = _getLevelType(levelNumber);
    double performance = 0.0;

    switch (levelType) {
      case LevelType.basic:
        if (isPerfect && matchedCount == targetCount) {
          performance += 0.4;
        } else if (matchedCount == targetCount) {
          performance += 0.2;
        } else {
          performance += (matchedCount / math.max(1, targetCount)) * 0.15;
        }
        int timeInSeconds = timeSpent.inSeconds;
        if (timeInSeconds <= 30) {
          performance += 0.35;
        } else if (timeInSeconds <= 60) {
          performance += 0.25;
        } else if (timeInSeconds <= 120) {
          performance += 0.15;
        } else {
          performance += 0.05;
        }
        if (attempts <= 3) {
          performance += 0.25;
        } else if (attempts <= 6) {
          performance += 0.15;
        } else if (attempts <= 10) {
          performance += 0.08;
        } else {
          performance += 0.03;
        }
        break;
      case LevelType.recognition:
        double scoreRatio = maxScore > 0 ? score / maxScore : 0.0;
        if (scoreRatio >= 0.95) {
          performance += 0.5;
        } else if (scoreRatio >= 0.85) {
          performance += 0.4;
        } else if (scoreRatio >= 0.7) {
          performance += 0.3;
        } else if (scoreRatio >= 0.5) {
          performance += 0.2;
        } else {
          performance += scoreRatio * 0.15;
        }
        if (isPerfect) performance += 0.25;
        int timeInSeconds = timeSpent.inSeconds;
        if (timeInSeconds <= 45) {
          performance += 0.25;
        } else if (timeInSeconds <= 90) {
          performance += 0.15;
        } else if (timeInSeconds <= 150) {
          performance += 0.08;
        } else {
          performance += 0.03;
        }
        break;
      case LevelType.freeplay:
        int actionsCompleted = extraMetrics['actionsCompleted'] as int? ?? 0;
        int timeInSeconds = timeSpent.inSeconds;
        if (actionsCompleted >= 20) {
          performance += 0.6;
        } else if (actionsCompleted >= 15) {
          performance += 0.5;
        } else if (actionsCompleted >= 10) {
          performance += 0.4;
        } else if (actionsCompleted >= 5) {
          performance += 0.3;
        } else {
          performance += (actionsCompleted / 20.0) * 0.2;
        }
        if (timeInSeconds >= 120) {
          performance += 0.25;
        } else if (timeInSeconds >= 60) {
          performance += 0.2;
        } else if (timeInSeconds >= 30) {
          performance += 0.15;
        } else {
          performance += 0.1;
        }
        if (isPerfect)
          performance += 0.15;
        else
          performance += 0.1;
        break;
      case LevelType.timed:
        double scoreRatio = maxScore > 0 ? score / maxScore : 0.0;
        if (scoreRatio >= 1.2) {
          performance += 0.7;
        } else if (scoreRatio >= 1.0) {
          performance += 0.6;
        } else if (scoreRatio >= 0.8) {
          performance += 0.45;
        } else if (scoreRatio >= 0.6) {
          performance += 0.3;
        } else {
          performance += scoreRatio * 0.25;
        }
        int timeUsed = timeSpent.inSeconds;
        int timeLimit = extraMetrics['timeLimit'] as int? ?? 90;
        double timeRatio = timeUsed / timeLimit;
        if (timeRatio <= 0.6) {
          performance += 0.2;
        } else if (timeRatio <= 0.8) {
          performance += 0.15;
        } else {
          performance += 0.05;
        }
        int rounds = extraMetrics['roundsCompleted'] as int? ?? 0;
        int streaks = extraMetrics['perfectStreaks'] as int? ?? 0;
        if (rounds >= 3 && streaks >= 2) {
          performance += 0.1;
        } else if (rounds >= 2 || streaks >= 1) {
          performance += 0.05;
        }
        break;
    }

    performance = math.min(1.0, performance);
    if (performance >= 0.85) return StarRating.three;
    if (performance >= 0.65) return StarRating.two;
    if (performance >= 0.35) return StarRating.one;
    return StarRating.zero;
  }

  static Future<void> _saveStarPerformance(
      int levelNumber, StarPerformance performance) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = '$_keyPrefix$levelNumber';

      final existing = await _getStarPerformance(levelNumber);
      if (existing == null || performance.stars.index > existing.stars.index) {
        final jsonString = jsonEncode(performance.toJson());
        await prefs.setString(key, jsonString);
      }
    } catch (e) {
      print('Error saving star performance: $e');
    }
  }

  static Future<StarPerformance?> _getStarPerformance(int levelNumber) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = '$_keyPrefix$levelNumber';
      final jsonString = prefs.getString(key);

      if (jsonString != null) {
        final json = jsonDecode(jsonString) as Map<String, dynamic>;
        return StarPerformance.fromJson(json);
      }
    } catch (e) {
      print('Error loading star performance: $e');
    }
    return null;
  }

  static Future<List<AccessoryItem>> _onLevelCompleted({
    required int levelNumber,
    required int starsEarned,
    required bool isPerfectScore,
  }) async {
    List<AccessoryItem> newUnlocks = [];
    _totalStars = await getTotalStars();

    for (final accessory in allAccessories) {
      if (!_unlockedAccessories.contains(accessory.id)) {
        bool shouldUnlock = false;
        if (accessory.unlockLevel <= levelNumber) {
          if (accessory.starsRequired == null ||
              _totalStars >= accessory.starsRequired!) {
            if (!accessory.isPerfectReward || isPerfectScore) {
              shouldUnlock = true;
            }
          }
        }
        if (shouldUnlock) {
          _unlockedAccessories.add(accessory.id);
          newUnlocks.add(accessory);
        }
      }
    }

    for (final mascot in allMascots) {
      if (!_unlockedMascots.contains(mascot.id) &&
          mascot.unlockLevel <= levelNumber) {
        _unlockedMascots.add(mascot.id);
      }
    }

    await _saveProgress();
    return newUnlocks;
  }

  static Future<void> _unlockNextLevel(int currentLevel) async {
    final prefs = await SharedPreferences.getInstance();
    if (currentLevel < 12 && currentLevel >= 1) {
      await prefs.setBool('level_${currentLevel + 1}_unlocked', true);
    }
    if (currentLevel == 12) {
      await prefs.setBool('level_12_completed', true);
      await prefs.setBool('level_13_unlocked', true);
      await prefs.setBool('level_14_unlocked', true);
      await prefs.setBool('level_15_unlocked', true);
      await prefs.setBool('level_16_unlocked', true);
    }
  }

  static Future<void> _saveProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('selected_mascot', _selectedMascot);
      await prefs.setString(
          'selected_accessories', jsonEncode(_selectedAccessories));
      await prefs.setString(
          'unlocked_accessories', jsonEncode(_unlockedAccessories.toList()));
      await prefs.setString(
          'unlocked_mascots', jsonEncode(_unlockedMascots.toList()));
    } catch (e) {
      print('Error saving progress: $e');
    }
  }

  static Future<int> _getCompletedLevelsCount() async {
    int count = 0;
    for (int level = 1; level <= 16; level++) {
      final rating = await getStarRating(level);
      if (rating.index > 0) count++;
    }
    return count;
  }

  static void _playSound(String fileName) {
    try {
      _audioPlayer.play(AssetSource('sounds/$fileName'));
    } catch (e) {
      print('Sound error: $e');
    }
  }

  static Color _getStarColor(StarRating rating) {
    switch (rating) {
      case StarRating.three:
        return const Color(0xFFFFD700); // Gold
      case StarRating.two:
        return const Color(0xFFFFA500); // Orange
      case StarRating.one:
        return const Color(0xFFC0C0C0); // Silver
      case StarRating.zero:
        return const Color(0xFF808080); // Grey
    }
  }

  static Future<void> _showCompletionDialog(
      BuildContext context,
      StarRating stars,
      int levelNumber,
      List<AccessoryItem> newUnlocks,
      ) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        backgroundColor: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF6C63FF),
                Color(0xFF4C46CC),
                Color(0xFF3D37AA),
              ],
            ),
            borderRadius: BorderRadius.circular(25),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 15,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Container(
                        height: 140,
                        width: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              Colors.white.withOpacity(0.3),
                              Colors.transparent,
                            ],
                          ),
                        ),
                        child: TalkingTomMascotDisplay(
                          size: 120,
                          showAccessories: true,
                          showBackground: false,
                          isInteractive: false,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 5,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Text(
                          _getMascotDialogue(stars, levelNumber),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.deepPurple,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Text(
                        levelNumber == 13
                            ? '🎉 FREE PLAY UNLOCKED! 🎉'
                            : '🌟 LEVEL COMPLETE! 🌟',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      if (levelNumber != 13) ...[
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child:
                          _buildEnhancedStarDisplay(rating: stars, size: 40),
                        ),
                        Text(
                          _getPerformanceMessage(stars),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildEnhancedStatItem(
                                '⭐', '$_totalStars', 'Total Stars'),
                            _buildEnhancedStatItem(
                                '🏆', '$_perfectLevels', 'Perfect'),
                            _buildEnhancedStatItem(
                                '👕', '${_unlockedAccessories.length}', 'Items'),
                          ],
                        ),
                      ),
                      if (newUnlocks.isNotEmpty) ...[
                        const SizedBox(height: 25),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFFFD700),
                                Color(0xFFFFE135),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            children: [
                              const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.celebration,
                                      color: Color(0xFF8B4513), size: 28),
                                  SizedBox(width: 8),
                                  Text(
                                    'NEW REWARDS!',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF8B4513),
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 15),
                              Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                alignment: WrapAlignment.center,
                                children: newUnlocks
                                    .take(4)
                                    .map(
                                      (accessory) => Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(
                                      color:
                                      Colors.white.withOpacity(0.9),
                                      borderRadius:
                                      BorderRadius.circular(20),
                                      border: Border.all(
                                          color: accessory.color, width: 2),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(accessory.emoji,
                                            style: const TextStyle(
                                                fontSize: 20)),
                                        const SizedBox(width: 6),
                                        Text(
                                          accessory.name,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: accessory.color,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                    .toList(),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 25),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () =>
                              Navigator.of(context).popUntil((r) => r.isFirst),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF6B6B),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          // ======================================================
                          // ===== FIX: Wrapped Text with FittedBox to prevent overflow =====
                          // ======================================================
                          child: const FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'Continue Adventure! 🚀',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _buildEnhancedStarDisplay({
    required StarRating rating,
    double size = 35.0,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        final isEarned = index < rating.index;
        final starColor = isEarned ? _getStarColor(rating) : Colors.white30;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3.0),
          child: Icon(
            isEarned ? Icons.star : Icons.star_border,
            size: size,
            color: starColor,
          ),
        );
      }),
    );
  }

  static Widget _buildEnhancedStatItem(
      String emoji, String value, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Text(emoji, style: const TextStyle(fontSize: 24)),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  static String _getMascotDialogue(StarRating stars, int levelNumber) {
    final mascot = currentMascot;
    final dialogues = {
      StarRating.three: [
        "WOW! ${mascot.name} is so proud of you! 🌟",
        "Perfect! You're becoming a master! ⭐",
        "Outstanding work, my friend! 🎉",
      ],
      StarRating.two: [
        "Great job! ${mascot.name} believes in you! 👍",
        "Well done! You're getting better! 🌟",
      ],
      StarRating.one: [
        "Good effort! ${mascot.name} knows you can do better! 😊",
        "Keep trying! You're learning! 📚",
      ],
      StarRating.zero: [
        "${mascot.name} believes you can do it! Try again! 💪",
        "Don't give up! Every expert was once a beginner! 🌱",
      ],
    };

    if (levelNumber == 13) {
      return "${mascot.name} is super proud! You completed all the basic levels! 🏆";
    }

    final options = dialogues[stars] ?? dialogues[StarRating.zero]!;
    return options[math.Random().nextInt(options.length)];
  }

  static String _getPerformanceMessage(StarRating rating) {
    switch (rating) {
      case StarRating.three:
        return 'Outstanding! Perfect performance! 🌟';
      case StarRating.two:
        return 'Excellent work! Well done! ⭐';
      case StarRating.one:
        return 'Good job! Keep practicing! ✨';
      case StarRating.zero:
        return 'Try again! You can do better! 💪';
    }
  }

  static Future<void> resetAllProgress() async {
    final prefs = await SharedPreferences.getInstance();
    for (int level = 1; level <= 16; level++) {
      await prefs.remove('$_keyPrefix$level');
      await prefs.remove('level_${level}_unlocked');
    }
    _selectedMascot = 'buddy';
    _selectedAccessories.clear();
    _unlockedAccessories.clear();
    _unlockedMascots = {'buddy'};
    _totalStars = 0;
    _perfectLevels = 0;
    await _saveProgress();
    await prefs.setInt('perfect_levels', 0);
    print('🔄 All progress reset!');
  }

  static List<AccessoryItem> getAccessoriesByCategory(
      AccessoryCategory category) {
    return allAccessories.where((a) => a.category == category).toList();
  }
}
// ============================================================================
// Animated Background Widget
// ============================================================================
class AnimatedBubbleBackground extends StatefulWidget {
  const AnimatedBubbleBackground({super.key});

  @override
  State<AnimatedBubbleBackground> createState() =>
      _AnimatedBubbleBackgroundState();
}

class _AnimatedBubbleBackgroundState extends State<AnimatedBubbleBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
    AnimationController(vsync: this, duration: const Duration(seconds: 10))
      ..repeat();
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
        return CustomPaint(
          painter: _BubblePainter(progress: _controller.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class _BubblePainter extends CustomPainter {
  final double progress;
  _BubblePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final colors = [
      Colors.pink.withOpacity(0.2),
      Colors.blue.withOpacity(0.2),
      Colors.green.withOpacity(0.2),
      Colors.yellow.withOpacity(0.2),
    ];

    for (int i = 0; i < 20; i++) {
      final t = (i / 20 + progress) % 1.0;
      final seed = i * 123;
      final random = math.Random(seed);
      final x = random.nextDouble() * size.width;
      final y = size.height - t * size.height * (1 + random.nextDouble() * 0.5);
      final r = 10 + random.nextDouble() * 30;
      paint.color = colors[i % colors.length];
      canvas.drawCircle(Offset(x, y), r, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BubblePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

// ============================================================================
// NEW DRESS-UP SCREEN UI (Toddler Friendly Theme)
// ============================================================================
class DressUpScreen extends StatefulWidget {
  const DressUpScreen({super.key});

  @override
  State<DressUpScreen> createState() => _DressUpScreenState();
}

class _DressUpScreenState extends State<DressUpScreen> {
  late final Map<AccessoryCategory, Map<String, dynamic>> categoryData;

  @override
  void initState() {
    super.initState();
    categoryData = {
      AccessoryCategory.hats: {
        'icon': Icons.school,
        'color': const Color(0xFFFD7D7C),
        'label': 'Hats'
      },
      AccessoryCategory.glasses: {
        'icon': Icons.visibility,
        'color': const Color(0xFF75C4E8),
        'label': 'Glasses'
      },
      AccessoryCategory.clothes: {
        'icon': Icons.checkroom,
        'color': const Color(0xFF86E596),
        'label': 'Clothes'
      },
      AccessoryCategory.pets: {
        'icon': Icons.pets,
        'color': const Color(0xFFF9A825),
        'label': 'Pets'
      },
      AccessoryCategory.toys: {
        'icon': Icons.toys,
        'color': const Color(0xFFC482F6),
        'label': 'Toys'
      },
      AccessoryCategory.backgrounds: {
        'icon': Icons.landscape,
        'color': const Color(0xFF33C9C2),
        'label': 'Scenery'
      },
    };
  }

  void _onAccessoryChanged() {
    setState(() {});
  }

  void _showAccessoryPicker(AccessoryCategory category) {
    SoundManager.instance.click();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return AccessoryItemGrid(
              category: category,
              onAccessoryToggled: () {
                setModalState(() {});
                _onAccessoryChanged();
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dress Up Your Friend!',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFE8C7A), Color(0xFFFC6593)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFB9E2FB), Color(0xFF91D3F8)],
              ),
            ),
            child: const AnimatedBubbleBackground(),
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: TalkingTomMascotDisplay(
                            size: 180,
                            isInteractive: true,
                            onTap: () {},
                          ),
                        ),
                        const SizedBox(height: 24),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 150,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 1.0,
                          ),
                          itemCount: categoryData.keys.length,
                          itemBuilder: (context, index) {
                            final category =
                            categoryData.keys.elementAt(index);
                            final data = categoryData[category]!;
                            return CategoryButton(
                              icon: data['icon'],
                              label: data['label'],
                              color: data['color'],
                              onPressed: () =>
                                  _showAccessoryPicker(category),
                            );
                          },
                        ),
                      ],
                    ),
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


class CategoryButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onPressed;

  const CategoryButton({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onPressed,
  });

  @override
  State<CategoryButton> createState() => _CategoryButtonState();
}

class _CategoryButtonState extends State<CategoryButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      reverseDuration: const Duration(milliseconds: 350),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.85)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut, reverseCurve: Curves.elasticOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
    widget.onPressed();
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        child: Container(
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.5),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
              BoxShadow(
                color: Colors.white.withOpacity(0.5),
                blurRadius: 1,
                spreadRadius: 1,
                offset: const Offset(0, 1),
              ),
            ],
            border: Border.all(color: Colors.white.withOpacity(0.9), width: 3),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(widget.icon, size: 36, color: Colors.white, shadows: [
                Shadow(
                    color: Colors.black.withOpacity(0.2), blurRadius: 4, offset: const Offset(1, 1))
              ]),
              const SizedBox(height: 6),
              Text(
                widget.label,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                          color: Colors.black26,
                          blurRadius: 4,
                          offset: Offset(1, 1))
                    ]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// MAIN UI: LEVEL SELECT PAGE
// ============================================================================
class LevelSelectPage extends StatefulWidget {
  final bool musicMuted;
  final bool sfxMuted;

  const LevelSelectPage(
      {super.key, this.musicMuted = false, this.sfxMuted = false});

  @override
  State<LevelSelectPage> createState() => _LevelSelectPageState();
}

class _LevelSelectPageState extends State<LevelSelectPage>
    with TickerProviderStateMixin {
  final AudioPlayer _bgAudioPlayer = AudioPlayer();
  final int totalLevels = 16;
  final AudioPlayer _tapAudioPlayer = AudioPlayer();
  final AudioPlayer _unlockAudioPlayer = AudioPlayer();

  late AnimationController _backgroundController;
  late AnimationController _bounceController;
  late AnimationController _chainController;
  late Animation<double> _backgroundAnimation;
  late Animation<double> _bounceAnimation;
  late Animation<double> _chainAnimation;

  bool _isLoading = true;

  List<bool> unlockedLevels =
  List.generate(16, (index) => index == 0 || index == 12);
  final List<bool> _isPressed = List.generate(16, (index) => false);
  List<Offset> levelPositions = [];

  @override
  void initState() {
    super.initState();
    _initializeManagersAndLoadProgress();

    if (!widget.musicMuted) {
      playBackgroundMusic();
    }

    _backgroundController = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    )..repeat();

    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _chainController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();

    _backgroundAnimation = Tween<double>(begin: 0.0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _backgroundController, curve: Curves.linear),
    );

    _bounceAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.elasticOut),
    );

    _chainAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _chainController, curve: Curves.linear),
    );
  }

  Future<void> _initializeManagersAndLoadProgress() async {
    try {
      await LevelManager.initialize();
      await SoundManager.instance.init();
      await _loadLevelProgress();
    } catch (e) {
      print('Error during initialization phase: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _loadLevelProgress() async {
    try {
      List<bool> newUnlockedStatus = [];
      for (int i = 0; i < totalLevels; i++) {
        bool isUnlocked = await LevelManager.isLevelUnlocked(i + 1);
        newUnlockedStatus.add(isUnlocked);
      }

      if (mounted) {
        setState(() {
          unlockedLevels = newUnlockedStatus;
        });
      }
    } catch (e) {
      print('Error loading level progress: $e');
    }
  }


  @override
  void dispose() {
    _bgAudioPlayer.dispose();
    _tapAudioPlayer.dispose();
    _unlockAudioPlayer.dispose();
    _backgroundController.dispose();
    _bounceController.dispose();
    _chainController.dispose();
    super.dispose();
  }

  // =========================================================================================
  // ===== FIX: Replaced the original method with a more robust calculation to ensure    =====
  // ===== all 16 levels are visible and correctly spaced on mobile devices.             =====
  // =========================================================================================
  void _calculateLevelPositions(Size screenSize) {
    levelPositions.clear();

    const int numCols = 4;
    const int numRows = 4;

    // Define padding to create a safe area for the grid, avoiding UI elements
    // at the top and bottom of the screen.
    final double horizontalPadding = screenSize.width * 0.1;
    final double topPadding = screenSize.height * 0.22;
    final double bottomPadding = screenSize.height * 0.1;

    // Calculate the usable width and height for the level grid.
    final double usableWidth = screenSize.width - (2 * horizontalPadding);
    final double usableHeight = screenSize.height - topPadding - bottomPadding;

    // Determine the spacing between each level button.
    final double colSpacing = usableWidth / (numCols - 1);
    final double rowSpacing = usableHeight / (numRows - 1);

    for (int i = 0; i < 16; i++) {
      final int row = i ~/ numCols;
      final int col = i % numCols;

      double x;
      final double y = topPadding + (row * rowSpacing);

      // Apply a zig-zag layout pattern for the levels.
      if (row % 2 == 0) {
        // Even rows (0, 2) are laid out from left to right.
        x = horizontalPadding + (col * colSpacing);
      } else {
        // Odd rows (1, 3) are laid out from right to left.
        x = horizontalPadding + ((numCols - 1 - col) * colSpacing);
      }

      levelPositions.add(Offset(x, y));
    }
  }

  Future<void> playBackgroundMusic() async {
    try {
      await _bgAudioPlayer.setReleaseMode(ReleaseMode.loop);
      await _bgAudioPlayer.play(AssetSource('sounds/bg_music.wav'));
    } catch (e) {
      print('Error playing background music: $e');
    }
  }

  Future<void> playTapSound() async {
    if (!widget.sfxMuted) {
      try {
        await _tapAudioPlayer.play(AssetSource('sounds/click.wav'));
      } catch (e) {
        print('Error playing tap sound: $e');
      }
    }
  }

  String getEmojiForLevel(int index) {
    final emojis = [
      '🎪',
      '🎨',
      '🎭',
      '🎪',
      '🎨',
      '🎭',
      '🎮',
      '🎯',
      '🎲',
      '🎸',
      '🎵',
      '🎺',
      '🌈',
      '⚡',
      '🚀',
      '👑'
    ];
    return emojis[index % emojis.length];
  }

  Color getLevelColor(int index, bool isUnlocked) {
    if (!isUnlocked) return Colors.grey.shade400;

    final colors = [
      Colors.red.shade300,
      Colors.orange.shade300,
      Colors.yellow.shade300,
      Colors.green.shade300,
      Colors.blue.shade300,
      Colors.purple.shade300,
      Colors.pink.shade300,
      Colors.teal.shade300,
      Colors.indigo.shade300,
      Colors.amber.shade300,
      Colors.lime.shade300,
      Colors.cyan.shade300,
      Colors.deepPurple.shade300,
      Colors.lightGreen.shade300,
      Colors.deepOrange.shade300,
      Colors.brown.shade300,
    ];

    return colors[index % colors.length];
  }

  void showCelebrationDialog(String message, {bool isUnlock = false}) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.yellow.shade50,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
          side: BorderSide(color: Colors.orange.shade300, width: 4),
        ),
        title: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.pink.shade200, Colors.purple.shade200],
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Text(
            isUnlock ? '🎉 AWESOME! 🎉' : '🎮 GET READY! 🎮',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              style: TextStyle(
                fontSize: 18,
                color: Colors.purple.shade700,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade400,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                padding:
                const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              child: const Text(
                "LET'S GO! 🚀",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void onLevelTap(int index) async {
    setState(() {
      _isPressed[index] = true;
    });

    await playTapSound();

    Future.delayed(const Duration(milliseconds: 150), () {
      if(mounted) {
        setState(() {
          _isPressed[index] = false;
        });
      }
    });

    if (unlockedLevels[index]) {
      switch (index) {
        case 0:
          await Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => LevelOneGame(
                    musicMuted: widget.musicMuted, sfxMuted: widget.sfxMuted)),
          );
          break;
        case 1:
          await Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => LevelTwoPage(
                    musicMuted: widget.musicMuted, sfxMuted: widget.sfxMuted)),
          );
          break;
        case 2:
          await Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => LevelThreePage(
                    musicMuted: widget.musicMuted, sfxMuted: widget.sfxMuted)),
          );
          break;
        case 3:
          await Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => LevelFourPage(
                    musicMuted: widget.musicMuted, sfxMuted: widget.sfxMuted)),
          );
          break;
        case 4:
          await Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => LevelFivePage(
                    musicMuted: widget.musicMuted, sfxMuted: widget.sfxMuted)),
          );
          break;
        case 5:
          await Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => LevelSixPage(
                    musicMuted: widget.musicMuted, sfxMuted: widget.sfxMuted)),
          );
          break;
        case 6:
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LevelSevenPage()),
          );
          break;
        case 7:
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LevelEightPage()),
          );
          break;
        case 8:
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LevelNinePage()),
          );
          break;
        case 9:
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LevelTenPage()),
          );
          break;
        case 10:
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LevelElevenPage()),
          );
          break;
        case 11:
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LevelTwelvePage()),
          );
          break;
        case 12:
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LevelThirteenPage()),
          );
          break;
        case 13:
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LevelFourteenPage()),
          );
          break;
        case 14:
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LevelFifteenPage()),
          );
          break;
        case 15:
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LevelSixteenPage()),
          );
          break;
        default:
          String levelName =
          index == 12 ? "Creative Mode" : "Level ${index + 1}";
          showCelebrationDialog('Time to play $levelName!\nHave a blast! 🎊');
          break;
      }

// FIX: Reload data and trigger a state rebuild after returning from a level
      if (mounted) {
        await LevelManager.reloadData();
        await _loadLevelProgress();
        setState(() {}); // This forces the mascot display to update
      }

    } else {
      String requiredLevel = _getRequiredLevelText(index);
      showCelebrationDialog(
        'Oops! Complete $requiredLevel first!\nYou\'re doing great! Keep going! 💪',
        isUnlock: false,
      );
    }
  }

  String _getRequiredLevelText(int levelIndex) {
    if (levelIndex == 0 || levelIndex == 12) {
      return "no levels";
    }
    if (levelIndex <= 11) {
      return "Level $levelIndex";
    }
    if (levelIndex == 13) {
      return "Level 12";
    } else if (levelIndex == 14) {
      return "Level 14";
    } else if (levelIndex == 15) {
      return "Level 15";
    }
    return "the previous level";
  }

  Widget _buildEnhancedMascotDisplay() {
    return Positioned(
      top: 40,
      left: 20,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              LevelManager.currentMascot.primaryColor.withOpacity(0.9),
              LevelManager.currentMascot.secondaryColor.withOpacity(0.9),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.white, width: 3),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TalkingTomMascotDisplay(
                size: 80,
                showAccessories: true,
                showBackground: false,
                isInteractive: true,
                onTap: () {
                  playTapSound();
                  _showMascotInteractionDialog();
                },
              ),
              const SizedBox(height: 8),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      LevelManager.currentMascot.name,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: LevelManager.currentMascot.primaryColor,
                      ),
                    ),
                    if (LevelManager.currentAccessories.isNotEmpty)
                      Container(
                        margin: const EdgeInsets.only(top: 4),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.purple.shade400,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${LevelManager.currentAccessories.length} accessories',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 8,
                            fontWeight: FontWeight.bold,
                          ),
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

  void _showMascotInteractionDialog() {
    final mascot = LevelManager.currentMascot;
    final accessories = LevelManager.currentAccessories;

    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                mascot.primaryColor.withOpacity(0.9),
                mascot.secondaryColor.withOpacity(0.9),
              ],
            ),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const TalkingTomMascotDisplay(
                size: 120,
                showAccessories: true,
                showBackground: true,
                isInteractive: true,
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  "Hi! I'm ${mascot.name}! ${mascot.personality}\n${accessories.isNotEmpty ? 'I love my ${accessories.length} accessories!' : 'Help me collect cool accessories!'}",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: mascot.primaryColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const DressUpScreen()),
                      ).then((_) => setState((){}));
                    },
                    icon: const Icon(Icons.checkroom, size: 16),
                    label:
                    const Text('Wardrobe', style: TextStyle(fontSize: 12)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple.shade400,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => _buildMascotSelectionPage()),
                      );
                    },
                    icon: const Icon(Icons.pets, size: 16),
                    label: const Text('Friends', style: TextStyle(fontSize: 12)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange.shade400,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCartoonLevelButton(int index, Offset position) {
    bool isUnlocked = unlockedLevels[index];
    String emoji = getEmojiForLevel(index);
    bool isPressed = _isPressed[index];
    Color levelColor = getLevelColor(index, isUnlocked);

    return Positioned(
      left: position.dx - 30,
      top: position.dy - 30,
      child: GestureDetector(
        onTap: () => onLevelTap(index),
        child: AnimatedScale(
          scale: isPressed ? 0.8 : 1.0,
          duration: const Duration(milliseconds: 150),
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(-0.3, -0.3),
                colors: isUnlocked
                    ? [
                  Colors.white,
                  levelColor,
                  levelColor.withOpacity(0.8),
                ]
                    : [
                  Colors.grey.shade200,
                  Colors.grey.shade400,
                ],
              ),
              shape: BoxShape.circle,
              border: Border.all(
                color: isUnlocked ? Colors.white : Colors.grey.shade600,
                width: 4,
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isUnlocked ? emoji : '🔒',
                        style: const TextStyle(fontSize: 20),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        isUnlocked
                            ? (index == 12 ? 'FREE' : '${index + 1}')
                            : '?',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: isUnlocked
                              ? Colors.white
                              : Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isUnlocked && index != 12)
                  Positioned(
                    bottom: -8,
                    left: 0,
                    right: 0,
                    child: Center(
                      child:
                      LevelManager.buildLevelStarDisplay(index + 1, size: 12),
                    ),
                  ),
                if (isUnlocked)
                  Positioned(
                    top: -2,
                    right: -2,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(
                        color: Colors.yellow,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.star,
                        color: Colors.orange,
                        size: 14,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> resetAllProgress() async {
    try {
      await LevelManager.resetAllProgress();
      await LevelManager.reloadData();
      await _loadLevelProgress();
    } catch (e) {
      print('Error resetting progress: $e');
    }
  }

  Widget _buildEnhancedProgressFooter() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.green.shade400,
            Colors.blue.shade400,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '🌟 Adventure Progress: ',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                '${unlockedLevels.where((unlocked) => unlocked).length}/$totalLevels',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.yellow,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          FutureBuilder<Map<String, dynamic>>(
            future: LevelManager.getPerformanceStats(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const SizedBox.shrink();
              }
              final stats = snapshot.data!;
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Text(
                        '⭐ ${stats['totalStars']}',
                        style: const TextStyle(
                          color: Colors.yellow,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text('Stars', style: TextStyle(color: Colors.white70, fontSize: 10)),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        '👗 ${stats['unlockedAccessories']}',
                        style: const TextStyle(
                          color: Colors.pink,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text('Items', style: TextStyle(color: Colors.white70, fontSize: 10)),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        '🐾 ${stats['unlockedMascots']}',
                        style: const TextStyle(
                          color: Colors.orange,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text('Friends', style: TextStyle(color: Colors.white70, fontSize: 10)),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          _calculateLevelPositions(constraints.biggest);

          return Stack(
            children: [
              AnimatedBuilder(
                animation: _backgroundAnimation,
                builder: (context, child) {
                  return Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF87CEEB),
                          Color(0xFFB0E0E6),
                          Color(0xFF98FB98),
                        ],
                      ),
                    ),
                    child: CustomPaint(
                      painter: CartoonBackgroundPainter(
                          animation: _backgroundAnimation.value),
                      size: Size.infinite,
                    ),
                  );
                },
              ),
              SafeArea(
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.orange.shade300,
                            Colors.yellow.shade300,
                            Colors.pink.shade300,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                      child: const Column(
                        children: [
                          Text(
                            '🎪 CARTOON ADVENTURE WORLD! 🎪',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 6),
                          Text(
                            "Follow the magical chain to unlock new levels!",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: Colors.white.withOpacity(0.3), width: 2),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: LayoutBuilder(
                            builder: (context, levelConstraints) {
                              _calculateLevelPositions(levelConstraints.biggest);

                              return Stack(
                                clipBehavior: Clip.hardEdge,
                                children: [
                                  if (levelPositions.length == 16)
                                    AnimatedBuilder(
                                      animation: _chainAnimation,
                                      builder: (context, child) {
                                        return CustomPaint(
                                          painter: CartoonChainPainter(
                                            unlockedLevels: unlockedLevels,
                                            animation: _chainAnimation.value,
                                            levelPositions: levelPositions,
                                          ),
                                          size: levelConstraints.biggest,
                                        );
                                      },
                                    ),
                                  if (levelPositions.length == 16)
                                    ...List.generate(
                                      16,
                                          (index) => buildCartoonLevelButton(
                                          index, levelPositions[index]),
                                    ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                    _buildEnhancedProgressFooter(),
                  ],
                ),
              ),
              _buildEnhancedMascotDisplay(),
              Positioned(
                bottom: 100,
                right: 20,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FloatingActionButton(
                      heroTag: "wardrobe",
                      onPressed: () {
                        playTapSound();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const DressUpScreen(),
                          ),
                        ).then((_) => setState((){}));
                      },
                      backgroundColor: Colors.purple.shade400,
                      child: const Icon(Icons.checkroom, color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    FloatingActionButton(
                      heroTag: "mascots",
                      onPressed: () {
                        playTapSound();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => _buildMascotSelectionPage(),
                          ),
                        );
                      },
                      backgroundColor: Colors.orange.shade400,
                      child: const Icon(Icons.pets, color: Colors.white),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 40,
                right: 20,
                child: GestureDetector(
                  onLongPress: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Reset Progress'),
                        content: const Text(
                            'Are you sure you want to reset all level progress and accessories?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              resetAllProgress();
                            },
                            child: const Text('Reset'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.refresh,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

// ============================================================================
// RE-STYLED AND RESPONSIVE MASCOT & ACCESSORY SCREENS
// ============================================================================

  /// Builds the re-styled, responsive mascot selection page.
  Widget _buildMascotSelectionPage() {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Choose Your Friend',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFF8B0C0), Color(0xFFC8A2C8)], // Unicorn Theme
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Icon(Icons.pets, color: Colors.white.withOpacity(0.7)),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF3E5F5), // Unicorn Theme
              Color(0xFFE8EAF6),
            ],
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
// Limits the grid width on very large screens
            child: GridView.builder(
              padding: const EdgeInsets.all(24),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 250,
                crossAxisSpacing: 24,
                mainAxisSpacing: 24,
                childAspectRatio: 0.8,
              ),
              itemCount: LevelManager.allMascots.length,
              itemBuilder: (context, index) {
                final mascot = LevelManager.allMascots[index];
                return _MascotCard(
                  mascot: mascot,
                  onTap: () {
                    if (LevelManager.isMascotUnlocked(mascot.id)) {
                      playTapSound();
                      LevelManager.selectMascot(mascot.id).then((_) {
                        setState(() {}); // Rebuild to show selection
                        Navigator.pop(context); // Go back after selection
                      });
                    } else {
                      LevelManager.onLockedLevelTap();
                    }
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// A re-styled, animated card for the mascot selection screen.
class _MascotCard extends StatefulWidget {
  final MascotCharacter mascot;
  final VoidCallback onTap;

  const _MascotCard({required this.mascot, required this.onTap});

  @override
  State<_MascotCard> createState() => _MascotCardState();
}

class _MascotCardState extends State<_MascotCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2000))
      ..repeat(reverse: true);
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isUnlocked = LevelManager.isMascotUnlocked(widget.mascot.id);
    final isSelected = LevelManager.currentMascot.id == widget.mascot.id;

    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: isUnlocked
                ? LinearGradient(
              colors: isSelected
                  ? [
                const Color(0xFFFFD1DC), // Unicorn Theme
                const Color(0xFFF5D5FF),
              ]
                  : [
                Colors.white,
                widget.mascot.primaryColor.withOpacity(0.15),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
                : const LinearGradient(
              colors: [Color(0xFFE0E0E0), Color(0xFFF0F0F0)],
            ),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: isSelected
                  ? Colors.pinkAccent // Unicorn Theme
                  : Colors.white.withOpacity(0.8),
              width: isSelected ? 4 : 2,
            ),
            boxShadow: [
              BoxShadow(
                color: isSelected
                    ? Colors.pinkAccent.withOpacity(0.5) // Unicorn Theme
                    : Colors.black.withOpacity(0.1),
                blurRadius: 12,
                spreadRadius: 2,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            children: [
              Expanded(
                child: AspectRatio(
                  aspectRatio: 1.0,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isUnlocked
                          ? widget.mascot.primaryColor.withOpacity(0.2)
                          : Colors.grey.shade400,
                    ),
                    child: FittedBox(
                      child: Text(
                        isUnlocked ? widget.mascot.emoji : '🔒',
                        style: TextStyle(
                            color: isUnlocked ? Colors.black : Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  children: [
                    Text(
                      widget.mascot.name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isUnlocked
                            ? widget.mascot.primaryColor
                            : Colors.grey.shade700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isUnlocked
                          ? widget.mascot.personality
                          : 'Unlock Level ${widget.mascot.unlockLevel}',
                      style: TextStyle(
                        fontSize: 13,
                        color:
                        isUnlocked ? Colors.black54 : Colors.grey.shade600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              if (isSelected)
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.pinkAccent, // Unicorn Theme
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'SELECTED',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A re-styled, responsive grid for the accessory picker bottom sheet.
class AccessoryItemGrid extends StatelessWidget {
  final AccessoryCategory category;
  final VoidCallback onAccessoryToggled;

  const AccessoryItemGrid({
    super.key,
    required this.category,
    required this.onAccessoryToggled,
  });

  @override
  Widget build(BuildContext context) {
    final items = LevelManager.getAccessoriesByCategory(category);
    final screenHeight = MediaQuery.of(context).size.height;
    final responsiveHeight = (screenHeight * 0.5).clamp(300.0, 500.0);

    return Container(
      height: responsiveHeight,
      decoration: BoxDecoration(
          gradient: LinearGradient(
              colors: [Colors.lightBlue.shade50, Colors.cyan.shade50],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          boxShadow: const [BoxShadow(blurRadius: 20, color: Colors.black38)]),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade300, Colors.cyan.shade300],
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: Text(
              'Choose a ${LevelManager.getCategoryDisplayName(category.name)}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 100,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final accessory = items[index];
                final isUnlocked =
                LevelManager.isAccessoryUnlocked(accessory.id);
                final isSelected = LevelManager.currentAccessories
                    .any((a) => a.id == accessory.id);

                return GestureDetector(
                  onTap: () async {
                    if (isUnlocked) {
                      await LevelManager.toggleAccessory(accessory.id);
                      SoundManager.instance.click();
                      onAccessoryToggled();
                    } else {
                      SoundManager.instance.error();
                    }
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: isUnlocked
                          ? Colors.white
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(20),
                      border: isSelected
                          ? Border.all(color: Colors.pinkAccent, width: 4)
                          : Border.all(color: Colors.black12, width: 1),
                      boxShadow: isSelected
                          ? [
                        BoxShadow(
                            color: Colors.pinkAccent.withOpacity(0.5),
                            blurRadius: 8)
                      ]
                          : [
                        const BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            offset: Offset(2, 2))
                      ],
                    ),
                    child: Center(
                      child: Opacity(
                        opacity: isUnlocked ? 1.0 : 0.4,
                        child: FittedBox(
                          child: Text(
                            isUnlocked ? accessory.emoji : '🔒',
                            style: const TextStyle(fontSize: 40),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

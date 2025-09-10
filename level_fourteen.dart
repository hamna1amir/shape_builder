import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math' as math;
import 'dart:async';

// Import your game components and level manager
import 'game_components.dart';
import 'core/level_manager.dart';

// Responsive Helper Class
class ResponsiveHelper {
  static double getResponsiveSize(BuildContext context, double baseSize) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final screenDiagonal = math.sqrt(screenWidth * screenWidth + screenHeight * screenHeight);

    // Base diagonal for standard phone (375x812 iPhone X)
    const baseDiagonal = 896.0;
    return baseSize * (screenDiagonal / baseDiagonal);
  }

  static double getFontSize(BuildContext context, double baseSize) {
    final textScaleFactor = MediaQuery.of(context).textScaleFactor;
    return getResponsiveSize(context, baseSize) * textScaleFactor;
  }

  static EdgeInsets getResponsivePadding(BuildContext context, double base) {
    return EdgeInsets.all(getResponsiveSize(context, base));
  }

  static EdgeInsets getResponsiveSymmetricPadding(BuildContext context, double horizontal, double vertical) {
    return EdgeInsets.symmetric(
      horizontal: getResponsiveSize(context, horizontal),
      vertical: getResponsiveSize(context, vertical),
    );
  }

  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.shortestSide >= 600;
  }

  static bool isLandscape(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  static double getScreenRatio(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return size.width / size.height;
  }

  static bool isSmallScreen(BuildContext context) {
    return MediaQuery.of(context).size.height < 700;
  }

  static bool isVerySmallScreen(BuildContext context) {
    return MediaQuery.of(context).size.height < 600;
  }

  static double getShapeSize(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final minDimension = math.min(screenHeight, screenWidth);

    if (minDimension < 400) return 45.0; // Very small screens
    if (minDimension < 500) return 55.0; // Small screens
    if (minDimension < 700) return 65.0; // Medium screens
    return 75.0; // Large screens
  }

  static double getMinDistance(BuildContext context) {
    final shapeSize = getShapeSize(context);
    return shapeSize * 1.4; // Ensure shapes don't overlap
  }

  static int getOptimalShapeCount(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    if (screenHeight < 500 || screenWidth < 350) return 4; // Very small
    if (screenHeight < 600) return 5; // Small
    if (screenHeight < 750) return 6; // Medium
    return 7; // Large
  }
}

// Galaxy Theme Painter
class GalaxyBackgroundPainter extends CustomPainter {
  final double animation;

  GalaxyBackgroundPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    // Draw deep space background
    _drawSpaceBackground(canvas, size);
    // Draw animated stars
    _drawStars(canvas, size);
    // Draw nebula clouds
    _drawNebulae(canvas, size);
    // Draw planets
    _drawPlanets(canvas, size);
    // Draw shooting stars
    _drawShootingStars(canvas, size);
    // Draw galaxy spiral
    _drawGalaxySpiral(canvas, size);
    // Draw cosmic dust
    _drawCosmicDust(canvas, size);
  }

  void _drawSpaceBackground(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final gradient = RadialGradient(
      center: Alignment.center,
      radius: 1.5,
      colors: [
        Color(0xFF0B0B2F), // Deep navy
        Color(0xFF1A0B3D), // Dark purple
        Color(0xFF2D1B69), // Medium purple
        Color(0xFF0F0F23), // Almost black
      ],
      stops: [0.0, 0.3, 0.7, 1.0],
    );

    final paint = Paint()..shader = gradient.createShader(rect);
    canvas.drawRect(rect, paint);
  }

  void _drawStars(Canvas canvas, Size size) {
    final starPaint = Paint()..style = PaintingStyle.fill;

    // Generate consistent star field
    final stars = List.generate(80, (i) => {
      'x': (i * 37.0) % size.width,
      'y': (i * 71.0) % size.height,
      'size': 1.0 + (i % 4) * 0.5,
      'twinkle': i % 5,
    });

    final starColors = [
      Colors.white,
      Colors.blue.shade100,
      Colors.yellow.shade100,
      Colors.purple.shade100,
      Colors.cyan.shade100,
    ];

    for (int i = 0; i < stars.length; i++) {
      double twinkle = math.sin(animation * 3 + i * 0.5) * 0.4 + 0.6;
      double x = stars[i]['x']! as double;
      double y = stars[i]['y']! as double;
      double size = stars[i]['size']! as double;
      int colorIndex = stars[i]['twinkle']! as int;

      starPaint.color = starColors[colorIndex].withOpacity(twinkle);

      // Draw twinkling star
      _drawTwinklingStar(canvas, Offset(x, y), size * twinkle, starPaint);
    }
  }

  void _drawTwinklingStar(Canvas canvas, Offset center, double size, Paint paint) {
    // Draw cross-shaped star
    canvas.drawLine(
      Offset(center.dx - size * 2, center.dy),
      Offset(center.dx + size * 2, center.dy),
      paint..strokeWidth = 1..style = PaintingStyle.stroke,
    );
    canvas.drawLine(
      Offset(center.dx, center.dy - size * 2),
      Offset(center.dx, center.dy + size * 2),
      paint,
    );

    // Center dot
    paint.style = PaintingStyle.fill;
    canvas.drawCircle(center, size, paint);
  }

  void _drawNebulae(Canvas canvas, Size size) {
    final nebulae = [
      {'x': size.width * 0.2, 'y': size.height * 0.3, 'color': Colors.purple},
      {'x': size.width * 0.7, 'y': size.height * 0.6, 'color': Colors.blue},
      {'x': size.width * 0.1, 'y': size.height * 0.8, 'color': Colors.pink},
      {'x': size.width * 0.9, 'y': size.height * 0.2, 'color': Colors.cyan},
    ];

    for (int i = 0; i < nebulae.length; i++) {
      double drift = math.sin(animation * 0.5 + i) * 15;
      double x = (nebulae[i]['x']! as double) + drift;
      double y = nebulae[i]['y']! as double;
      Color color = nebulae[i]['color']! as Color;

      final nebulaPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            color.withOpacity(0.2),
            color.withOpacity(0.08),
            Colors.transparent,
          ],
        ).createShader(Rect.fromCircle(center: Offset(x, y), radius: 60));

      canvas.drawCircle(Offset(x, y), 60, nebulaPaint);
    }
  }

  void _drawPlanets(Canvas canvas, Size size) {
    final planets = [
      {'x': size.width * 0.1, 'y': size.height * 0.2, 'size': 20.0, 'color': Colors.red},
      {'x': size.width * 0.85, 'y': size.height * 0.7, 'size': 28.0, 'color': Colors.blue},
      {'x': size.width * 0.3, 'y': size.height * 0.9, 'size': 16.0, 'color': Colors.orange},
    ];

    for (int i = 0; i < planets.length; i++) {
      double orbit = math.sin(animation * 0.3 + i) * 12;
      double x = (planets[i]['x']! as double) + orbit;
      double y = planets[i]['y']! as double;
      double size = planets[i]['size']! as double;
      Color color = planets[i]['color']! as Color;

      // Planet with gradient
      final planetPaint = Paint()
        ..shader = RadialGradient(
          center: Alignment(-0.3, -0.3),
          colors: [
            Colors.white.withOpacity(0.2),
            color,
            color.withOpacity(0.4),
          ],
        ).createShader(Rect.fromCircle(center: Offset(x, y), radius: size));

      canvas.drawCircle(Offset(x, y), size, planetPaint);

      // Planet rings for larger planets
      if (size > 25) {
        final ringPaint = Paint()
          ..color = Colors.white.withOpacity(0.15)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2;

        canvas.drawOval(
          Rect.fromCenter(center: Offset(x, y), width: size * 2.2, height: size * 0.4),
          ringPaint,
        );
      }
    }
  }

  void _drawShootingStars(Canvas canvas, Size size) {
    final meteorPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 2; i++) {
      double progress = (animation * 0.25 + i * 0.5) % 1.0;
      double x = size.width * progress;
      double y = size.height * (0.2 + i * 0.4) + math.sin(progress * math.pi * 4) * 30;

      meteorPaint.color = Colors.cyan.withOpacity(0.8 - progress * 0.8);

      // Draw meteor trail
      for (int j = 0; j < 6; j++) {
        double trailX = x - j * 15;
        double trailY = y + j * 6;
        double trailOpacity = (0.8 - progress * 0.8) * (1.0 - j * 0.15);

        if (trailOpacity > 0 && trailX > 0) {
          meteorPaint.color = Colors.cyan.withOpacity(trailOpacity);
          canvas.drawLine(
            Offset(trailX, trailY),
            Offset(trailX - 12, trailY + 4),
            meteorPaint,
          );
        }
      }
    }
  }

  void _drawGalaxySpiral(Canvas canvas, Size size) {
    final spiralPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final center = Offset(size.width * 0.5, size.height * 0.5);

    for (int arm = 0; arm < 3; arm++) {
      final path = Path();
      bool first = true;

      for (double t = 0; t < 3.5 * math.pi; t += 0.15) {
        double radius = t * 6;
        double angle = t + arm * 2 * math.pi / 3 + animation * 0.15;
        double x = center.dx + radius * math.cos(angle);
        double y = center.dy + radius * math.sin(angle);

        if (x >= 0 && x <= size.width && y >= 0 && y <= size.height) {
          if (first) {
            path.moveTo(x, y);
            first = false;
          } else {
            path.lineTo(x, y);
          }
        }
      }

      spiralPaint.color = Colors.white.withOpacity(0.08);
      canvas.drawPath(path, spiralPaint);
    }
  }

  void _drawCosmicDust(Canvas canvas, Size size) {
    final dustPaint = Paint()..style = PaintingStyle.fill;

    final dustParticles = List.generate(150, (i) => {
      'x': (i * 43.0) % size.width,
      'y': (i * 67.0) % size.height,
      'size': 0.4 + (i % 3) * 0.2,
    });

    for (int i = 0; i < dustParticles.length; i++) {
      double drift = math.sin(animation * 0.6 + i * 0.08) * 1.5;
      double x = (dustParticles[i]['x']! as double) + drift;
      double y = dustParticles[i]['y']! as double;
      double size = dustParticles[i]['size']! as double;

      dustPaint.color = Colors.white.withOpacity(0.08);
      canvas.drawCircle(Offset(x, y), size, dustPaint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

// Responsive Timer Widget
class GalaxyTimer extends StatelessWidget {
  final int remainingSeconds;
  final double progress;

  const GalaxyTimer({
    Key? key,
    required this.remainingSeconds,
    required this.progress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isSmall = ResponsiveHelper.isVerySmallScreen(context);
    final responsiveSize = ResponsiveHelper.getResponsiveSize(context, isSmall ? 40.0 : 50.0);
    final fontSize = ResponsiveHelper.getFontSize(context, isSmall ? 14.0 : 16.0);
    final labelSize = ResponsiveHelper.getFontSize(context, isSmall ? 8.0 : 10.0);

    return Container(
      padding: ResponsiveHelper.getResponsivePadding(context, isSmall ? 8.0 : 12.0),
      decoration: BoxDecoration(
        gradient: RadialGradient(
          colors: [
            Colors.purple.withOpacity(0.3),
            Colors.blue.withOpacity(0.2),
            Colors.transparent,
          ],
        ),
        borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 15.0)),
        border: Border.all(
            color: Colors.cyan.withOpacity(0.5),
            width: ResponsiveHelper.getResponsiveSize(context, 2.0)
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'TIME',
            style: TextStyle(
              color: Colors.cyan,
              fontSize: labelSize,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          SizedBox(height: ResponsiveHelper.getResponsiveSize(context, 4.0)),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: responsiveSize,
                height: responsiveSize,
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: ResponsiveHelper.getResponsiveSize(context, isSmall ? 3.0 : 4.0),
                  backgroundColor: Colors.white.withOpacity(0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    remainingSeconds > 30 ? Colors.cyan :
                    remainingSeconds > 10 ? Colors.orange : Colors.red,
                  ),
                ),
              ),
              Text(
                '$remainingSeconds',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Responsive Galaxy Particle Effect
class GalaxyParticle extends StatefulWidget {
  final Offset position;
  final Color color;
  final double size;

  const GalaxyParticle({
    Key? key,
    required this.position,
    required this.color,
    this.size = 20.0,
  }) : super(key: key);

  @override
  _GalaxyParticleState createState() => _GalaxyParticleState();
}

class _GalaxyParticleState extends State<GalaxyParticle>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    _animation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final responsiveSize = ResponsiveHelper.getResponsiveSize(context, widget.size);

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Positioned(
          left: widget.position.dx - responsiveSize / 2,
          top: widget.position.dy - responsiveSize / 2,
          child: Opacity(
            opacity: _animation.value,
            child: Container(
              width: responsiveSize,
              height: responsiveSize,
              decoration: BoxDecoration(
                color: widget.color.withOpacity(0.8),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: widget.color.withOpacity(0.5),
                    blurRadius: ResponsiveHelper.getResponsiveSize(context, 10.0),
                    spreadRadius: ResponsiveHelper.getResponsiveSize(context, 2.0),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// Game Area Container
class GameAreaContainer extends StatelessWidget {
  final List<Widget> children;

  const GameAreaContainer({
    Key? key,
    required this.children,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Calculate available space for game area
    final screenHeight = MediaQuery.of(context).size.height;
    final topPadding = MediaQuery.of(context).padding.top;
    final headerHeight = 120.0; // Approximate header height
    final scoreHeight = 80.0; // Approximate score panel height
    final instructionHeight = 60.0; // Approximate instruction height
    final bottomHeight = 100.0; // Bottom info panel
    final safetyMargin = 40.0; // Extra safety margin

    final availableHeight = screenHeight - topPadding - headerHeight - scoreHeight - instructionHeight - bottomHeight - safetyMargin;
    final minHeight = math.max(availableHeight, 300.0); // Minimum height

    return Container(
      height: minHeight,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        children: children,
      ),
    );
  }
}

// Main Level Fourteen Page
class LevelFourteenPage extends StatefulWidget {
  const LevelFourteenPage({Key? key}) : super(key: key);

  @override
  State<LevelFourteenPage> createState() => _LevelFourteenPageState();
}

class _LevelFourteenPageState extends State<LevelFourteenPage>
    with TickerProviderStateMixin {

  // Animation controllers
  late AnimationController _backgroundController;
  late AnimationController _gameController;
  late Animation<double> _backgroundAnimation;
  late Animation<double> _gameAnimation;

  // Timer and game state
  Timer? _gameTimer;
  int _remainingSeconds = 90;
  double _timerProgress = 1.0;
  DateTime? _gameStartTime;

  // Game state
  List<ShapeData> _allShapes = [];
  List<ShapeData> _targetShapes = [];
  List<ShapeData> _matchedShapes = [];
  int _score = 0;
  int _targetScore = 100;
  int _attempts = 0;
  bool _isGameActive = true;
  bool _gameCompleted = false;
  List<GalaxyParticle> _particles = [];
  int _roundsCompleted = 0;
  int _perfectStreaks = 0;

  // Shape positions for scrambling
  List<Offset> _shapePositions = [];
  bool _isInitialized = false;
  bool _layoutReady = false;

  @override
  void initState() {
    super.initState();
    _initializeLevelManager();
    _initializeAnimations();
    _initializeGameData();
    _gameStartTime = LevelManager.startLevel();

    // Delay game start until after first build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _layoutReady = true;
      _startGame();
    });
  }

  void _initializeLevelManager() async {
    await LevelManager.initialize();
  }

  void _startGame() {
    if (_layoutReady && mounted) {
      _generateNewRound();
      _startGameTimer();
    }
  }

  void _initializeAnimations() {
    _backgroundController = AnimationController(
      duration: Duration(seconds: 20),
      vsync: this,
    );

    _gameController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    _backgroundAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      _backgroundController,
    );

    _gameAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _gameController, curve: Curves.elasticOut),
    );

    _backgroundController.repeat();
    _gameController.forward();
  }

  void _initializeGameData() {
    // Generate all available shapes
    _allShapes = [
      ShapeData(type: ShapeType.circle, color: Colors.red.shade400, name: 'Circle'),
      ShapeData(type: ShapeType.square, color: Colors.blue.shade400, name: 'Square'),
      ShapeData(type: ShapeType.triangle, color: Colors.green.shade400, name: 'Triangle'),
      ShapeData(type: ShapeType.rectangle, color: Colors.orange.shade400, name: 'Rectangle'),
      ShapeData(type: ShapeType.diamond, color: Colors.purple.shade400, name: 'Diamond'),
      ShapeData(type: ShapeType.heart, color: Colors.pink.shade400, name: 'Heart'),
      ShapeData(type: ShapeType.star, color: Colors.yellow.shade400, name: 'Star'),
      ShapeData(type: ShapeType.pentagon, color: Colors.teal.shade400, name: 'Pentagon'),
      ShapeData(type: ShapeType.hexagon, color: Colors.indigo.shade400, name: 'Hexagon'),
      ShapeData(type: ShapeType.oval, color: Colors.cyan.shade400, name: 'Oval'),
      ShapeData(type: ShapeType.semicircle, color: Colors.lime.shade400, name: 'Semi-Circle'),
      ShapeData(type: ShapeType.trapezoid, color: Colors.amber.shade400, name: 'Trapezoid'),
    ];
  }

  void _generateNewRound() {
    if (!_isGameActive || !_layoutReady || !mounted) return;

    // Get optimal shape count for device
    final shapeCount = ResponsiveHelper.getOptimalShapeCount(context);

    final shuffled = List<ShapeData>.from(_allShapes)..shuffle();
    _targetShapes = shuffled.take(shapeCount).toList();
    _matchedShapes.clear();

    print('Generating ${_targetShapes.length} shapes'); // Debug

    // Generate smart positions for target shapes
    _generateSmartShapePositions();

    if (mounted) {
      setState(() {});
    }
  }

  void _generateSmartShapePositions() {
    if (!_layoutReady || !mounted) return;

    _shapePositions.clear();
    final random = math.Random();
    final screenSize = MediaQuery.of(context).size;
    final shapeSize = ResponsiveHelper.getShapeSize(context);
    final minDistance = ResponsiveHelper.getMinDistance(context);
    final halfSize = shapeSize / 2;

    print('Screen size: ${screenSize.width} x ${screenSize.height}'); // Debug
    print('Shape size: $shapeSize, Min distance: $minDistance'); // Debug

    // Calculate safe area boundaries with more precise measurements
    final topPadding = MediaQuery.of(context).padding.top;
    final safeTop = topPadding + 200; // More generous top margin
    final safeBottom = 140; // Bottom info panel
    final safeLeft = halfSize + 15;
    final safeRight = screenSize.width - halfSize - 15;

    // Available area for shapes
    final availableHeight = screenSize.height - safeTop - safeBottom;
    final availableWidth = safeRight - safeLeft;

    print('Safe area - Top: $safeTop, Bottom: $safeBottom, Available: ${availableWidth}x$availableHeight'); // Debug

    // Always use grid-based positioning for mobile reliability
    _generateGridBasedPositions(safeLeft, safeTop, availableWidth, availableHeight, shapeSize);
  }

  void _generateGridBasedPositions(double safeLeft, double safeTop, double availableWidth, double availableHeight, double shapeSize) {
    final shapeCount = _targetShapes.length;

    // Calculate grid dimensions
    int cols = math.sqrt(shapeCount).ceil();
    if (cols < 2) cols = 2;
    if (cols > 3) cols = 3; // Maximum 3 columns for mobile

    int rows = (shapeCount / cols).ceil();

    final cellWidth = availableWidth / cols;
    final cellHeight = availableHeight / rows;

    print('Grid: ${cols}x$rows, Cell: ${cellWidth}x$cellHeight'); // Debug

    for (int i = 0; i < shapeCount; i++) {
      final row = i ~/ cols;
      final col = i % cols;

      // Add some randomness within each cell for natural look
      final random = math.Random(i + DateTime.now().millisecondsSinceEpoch);
      final maxOffset = math.min(cellWidth * 0.2, cellHeight * 0.2);
      final offsetX = (random.nextDouble() - 0.5) * maxOffset;
      final offsetY = (random.nextDouble() - 0.5) * maxOffset;

      final x = safeLeft + col * cellWidth + cellWidth / 2 + offsetX;
      final y = safeTop + row * cellHeight + cellHeight / 2 + offsetY;

      // Ensure position is within bounds
      final clampedX = x.clamp(safeLeft, safeLeft + availableWidth);
      final clampedY = y.clamp(safeTop, safeTop + availableHeight);

      final position = Offset(clampedX, clampedY);
      _shapePositions.add(position);

      print('Shape $i positioned at: $position'); // Debug
    }
  }

  void _startGameTimer() {
    _gameTimer?.cancel(); // Cancel any existing timer
    _gameTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0 && _isGameActive && !_gameCompleted && mounted) {
        setState(() {
          _remainingSeconds--;
          _timerProgress = _remainingSeconds / 90.0;
        });

        // Warning sounds
        if (_remainingSeconds == 30 || _remainingSeconds == 10) {
          LevelManager.onWrongAction();
        }
      } else {
        _endGame(false);
      }
    });
  }

  void _onShapeMatched(ShapeData shape, Offset position) {
    if (!_isGameActive || _gameCompleted || !mounted) return;

    _attempts++;
    LevelManager.onCorrectAction();

    setState(() {
      if (!_matchedShapes.any((s) => s.type == shape.type)) {
        _matchedShapes.add(shape);
        _score += 10;

        // Add responsive particle effect
        _particles.add(GalaxyParticle(
          position: position,
          color: shape.color,
          size: ResponsiveHelper.getResponsiveSize(context, 15.0),
        ));

        print('Matched: ${shape.name}, Progress: ${_matchedShapes.length}/${_targetShapes.length}'); // Debug

        // Check if round completed
        if (_matchedShapes.length == _targetShapes.length) {
          _completeRound();
        }
      }
    });

    // Remove particle after animation
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _particles.removeWhere((particle) => particle.position == position);
        });
      }
    });
  }

  void _completeRound() {
    _roundsCompleted++;
    _score += 25; // Bonus for completing round

    // Check if it's a perfect round (all shapes matched quickly)
    if (_matchedShapes.length == _targetShapes.length) {
      _perfectStreaks++;
    }

    LevelManager.onLevelSuccess();

    // Add bonus particles
    final screenCenter = Offset(
      MediaQuery.of(context).size.width / 2,
      MediaQuery.of(context).size.height / 2,
    );

    for (int i = 0; i < 6; i++) {
      _particles.add(GalaxyParticle(
        position: Offset(
          screenCenter.dx + (i - 3) * ResponsiveHelper.getResponsiveSize(context, 20.0),
          screenCenter.dy,
        ),
        color: Colors.cyan,
        size: ResponsiveHelper.getResponsiveSize(context, 15.0),
      ));
    }

    print('Round completed! Score: $_score, Rounds: $_roundsCompleted'); // Debug

    // Check win condition
    if (_score >= _targetScore) {
      _endGame(true);
    } else {
      // Start new round after delay
      Future.delayed(Duration(seconds: 1), () {
        if (_isGameActive && mounted) {
          _generateNewRound();
        }
      });
    }
  }

  void _endGame(bool won) {
    if (!mounted) return;

    setState(() {
      _isGameActive = false;
      _gameCompleted = true;
    });

    _gameTimer?.cancel();

    // Create level result for LevelManager
    final result = LevelManager.buildTimedLevelResult(
      levelNumber: 14,
      startTime: _gameStartTime!,
      attempts: _attempts,
      score: _score,
      maxScore: _targetScore,
      targetCount: _targetShapes.length * _roundsCompleted,
      matchedCount: _score ~/ 10, // Each match gives 10 points
      isPerfect: won && _score >= _targetScore * 1.2, // Perfect if exceeded target by 20%
      timeLimit: 90,
      roundsCompleted: _roundsCompleted,
      perfectStreaks: _perfectStreaks,
    );

    // Finish level with LevelManager
    LevelManager.finishLevel(context, result, showDialog: false);

    if (won) {
      _showWinDialog();
    } else {
      _showLoseDialog();
    }
  }

  void _showWinDialog() {
    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          margin: ResponsiveHelper.getResponsivePadding(context, 20.0),
          padding: ResponsiveHelper.getResponsivePadding(context, 24.0),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF6C63FF),
                Color(0xFF4C46CC),
                Color(0xFF3D37AA),
              ],
            ),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.cyan, width: 3),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 15,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Enhanced Mascot Display
              Container(
                height: 100,
                width: 100,
                child: LevelManager.buildEnhancedMascotDisplay(
                  size: 80,
                  showAccessories: true,
                  showBackground: false,
                  isInteractive: false,
                ),
              ),

              SizedBox(height: 16),

              Text(
                'COSMIC VICTORY!',
                style: TextStyle(
                  fontSize: ResponsiveHelper.getFontSize(context, 28.0),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: Colors.black26,
                      offset: Offset(0, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 12),

              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  'You mastered the galaxy shapes!',
                  style: TextStyle(
                    fontSize: ResponsiveHelper.getFontSize(context, 18.0),
                    color: Colors.cyan,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              SizedBox(height: 20),

              // Performance Stats
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildDialogStat('Score', '$_score'),
                    _buildDialogStat('Rounds', '$_roundsCompleted'),
                    _buildDialogStat('Time', '${90 - _remainingSeconds}s'),
                  ],
                ),
              ),

              SizedBox(height: 24),

              // Continue Button
              Container(
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFF6B6B), Color(0xFFEE5A52)],
                  ),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFFFF6B6B).withOpacity(0.4),
                      blurRadius: 15,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop(true);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: Text(
                    'Continue Adventure!',
                    style: TextStyle(
                      fontSize: ResponsiveHelper.getFontSize(context, 18.0),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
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

  Widget _buildDialogStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: ResponsiveHelper.getFontSize(context, 20.0),
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: ResponsiveHelper.getFontSize(context, 14.0),
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  void _showLoseDialog() {
    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          margin: ResponsiveHelper.getResponsivePadding(context, 20.0),
          padding: ResponsiveHelper.getResponsivePadding(context, 24.0),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.red.shade700, Colors.orange.shade700],
            ),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.red.withOpacity(0.7), width: 3),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 15,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Mascot Display
              Container(
                height: 100,
                width: 100,
                child: LevelManager.buildEnhancedMascotDisplay(
                  size: 80,
                  showAccessories: true,
                  showBackground: false,
                  isInteractive: false,
                ),
              ),

              SizedBox(height: 16),

              Text(
                'TIME\'S UP!',
                style: TextStyle(
                  fontSize: ResponsiveHelper.getFontSize(context, 24.0),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 12),

              Text(
                'The galaxy awaits your return!',
                style: TextStyle(
                  fontSize: ResponsiveHelper.getFontSize(context, 18.0),
                  color: Colors.orange.shade100,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 16),

              Text(
                'Score: $_score / $_targetScore',
                style: TextStyle(
                  fontSize: ResponsiveHelper.getFontSize(context, 18.0),
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade600,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(
                        'Exit',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: ResponsiveHelper.getFontSize(context, 16.0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        _restartGame();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade600,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(
                        'Try Again',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: ResponsiveHelper.getFontSize(context, 16.0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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

  void _restartGame() {
    setState(() {
      _remainingSeconds = 90;
      _timerProgress = 1.0;
      _score = 0;
      _attempts = 0;
      _roundsCompleted = 0;
      _perfectStreaks = 0;
      _isGameActive = true;
      _gameCompleted = false;
      _matchedShapes.clear();
      _particles.clear();
      _shapePositions.clear();
    });

    _gameStartTime = LevelManager.startLevel();
    _generateNewRound();
    _startGameTimer();
  }

  AudioPlayer? _bgAudioPlayer;   // ✅ declare background audio player
  AudioPlayer? _sfxAudioPlayer;  // ✅ declare sound effects audio player

  @override
  void dispose() {
    _gameTimer?.cancel();
    _bgAudioPlayer?.dispose();
    _sfxAudioPlayer?.dispose();
    _backgroundController?.dispose();
    _gameController?.dispose();
    super.dispose();
  }

  Widget _buildResponsiveHeader() {
    final isTablet = ResponsiveHelper.isTablet(context);
    final isSmall = ResponsiveHelper.isVerySmallScreen(context);
    final headerFontSize = ResponsiveHelper.getFontSize(context, isSmall ? 16.0 : isTablet ? 24.0 : 20.0);

    return Container(
      padding: ResponsiveHelper.getResponsivePadding(context, isSmall ? 12.0 : 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Back button
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  Colors.purple.withOpacity(0.3),
                  Colors.blue.withOpacity(0.2),
                  Colors.transparent,
                ],
              ),
              borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 15.0)),
              border: Border.all(
                  color: Colors.cyan.withOpacity(0.5),
                  width: ResponsiveHelper.getResponsiveSize(context, 2.0)
              ),
            ),
            child: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: ResponsiveHelper.getResponsiveSize(context, isSmall ? 24.0 : 28.0),
              ),
            ),
          ),

          // Level Title
          Expanded(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 8),
              padding: ResponsiveHelper.getResponsiveSymmetricPadding(context, 16.0, isSmall ? 8.0 : 12.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.purple.shade600.withOpacity(0.8),
                    Colors.blue.shade600.withOpacity(0.8),
                  ],
                ),
                borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 25.0)),
                border: Border.all(
                    color: Colors.cyan.withOpacity(0.7),
                    width: ResponsiveHelper.getResponsiveSize(context, 2.0)
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withOpacity(0.3),
                    blurRadius: ResponsiveHelper.getResponsiveSize(context, 10.0),
                    spreadRadius: ResponsiveHelper.getResponsiveSize(context, 2.0),
                  ),
                ],
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  isSmall ? 'GALAXY QUEST' : '🌌 GALAXY QUEST 🌌',
                  style: TextStyle(
                    fontSize: headerFontSize,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
          ),

          // Timer
          GalaxyTimer(
            remainingSeconds: _remainingSeconds,
            progress: _timerProgress,
          ),
        ],
      ),
    );
  }

  Widget _buildResponsiveScorePanel() {
    final screenHeight = MediaQuery.of(context).size.height;
    final isCompactScreen = screenHeight < 700;
    final isVerySmall = ResponsiveHelper.isVerySmallScreen(context);

    return Container(
      margin: ResponsiveHelper.getResponsiveSymmetricPadding(
          context,
          isVerySmall ? 12.0 : 20.0,
          isCompactScreen ? 6.0 : 10.0
      ),
      padding: ResponsiveHelper.getResponsiveSymmetricPadding(
          context,
          isVerySmall ? 12.0 : 16.0,
          isCompactScreen ? 6.0 : 16.0
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.indigo.withOpacity(0.3),
            Colors.purple.withOpacity(0.2),
          ],
        ),
        borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 20.0)),
        border: Border.all(
            color: Colors.cyan.withOpacity(0.3),
            width: ResponsiveHelper.getResponsiveSize(context, 1.0)
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildScoreItem('SCORE', '$_score', Colors.cyan, isCompactScreen || isVerySmall),
          _buildVerticalDivider(isVerySmall),
          _buildScoreItem('TARGET', '$_targetScore', Colors.cyan, isCompactScreen || isVerySmall),
          _buildVerticalDivider(isVerySmall),
          _buildScoreItem('MATCHED', '${_matchedShapes.length}/${_targetShapes.length}', Colors.cyan, isCompactScreen || isVerySmall),
        ],
      ),
    );
  }

  Widget _buildScoreItem(String label, String value, Color color, [bool isCompact = false]) {
    return Flexible(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: ResponsiveHelper.getFontSize(context, isCompact ? 9.0 : 12.0),
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontSize: ResponsiveHelper.getFontSize(context, isCompact ? 16.0 : 24.0),
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalDivider([bool isSmall = false]) {
    return Container(
      width: ResponsiveHelper.getResponsiveSize(context, isSmall ? 1.5 : 2.0),
      height: ResponsiveHelper.getResponsiveSize(context, isSmall ? 30.0 : 40.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.cyan, Colors.purple],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
    );
  }

  Widget _buildResponsiveInstructions() {
    final screenHeight = MediaQuery.of(context).size.height;
    final isCompactScreen = screenHeight < 700;
    final isVerySmall = ResponsiveHelper.isVerySmallScreen(context);

    return Container(
      margin: ResponsiveHelper.getResponsiveSymmetricPadding(
          context,
          isVerySmall ? 12.0 : 20.0,
          isCompactScreen ? 3.0 : 8.0
      ),
      padding: ResponsiveHelper.getResponsiveSymmetricPadding(
          context,
          12.0,
          isCompactScreen ? 4.0 : 12.0
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.blue.withOpacity(0.2),
            Colors.purple.withOpacity(0.2),
          ],
        ),
        borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 15.0)),
        border: Border.all(
            color: Colors.cyan.withOpacity(0.3),
            width: ResponsiveHelper.getResponsiveSize(context, 1.0)
        ),
      ),
      child: Text(
        isVerySmall
            ? '🚀 Tap shapes to collect them! 🚀'
            : '🚀 Tap shapes to collect them! Match all shapes in each round to progress! 🚀',
        style: TextStyle(
          color: Colors.white,
          fontSize: ResponsiveHelper.getFontSize(context, isCompactScreen ? 12.0 : 16.0),
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.center,
        maxLines: isCompactScreen ? 2 : null,
        overflow: isCompactScreen ? TextOverflow.ellipsis : null,
      ),
    );
  }

  Widget _buildCompactBottomInfo() {
    final screenHeight = MediaQuery.of(context).size.height;
    final isCompactScreen = screenHeight < 700;
    final isVerySmall = ResponsiveHelper.isVerySmallScreen(context);

    return Container(
      margin: ResponsiveHelper.getResponsiveSymmetricPadding(
          context,
          isVerySmall ? 12.0 : 20.0,
          isCompactScreen ? 6.0 : 20.0
      ),
      padding: ResponsiveHelper.getResponsiveSymmetricPadding(
          context,
          isVerySmall ? 12.0 : 16.0,
          isCompactScreen ? 6.0 : 16.0
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.indigo.withOpacity(0.4),
            Colors.purple.withOpacity(0.3),
          ],
        ),
        borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 20.0)),
        border: Border.all(
            color: Colors.cyan.withOpacity(0.4),
            width: ResponsiveHelper.getResponsiveSize(context, 2.0)
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildCompactInfoItem('⭐', 'Stars', '${_score ~/ 10}', isCompactScreen || isVerySmall),
          _buildCompactInfoItem('🎯', 'Rounds', '$_roundsCompleted', isCompactScreen || isVerySmall),
          _buildCompactInfoItem('⚡', 'Speed', '${90 - _remainingSeconds}s', isCompactScreen || isVerySmall),
        ],
      ),
    );
  }

  Widget _buildCompactInfoItem(String icon, String label, String value, bool isCompact) {
    return Flexible(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            icon,
            style: TextStyle(
                fontSize: ResponsiveHelper.getFontSize(context, isCompact ? 16.0 : 24.0)
            ),
          ),
          SizedBox(height: ResponsiveHelper.getResponsiveSize(context, isCompact ? 1.0 : 4.0)),
          Text(
            label,
            style: TextStyle(
              color: Colors.cyan,
              fontSize: ResponsiveHelper.getFontSize(context, isCompact ? 9.0 : 12.0),
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontSize: ResponsiveHelper.getFontSize(context, isCompact ? 11.0 : 16.0),
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  List<Widget> _buildTargetShapes() {
    if (_targetShapes.isEmpty || _shapePositions.length != _targetShapes.length) {
      print('No shapes to display - targets: ${_targetShapes.length}, positions: ${_shapePositions.length}'); // Debug
      return [];
    }

    final shapeSize = ResponsiveHelper.getShapeSize(context);
    final halfSize = shapeSize / 2;

    print('Building ${_targetShapes.length} target shapes with size $shapeSize'); // Debug

    return List.generate(_targetShapes.length, (index) {
      final shape = _targetShapes[index];
      final position = _shapePositions[index];
      final isMatched = _matchedShapes.any((s) => s.type == shape.type);

      if (isMatched) {
        return SizedBox.shrink(); // Don't show matched shapes
      }

      return Positioned(
        left: position.dx - halfSize,
        top: position.dy - halfSize,
        child: GestureDetector(
          onTap: () {
            print('Shape tapped: ${shape.name} at $position'); // Debug
            _onShapeMatched(shape, position);
          },
          child: AnimatedBuilder(
            animation: _backgroundController,
            builder: (context, child) {
              // Floating animation
              double float = math.sin(_backgroundAnimation.value * math.pi * 2 + index) * 6;

              return Transform.translate(
                offset: Offset(0, float),
                child: Container(
                  width: shapeSize,
                  height: shapeSize,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 15.0)),
                    boxShadow: [
                      BoxShadow(
                        color: shape.color.withOpacity(0.6),
                        blurRadius: ResponsiveHelper.getResponsiveSize(context, 12.0),
                        spreadRadius: ResponsiveHelper.getResponsiveSize(context, 2.0),
                      ),
                    ],
                  ),
                  child: AnimatedScale(
                    scale: _isGameActive ? 1.0 : 0.8,
                    duration: Duration(milliseconds: 300),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 12.0)),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 2,
                        ),
                      ),
                      child: CustomPaint(
                        painter: ShapePainter(
                          shapeType: shape.type,
                          color: shape.color,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Galaxy Background
          AnimatedBuilder(
            animation: _backgroundAnimation,
            builder: (context, child) {
              return Container(
                width: double.infinity,
                height: double.infinity,
                child: CustomPaint(
                  painter: GalaxyBackgroundPainter(
                    animation: _backgroundAnimation.value,
                  ),
                ),
              );
            },
          ),

          // Game UI
          SafeArea(
            child: Column(
              children: [
                // Header
                _buildResponsiveHeader(),

                // Score and Progress
                _buildResponsiveScorePanel(),

                // Instructions
                _buildResponsiveInstructions(),

                // Game Area
                Expanded(
                  child: GameAreaContainer(
                    children: [
                      // Target Shapes
                      AnimatedBuilder(
                        animation: _gameAnimation,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _gameAnimation.value,
                            child: Stack(
                              children: [
                                ..._buildTargetShapes(),
                                ..._particles,
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                // Bottom Info Panel
                _buildCompactBottomInfo(),
              ],
            ),
          ),

          // Game Over Overlay
          if (!_isGameActive && _gameCompleted)
            Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black.withOpacity(0.5),
              child: Center(
                child: Container(
                  margin: ResponsiveHelper.getResponsivePadding(context, 20.0),
                  padding: ResponsiveHelper.getResponsivePadding(context, 20.0),
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      colors: [
                        Colors.purple.withOpacity(0.9),
                        Colors.blue.withOpacity(0.8),
                        Colors.indigo.withOpacity(0.7),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(ResponsiveHelper.getResponsiveSize(context, 25.0)),
                    border: Border.all(
                        color: Colors.cyan,
                        width: ResponsiveHelper.getResponsiveSize(context, 3.0)
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _score >= _targetScore ? '🌌 MISSION COMPLETE! 🌌' : '⏰ TIME UP! ⏰',
                        style: TextStyle(
                          fontSize: ResponsiveHelper.getFontSize(context, 24.0),
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: ResponsiveHelper.getResponsiveSize(context, 20.0)),
                      Text(
                        'Final Score: $_score',
                        style: TextStyle(
                          fontSize: ResponsiveHelper.getFontSize(context, 20.0),
                          fontWeight: FontWeight.bold,
                          color: Colors.yellow,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
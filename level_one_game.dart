import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
import 'dart:math' as math;
import 'game_components.dart';
import '../core/level_manager.dart';

// Simplified background painter for cleaner look
class ModernBackgroundPainter extends CustomPainter {
  final double animation;

  ModernBackgroundPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    // Draw subtle floating elements
    _drawFloatingElements(canvas, size);
  }

  void _drawFloatingElements(Canvas canvas, Size size) {
    final elements = [
      {'x': size.width * 0.1, 'y': size.height * 0.15, 'size': 20.0, 'color': Colors.pink.withOpacity(0.3)},
      {'x': size.width * 0.9, 'y': size.height * 0.25, 'size': 15.0, 'color': Colors.cyan.withOpacity(0.3)},
      {'x': size.width * 0.15, 'y': size.height * 0.8, 'size': 25.0, 'color': Colors.yellow.withOpacity(0.3)},
      {'x': size.width * 0.85, 'y': size.height * 0.75, 'size': 18.0, 'color': Colors.green.withOpacity(0.3)},
      {'x': size.width * 0.5, 'y': size.height * 0.1, 'size': 12.0, 'color': Colors.purple.withOpacity(0.3)},
    ];

    for (int i = 0; i < elements.length; i++) {
      final element = elements[i];
      double animOffset = math.sin(animation * 0.5 + i * 2) * 10;

      double x = element['x']! as double;
      double y = (element['y']! as double) + animOffset;
      double elementSize = element['size']! as double;
      Color color = element['color']! as Color;

      // Draw circles and hearts
      if (i % 2 == 0) {
        canvas.drawCircle(Offset(x, y), elementSize, Paint()..color = color);
      } else {
        _drawHeart(canvas, Offset(x, y), elementSize, color);
      }
    }
  }

  void _drawHeart(Canvas canvas, Offset center, double size, Color color) {
    final paint = Paint()..color = color;
    final path = Path();

    final heartSize = size * 0.8;
    path.moveTo(center.dx, center.dy + heartSize * 0.3);

    path.cubicTo(
        center.dx - heartSize * 0.5, center.dy - heartSize * 0.3,
        center.dx - heartSize, center.dy + heartSize * 0.1,
        center.dx, center.dy + heartSize * 0.7
    );

    path.cubicTo(
        center.dx + heartSize, center.dy + heartSize * 0.1,
        center.dx + heartSize * 0.5, center.dy - heartSize * 0.3,
        center.dx, center.dy + heartSize * 0.3
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class LevelOneGame extends StatefulWidget {
  final bool musicMuted;
  final bool sfxMuted;

  const LevelOneGame({
    Key? key,
    required this.musicMuted,
    required this.sfxMuted,
  }) : super(key: key);

  @override
  _LevelOneGameState createState() => _LevelOneGameState();
}

class _LevelOneGameState extends State<LevelOneGame>
    with TickerProviderStateMixin {
  List<ShapeData> targetShapes = [];
  List<ShapeData> availableShapes = [];
  List<ShapeData> matchedShapes = [];
  AudioPlayer sfxPlayer = AudioPlayer();
  late ConfettiController _confettiController;
  MascotState mascotState = MascotState.idle;
  MascotType currentMascot = MascotType.monkey;

  late DateTime _levelStartTime;
  int _attempts = 0;

  late AnimationController _buttonAnimController;
  late Animation<double> _buttonScaleAnimation;
  late AnimationController _backgroundController;
  late Animation<double> _backgroundAnimation;

  @override
  void initState() {
    super.initState();
    _initializeLevel();
    _confettiController = ConfettiController(duration: Duration(seconds: 3));

    _levelStartTime = LevelManager.startLevel();

    _buttonAnimController = AnimationController(
      duration: Duration(milliseconds: 150),
      vsync: this,
    );
    _buttonScaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _buttonAnimController, curve: Curves.easeInOut),
    );

    _backgroundController = AnimationController(
      duration: Duration(seconds: 15),
      vsync: this,
    )..repeat();

    _backgroundAnimation = Tween<double>(begin: 0.0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _backgroundController, curve: Curves.linear),
    );

    _playSound('level_start.wav');
  }

  void _initializeLevel() {
    // Level 1: Circle and Triangle targets (only 2 shapes)
    targetShapes = [
      ShapeData(
        type: ShapeType.circle,
        color: Color(0xFFFF5722), // Orange-red
        name: "Circle",
      ),
      ShapeData(
        type: ShapeType.triangle,
        color: Color(0xFF4CAF50), // Green
        name: "Triangle",
      ),
    ];

    // Only make Circle and Triangle available for Level 1
    availableShapes = [
      ShapeData(
        type: ShapeType.circle,
        color: Color(0xFFFF5722),
        name: "Circle",
      ),
      ShapeData(
        type: ShapeType.triangle,
        color: Color(0xFF4CAF50),
        name: "Triangle",
      ),
    ];

    print("Initialized shapes - Target: ${targetShapes.length}, Available: ${availableShapes.length}");
  }

  @override
  void dispose() {
    sfxPlayer.dispose();
    _confettiController.dispose();
    _buttonAnimController.dispose();
    _backgroundController.dispose();
    super.dispose();
  }

  void _playSound(String soundFile) async {
    if (!widget.sfxMuted) {
      await sfxPlayer.play(AssetSource('sounds/$soundFile'));
    }
  }

  void _onShapeDragStarted() {
    // LevelManager.onCorrectAction(); // This is typically not an action until a match is attempted.
  }

  void _onShapeMatched(ShapeData shape) {
    setState(() {
      matchedShapes.add(shape);
      mascotState = MascotState.correct;
    });

    LevelManager.onCorrectAction();
    _playSound('correct.wav');

    Future.delayed(Duration(milliseconds: 1000), () {
      if (mounted) setState(() => mascotState = MascotState.idle);
    });

    if (matchedShapes.length == targetShapes.length) {
      _onLevelComplete();
    }
  }

  void _onWrongMatch(ShapeData shape) {
    setState(() => mascotState = MascotState.wrong);

    LevelManager.onWrongAction();
    _attempts++;
    _playSound('wrong.wav');

    Future.delayed(Duration(milliseconds: 1000), () {
      if (mounted) setState(() => mascotState = MascotState.idle);
    });
  }

  void _onLevelComplete() {
    setState(() => mascotState = MascotState.celebrate);

    LevelManager.onLevelSuccess();
    _confettiController.play();
    _playSound('success.wav');

    final result = LevelManager.buildBasicLevelResult(
      levelNumber: 1,
      startTime: _levelStartTime,
      attempts: _attempts,
      matchedCount: matchedShapes.length,
      targetCount: targetShapes.length,
      isPerfect: _attempts == 0,
    );

    Future.delayed(Duration(seconds: 2), () async {
      await LevelManager.finishLevel(context, result);
    });
  }

  void _restartLevel() {
    setState(() {
      matchedShapes.clear();
      mascotState = MascotState.idle;
      _attempts = 0;
    });
    _initializeLevel();
    _levelStartTime = LevelManager.startLevel();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFF3E0), // Very light orange
              Color(0xFFFCE4EC), // Very light pink
              Color(0xFFF3E5F5), // Very light purple
              Color(0xFFE8F5E8), // Very light green
            ],
          ),
        ),
        child: Stack(
          children: [
            // Subtle animated background
            AnimatedBuilder(
              animation: _backgroundAnimation,
              builder: (context, child) {
                return CustomPaint(
                  painter: ModernBackgroundPainter(animation: _backgroundAnimation.value),
                  size: Size.infinite,
                );
              },
            ),

            SafeArea(
              child: Column(
                children: [
                  _buildHeader(screenSize),
                  _buildGameTitle(screenSize),
                  Expanded(flex: 3, child: _buildTargetArea(screenSize)),
                  Expanded(flex: 2, child: _buildShapeTray(screenSize)),
                ],
              ),
            ),
            _buildMascot(screenSize),
            _buildConfetti(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(Size screenSize) {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Row(
        children: [
          _buildHeaderButton(
            icon: Icons.home,
            onPressed: () => Navigator.pop(context),
            screenSize: screenSize,
            color: Color(0xFFFF8A65),
          ),
          Spacer(),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.orange.withOpacity(0.3), width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withOpacity(0.1),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Buddy Bear',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF8D6E63),
                  ),
                ),
              ],
            ),
          ),
          Spacer(),
          _buildHeaderButton(
            icon: Icons.refresh,
            onPressed: _restartLevel,
            screenSize: screenSize,
            color: Color(0xFFFFB74D),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderButton({
    required IconData icon,
    required VoidCallback onPressed,
    required Size screenSize,
    required Color color,
  }) {
    return AnimatedBuilder(
      animation: _buttonScaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _buttonScaleAnimation.value,
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.3),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  _buttonAnimController.forward().then((_) => _buttonAnimController.reverse());
                  onPressed();
                },
                borderRadius: BorderRadius.circular(25),
                child: Icon(icon, color: Colors.white, size: 28),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGameTitle(Size screenSize) {
    // 🔧 FIXED: Mobile responsive title with proper overflow handling
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12), // Reduced horizontal padding
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFF6B6B), Color(0xFFFFE066)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.2),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Star emoji with responsive sizing
          Text(
            '⭐',
            style: TextStyle(
              fontSize: screenSize.width < 400 ? 20 : 28, // Responsive star size
            ),
          ),
          SizedBox(width: screenSize.width < 400 ? 8 : 12), // Responsive spacing

          // Flexible text that adapts to screen size
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown, // Scale down if needed
              child: Text(
                screenSize.width < 400
                    ? 'Level 1 - Match Shapes!' // Shorter text for small screens
                    : 'Level 1 - Match 2 Shapes!', // Full text for larger screens
                style: TextStyle(
                  color: Colors.white,
                  fontSize: screenSize.width < 400 ? 18 : 22, // Responsive font size
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis, // Fallback overflow handling
                maxLines: 1,
              ),
            ),
          ),

          SizedBox(width: screenSize.width < 400 ? 8 : 12), // Responsive spacing
          Text(
            '⭐',
            style: TextStyle(
              fontSize: screenSize.width < 400 ? 20 : 28, // Responsive star size
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTargetArea(Size screenSize) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.orange.withOpacity(0.2), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 🔧 FIXED: Responsive instruction text
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              screenSize.width < 400
                  ? '🎯 Drop shapes here! 🎯' // Shorter text for small screens
                  : '🎯 Drop 2 shapes here! 🎯', // Full text for larger screens
              style: TextStyle(
                fontSize: screenSize.width < 400 ? 16 : 20, // Responsive font size
                fontWeight: FontWeight.w600,
                color: Color(0xFF666666),
              ),
            ),
          ),
          SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Only map target shapes, no empty slots needed for Level 1 (2 shapes)
              ...targetShapes.map((shape) {
                bool isMatched = matchedShapes.any((matched) => matched.type == shape.type);
                return ModernShapeTarget(
                  targetShape: shape,
                  isMatched: isMatched,
                  screenSize: screenSize,
                  onAccept: (droppedShape) {
                    if (droppedShape.type == shape.type) _onShapeMatched(shape);
                  },
                  onWillAccept: (droppedShape) {
                    // Only allow a correct shape if it hasn't been matched yet
                    bool alreadyMatched = matchedShapes.any((matched) => matched.type == shape.type);
                    if (alreadyMatched) return false; // Already matched, don't accept

                    if (droppedShape.type != shape.type) _onWrongMatch(droppedShape);
                    return true;
                  },
                );
              }).toList(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildShapeTray(Size screenSize) {
    return Container(
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFFF8A80),
            Color(0xFFFFAB40),
            Color(0xFFFFD54F),
            Color(0xFF81C784),
            Color(0xFF64B5F6),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.2),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // 🔧 FIXED: Responsive instruction text
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '🚀 Drag from here 🚀',
              style: TextStyle(
                fontSize: screenSize.width < 400 ? 16 : 18, // Responsive font size
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(height: 16),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: availableShapes.asMap().entries.map((entry) {
                int index = entry.key;
                ShapeData shape = entry.value;

                // Only allow dragging if the shape hasn't been matched yet
                bool isMatched = matchedShapes.any((matched) => matched.type == shape.type);

                return Opacity(
                  opacity: isMatched ? 0.4 : 1.0, // Dim matched shapes in tray
                  child: ModernDraggableShape(
                    key: ValueKey("draggable_${shape.type.name}_$index"),
                    shapeData: shape,
                    screenSize: screenSize,
                    onDragStarted: _onShapeDragStarted,
                    onDragEnd: () {},
                    isDraggable: !isMatched, // Prevent dragging if already matched
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMascot(Size screenSize) {
    return Positioned(
      bottom: screenSize.height * 0.05,
      right: screenSize.width * 0.05,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: Colors.pink.withOpacity(0.2), width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: AnimatedMascot(
          mascotType: currentMascot,
          state: mascotState,
          size: 70,
        ),
      ),
    );
  }

  Widget _buildConfetti() {
    return Align(
      alignment: Alignment.topCenter,
      child: ConfettiWidget(
        confettiController: _confettiController,
        blastDirectionality: BlastDirectionality.explosive,
        shouldLoop: false,
        colors: [Color(0xFF4CAF50), Color(0xFF2196F3), Color(0xFFFF9800), Color(0xFFE91E63), Color(0xFF9C27B0)],
      ),
    );
  }
}

// Modern clean shape target - with responsive sizing
class ModernShapeTarget extends StatefulWidget {
  final ShapeData targetShape;
  final bool isMatched;
  final Size screenSize;
  final void Function(ShapeData) onAccept;
  final bool Function(ShapeData)? onWillAccept;

  const ModernShapeTarget({
    Key? key,
    required this.targetShape,
    required this.isMatched,
    required this.screenSize,
    required this.onAccept,
    this.onWillAccept,
  }) : super(key: key);

  @override
  _ModernShapeTargetState createState() => _ModernShapeTargetState();
}

class _ModernShapeTargetState extends State<ModernShapeTarget>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 🔧 FIXED: Responsive target sizing
    final targetSize = widget.screenSize.width < 400 ? 80.0 : 100.0;
    final shapeSize = widget.screenSize.width < 400 ? 50.0 : 60.0;

    return DragTarget<ShapeData>(
      onWillAccept: (data) => widget.onWillAccept?.call(data!) ?? true,
      onAccept: (data) => widget.onAccept(data),
      builder: (context, candidateData, rejectedData) {
        return AnimatedBuilder(
          animation: _pulseAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: widget.isMatched ? 1.0 : _pulseAnimation.value,
              child: Container(
                width: targetSize,
                height: targetSize,
                decoration: BoxDecoration(
                  color: widget.isMatched
                      ? widget.targetShape.color
                      : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: widget.targetShape.color,
                    width: 4,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: widget.targetShape.color.withOpacity(0.2),
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: widget.isMatched
                    ? Center(
                  child: CustomPaint(
                    painter: ModernShapePainter(
                      shapeType: widget.targetShape.type,
                      color: Colors.white,
                    ),
                    size: Size(shapeSize, shapeSize),
                  ),
                )
                    : Center(
                  child: CustomPaint(
                    painter: ModernShapePainter(
                      shapeType: widget.targetShape.type,
                      color: widget.targetShape.color.withOpacity(0.3),
                    ),
                    size: Size(shapeSize, shapeSize),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// Modern draggable shape - with responsive sizing
class ModernDraggableShape extends StatefulWidget {
  final ShapeData shapeData;
  final Size screenSize;
  final VoidCallback onDragStarted;
  final VoidCallback onDragEnd;
  final bool isDraggable;

  const ModernDraggableShape({
    Key? key,
    required this.shapeData,
    required this.screenSize,
    required this.onDragStarted,
    required this.onDragEnd,
    this.isDraggable = true,
  }) : super(key: key);

  @override
  _ModernDraggableShapeState createState() => _ModernDraggableShapeState();
}

class _ModernDraggableShapeState extends State<ModernDraggableShape>
    with SingleTickerProviderStateMixin {
  bool _isDragging = false;

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: _isDragging ? 1.1 : 1.0,
      child: Draggable<ShapeData>(
        data: widget.shapeData,
        maxSimultaneousDrags: widget.isDraggable ? 1 : 0,
        onDragStarted: () {
          if (widget.isDraggable) {
            setState(() => _isDragging = true);
            widget.onDragStarted();
          }
        },
        onDragEnd: (details) {
          if (widget.isDraggable) {
            setState(() => _isDragging = false);
            widget.onDragEnd();
          }
        },
        feedback: Material(
          color: Colors.transparent,
          child: Transform.scale(
            scale: 1.2,
            child: _buildShapeContainer(isFloating: true),
          ),
        ),
        childWhenDragging: Opacity(
          opacity: 0.4,
          child: _buildShapeContainer(),
        ),
        child: _buildShapeContainer(),
      ),
    );
  }

  Widget _buildShapeContainer({bool isFloating = false}) {
    // 🔧 FIXED: Responsive draggable sizing
    final containerSize = widget.screenSize.width < 400 ? 75.0 : 90.0;
    final shapeSize = widget.screenSize.width < 400 ? 45.0 : 55.0;

    return Container(
      width: containerSize,
      height: containerSize,
      decoration: BoxDecoration(
        color: widget.shapeData.color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: widget.shapeData.color.withOpacity(isFloating ? 0.4 : 0.3),
            blurRadius: isFloating ? 16 : 8,
            offset: Offset(0, isFloating ? 8 : 4),
          ),
        ],
      ),
      child: Center(
        child: CustomPaint(
          painter: ModernShapePainter(
            shapeType: widget.shapeData.type,
            color: Colors.white,
          ),
          size: Size(shapeSize, shapeSize),
        ),
      ),
    );
  }
}

// Clean shape painter
class ModernShapePainter extends CustomPainter {
  final ShapeType shapeType;
  final Color color;

  ModernShapePainter({
    required this.shapeType,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2.5;

    switch (shapeType) {
      case ShapeType.circle:
        canvas.drawCircle(center, radius, paint);
        break;
      case ShapeType.triangle:
        final path = Path();
        path.moveTo(center.dx, center.dy - radius);
        path.lineTo(center.dx - radius * 0.866, center.dy + radius * 0.5);
        path.lineTo(center.dx + radius * 0.866, center.dy + radius * 0.5);
        path.close();
        canvas.drawPath(path, paint);
        break;
      case ShapeType.square:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: center, width: radius * 1.8, height: radius * 1.8),
            Radius.circular(2),
          ),
          paint,
        );
        break;
      case ShapeType.rectangle:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: center, width: radius * 2, height: radius * 1.2),
            Radius.circular(2),
          ),
          paint,
        );
        break;
      default:
        canvas.drawCircle(center, radius, paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
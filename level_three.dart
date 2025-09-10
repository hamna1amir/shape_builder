import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
import 'dart:math' as math;
import 'game_components.dart';
import '../core/level_manager.dart'; // ✅ Import Level Manager

class LevelThreePage extends StatefulWidget {
  final bool musicMuted;
  final bool sfxMuted;

  const LevelThreePage({
    Key? key,
    required this.musicMuted,
    required this.sfxMuted,
  }) : super(key: key);

  @override
  _LevelThreePageState createState() => _LevelThreePageState();
}

class _LevelThreePageState extends State<LevelThreePage>
    with TickerProviderStateMixin {
  late GameLevel currentLevel;
  List<ShapeData> matchedShapes = [];
  AudioPlayer sfxPlayer = AudioPlayer();
  late ConfettiController _confettiController;
  MascotState mascotState = MascotState.idle;
  MascotType currentMascot = MascotType.elephant;

  // ✅ Level Manager Integration Variables
  late DateTime _levelStartTime;
  int _attempts = 0;
  bool _isPerfectScore = true;

  late AnimationController _buttonAnimController;
  late AnimationController _backgroundAnimController;
  late AnimationController _pulseController;
  late Animation<double> _buttonScaleAnimation;
  late Animation<double> _backgroundAnimation;
  late Animation<double> _pulseAnimation;

  // Colorful box colors for different shape types with image paths
  final Map<ShapeType, Map<String, dynamic>> _shapeData = {
    ShapeType.circle: {
      'colors': [Colors.red.shade300, Colors.red.shade600],
      'imagePath': 'assets/images/circle.png',
    },
    ShapeType.square: {
      'colors': [Colors.blue.shade300, Colors.blue.shade600],
      'imagePath': 'assets/images/square.png',
    },
    ShapeType.triangle: {
      'colors': [Colors.green.shade300, Colors.green.shade600],
      'imagePath': 'assets/images/triangle.png',
    },
    ShapeType.star: {
      'colors': [Colors.yellow.shade300, Colors.orange.shade600],
      'imagePath': 'assets/images/star.png',
    },
    ShapeType.heart: {
      'colors': [Colors.pink.shade300, Colors.pink.shade600],
      'imagePath': 'assets/images/heart.png',
    },
    ShapeType.diamond: {
      'colors': [Colors.purple.shade300, Colors.purple.shade600],
      'imagePath': 'assets/images/diamond.png',
    },
  };

  @override
  void initState() {
    super.initState();
    currentLevel = LevelGenerator.generateLevel(3);
    _confettiController = ConfettiController(duration: Duration(seconds: 3));

    // ✅ Initialize Level Manager and start tracking
    _initializeLevelManager();

    _buttonAnimController = AnimationController(
      duration: Duration(milliseconds: 150),
      vsync: this,
    );
    _buttonScaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _buttonAnimController, curve: Curves.easeInOut),
    );

    // Background animation controller
    _backgroundAnimController = AnimationController(
      duration: Duration(seconds: 14),
      vsync: this,
    )..repeat();

    _backgroundAnimation = Tween<double>(begin: 0.0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _backgroundAnimController, curve: Curves.linear),
    );

    // Pulse animation for progress indicator
    _pulseController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  // ✅ Initialize Level Manager
  void _initializeLevelManager() async {
    await LevelManager.initialize();
    _levelStartTime = LevelManager.startLevel();
  }

  @override
  void dispose() {
    sfxPlayer.dispose();
    _confettiController.dispose();
    _buttonAnimController.dispose();
    _backgroundAnimController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _playSound(String soundFile) async {
    if (!widget.sfxMuted) {
      await sfxPlayer.play(AssetSource('sounds/$soundFile'));
    }
  }

  void _onShapeDragStarted() {
    // ✅ Use Level Manager sound system
    LevelManager.onCorrectAction();
  }

  void _onShapeMatched(ShapeData shape) {
    setState(() {
      matchedShapes.add(shape);
      mascotState = MascotState.correct;
    });

    // ✅ Use Level Manager for correct actions
    LevelManager.onCorrectAction();

    Future.delayed(Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          mascotState = MascotState.idle;
        });
      }
    });

    if (matchedShapes.length == currentLevel.shapes.length) {
      _onLevelComplete();
    }
  }

  void _onWrongMatch(ShapeData shape) {
    setState(() {
      mascotState = MascotState.wrong;
      _attempts++; // ✅ Track attempts
      _isPerfectScore = false; // ✅ Mark as not perfect
    });

    // ✅ Use Level Manager for wrong actions
    LevelManager.onWrongAction();

    Future.delayed(Duration(milliseconds: 1000), () {
      if (mounted) {
        setState(() {
          mascotState = MascotState.idle;
        });
      }
    });
  }

  void _onLevelComplete() async {
    setState(() {
      mascotState = MascotState.celebrate;
    });

    // ✅ Use Level Manager success sound
    LevelManager.onLevelSuccess();
    _confettiController.play();

    // ✅ Create Level Result and finish level
    final result = LevelManager.buildBasicLevelResult(
      levelNumber: 3,
      startTime: _levelStartTime,
      attempts: math.max(1, _attempts), // Ensure minimum 1 attempt
      matchedCount: matchedShapes.length,
      targetCount: currentLevel.shapes.length,
      isPerfect: _isPerfectScore && _attempts == 0,
    );

    // ✅ Let Level Manager handle completion dialog and rewards
    await LevelManager.finishLevel(context, result);
  }

  // ✅ Simplified completion dialog since Level Manager handles the main one
  void _showCompletionDialog() {
    // This method is now handled by Level Manager automatically
    // But keeping it here for potential custom logic if needed
  }

  Widget _buildDialogButton(String text, Color color, IconData icon, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.8)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.4), offset: Offset(0, 4), blurRadius: 8),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: Colors.white, size: 22),
                SizedBox(height: 4),
                Text(
                  text,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _restartLevel() {
    setState(() {
      matchedShapes.clear();
      mascotState = MascotState.idle;
      // ✅ Reset Level Manager tracking
      _attempts = 0;
      _isPerfectScore = true;
      _levelStartTime = LevelManager.startLevel();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _backgroundAnimation,
        builder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.green.shade200,
                  Colors.teal.shade200,
                  Colors.blue.shade200,
                  Colors.cyan.shade200,
                ],
              ),
            ),
            child: CustomPaint(
              painter: ToddlerBackgroundPainter(animation: _backgroundAnimation.value),
              child: SafeArea(
                child: Stack(
                  children: [
                    Column(
                      children: [
                        _buildTopControls(),
                        _buildLevelHeader(),
                        // Game area - balanced flex for better space distribution
                        Expanded(
                          flex: 3,
                          child: _buildGameArea(),
                        ),
                        // Shape tray - adequate space for draggable shapes
                        Expanded(
                          flex: 2,
                          child: _buildShapeTray(),
                        ),
                      ],
                    ),
                    _buildMascot(),
                    Align(
                      alignment: Alignment.topCenter,
                      child: ConfettiWidget(
                        confettiController: _confettiController,
                        blastDirectionality: BlastDirectionality.explosive,
                        shouldLoop: false,
                        colors: [
                          Colors.red,
                          Colors.blue,
                          Colors.green,
                          Colors.yellow,
                          Colors.purple,
                          Colors.orange,
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTopControls() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            flex: 2,
            child: AnimatedBuilder(
              animation: _pulseAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _pulseAnimation.value,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.teal.shade300, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          offset: Offset(0, 2),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Text(
                      '🌟 Progress: ${matchedShapes.length}/${currentLevel.shapes.length}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal.shade700,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(width: 8),
          Row(
            children: [
              _buildControlButton(
                icon: Icons.refresh,
                onPressed: _restartLevel,
                color: Colors.orange.shade400,
              ),
              SizedBox(width: 8),
              _buildControlButton(
                icon: Icons.home,
                onPressed: () => Navigator.pop(context),
                color: Colors.red.shade400,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLevelHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.green.shade400,
              Colors.teal.shade400,
            ],
          ),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.white, width: 3),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              offset: Offset(0, 4),
              blurRadius: 8,
            ),
          ],
        ),
        child: Text(
          '🌊 Level 3 - Match 6 Shapes! 🌊',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            shadows: [
              Shadow(
                offset: Offset(2, 2),
                blurRadius: 4,
                color: Colors.black26,
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onPressed,
    required Color color,
  }) {
    return AnimatedBuilder(
      animation: _buttonScaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _buttonScaleAnimation.value,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color, color.withOpacity(0.8)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.4),
                  offset: Offset(0, 4),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  _buttonAnimController.forward().then((_) {
                    _buttonAnimController.reverse();
                  });
                  onPressed();
                },
                borderRadius: BorderRadius.circular(15),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGameArea() {
    return Container(
      margin: EdgeInsets.all(12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: Colors.teal.shade300,
          width: 3,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            offset: Offset(0, 4),
            blurRadius: 8,
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Calculate optimal size for 6 shapes
          double availableWidth = constraints.maxWidth;
          double availableHeight = constraints.maxHeight;

          int shapeCount = currentLevel.shapes.length;
          int columns = (shapeCount <= 4) ? 2 : 3; // Use 3 columns for 6 shapes
          int rows = (shapeCount / columns).ceil();

          double shapeSize = math.min(
            (availableWidth - (columns + 1) * 16) / columns,
            (availableHeight - (rows + 1) * 16) / rows,
          );
          shapeSize = math.min(shapeSize, 120); // Maximum size limit

          return Center(
            child: SingleChildScrollView(
              child: Wrap(
                spacing: 16,
                runSpacing: 16,
                alignment: WrapAlignment.center,
                children: currentLevel.shapes.map((shape) {
                  bool isMatched = matchedShapes.any((matched) => matched.type == shape.type);
                  return _buildColorfulShapeTarget(shape, shapeSize, isMatched);
                }).toList(),
              ),
            ),
          );
        },
      ),
    );
  }

  // Enhanced colorful shape target with image support
  Widget _buildColorfulShapeTarget(ShapeData shape, double size, bool isMatched) {
    var shapeData = _shapeData[shape.type] ?? {
      'colors': [Colors.grey.shade300, Colors.grey.shade500],
      'imagePath': 'assets/images/circle.png'
    };
    List<Color> colors = shapeData['colors'];

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isMatched
              ? [Colors.green.shade300, Colors.green.shade600] // Green when matched
              : colors, // Shape-specific colors when not matched
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isMatched ? Colors.green.shade700 : colors[1],
          width: 3,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            offset: Offset(0, 4),
            blurRadius: 8,
          ),
        ],
      ),
      child: DragTarget<ShapeData>(
        onAccept: (droppedShape) {
          if (droppedShape.type == shape.type) {
            _onShapeMatched(shape);
          }
        },
        onWillAccept: (droppedShape) {
          if (droppedShape?.type != shape.type) {
            if (droppedShape != null) {
              _onWrongMatch(droppedShape);
            }
          }
          return droppedShape?.type == shape.type;
        },
        onLeave: (droppedShape) {},
        builder: (context, candidateData, rejectedData) {
          return Container(
            child: Center(
              child: isMatched
                  ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.check_circle,
                    color: Colors.white,
                    size: size * 0.4,
                  ),
                  SizedBox(height: 4),
                  Text(
                    'MATCHED!',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: size * 0.08,
                    ),
                  ),
                ],
              )
                  : Container(
                margin: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: colors[1].withOpacity(0.5), width: 2),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: Image.asset(
                          shapeData['imagePath'],
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return Text(
                              _getShapeEmoji(shape.type),
                              style: TextStyle(fontSize: size * 0.25),
                            );
                          },
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        margin: EdgeInsets.only(bottom: 4),
                        child: Text(
                          shape.type.name.toUpperCase(),
                          style: TextStyle(
                            fontSize: math.max(8, size * 0.08),
                            fontWeight: FontWeight.bold,
                            color: colors[1],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // Helper method to get emoji for shape type (fallback)
  String _getShapeEmoji(ShapeType type) {
    switch (type) {
      case ShapeType.circle:
        return '⭕';
      case ShapeType.square:
        return '⬜';
      case ShapeType.triangle:
        return '🔺';
      case ShapeType.star:
        return '⭐';
      case ShapeType.heart:
        return '💖';
      case ShapeType.diamond:
        return '💎';
      default:
        return '❓';
    }
  }

  Widget _buildShapeTray() {
    return Container(
      margin: EdgeInsets.fromLTRB(12, 4, 12, 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.teal.shade300.withOpacity(0.9),
            Colors.green.shade300.withOpacity(0.9),
          ],
        ),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: Colors.white,
          width: 4,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            offset: Offset(0, 3),
            blurRadius: 8,
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Calculate shape size based on remaining shapes and available space
          List<ShapeData> remainingShapes = currentLevel.shapes.where((shape) {
            return !matchedShapes.any((matched) => matched.type == shape.type);
          }).toList();

          double availableWidth = constraints.maxWidth - 32;
          double shapeSize = remainingShapes.isEmpty
              ? 80.0
              : math.min((availableWidth / remainingShapes.length) - 12, 100.0);
          shapeSize = math.max(shapeSize, 70.0); // Minimum size

          return Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  '🎯 Drag shapes to match! 🎯',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal.shade700,
                  ),
                ),
              ),
              SizedBox(height: 12),
              Expanded(
                child: remainingShapes.isEmpty
                    ? Center(
                  child: Text(
                    'All shapes matched! 🎉',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                )
                    : SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: remainingShapes.map((shape) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: EnhancedDraggableShape(
                          shapeData: shape,
                          size: shapeSize,
                          onDragStarted: _onShapeDragStarted,
                          onDragEnd: () {},
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMascot() {
    return Positioned(
      bottom: 20,
      right: 20,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [
              Colors.white,
              Colors.teal.shade100,
            ],
          ),
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: Colors.teal.shade300, width: 3),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              offset: Offset(2, 2),
              blurRadius: 8,
            ),
          ],
        ),
        child: AnimatedMascot(
          mascotType: currentMascot,
          state: mascotState,
          size: 80,
        ),
      ),
    );
  }
}

// Enhanced Draggable Shape with image support
class EnhancedDraggableShape extends StatefulWidget {
  final ShapeData shapeData;
  final double size;
  final VoidCallback onDragStarted;
  final VoidCallback onDragEnd;

  const EnhancedDraggableShape({
    Key? key,
    required this.shapeData,
    required this.size,
    required this.onDragStarted,
    required this.onDragEnd,
  }) : super(key: key);

  @override
  _EnhancedDraggableShapeState createState() => _EnhancedDraggableShapeState();
}

class _EnhancedDraggableShapeState extends State<EnhancedDraggableShape>
    with SingleTickerProviderStateMixin {
  late AnimationController _bounceController;
  late Animation<double> _bounceAnimation;
  bool _isDragging = false;

  final Map<ShapeType, Map<String, dynamic>> _shapeData = {
    ShapeType.circle: {
      'colors': [Colors.red.shade300, Colors.red.shade600],
      'imagePath': 'assets/images/circle.png',
    },
    ShapeType.square: {
      'colors': [Colors.blue.shade300, Colors.blue.shade600],
      'imagePath': 'assets/images/square.png',
    },
    ShapeType.triangle: {
      'colors': [Colors.green.shade300, Colors.green.shade600],
      'imagePath': 'assets/images/triangle.png',
    },
    ShapeType.star: {
      'colors': [Colors.yellow.shade300, Colors.orange.shade600],
      'imagePath': 'assets/images/star.png',
    },
    ShapeType.heart: {
      'colors': [Colors.pink.shade300, Colors.pink.shade600],
      'imagePath': 'assets/images/heart.png',
    },
    ShapeType.diamond: {
      'colors': [Colors.purple.shade300, Colors.purple.shade600],
      'imagePath': 'assets/images/diamond.png',
    },
  };

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    )..repeat(reverse: true);
    _bounceAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var shapeData = _shapeData[widget.shapeData.type] ?? {
      'colors': [Colors.grey.shade300, Colors.grey.shade500],
      'imagePath': 'assets/images/circle.png'
    };

    return AnimatedBuilder(
      animation: _bounceAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _isDragging ? 1.1 : _bounceAnimation.value,
          child: Draggable<ShapeData>(
            data: widget.shapeData,
            onDragStarted: () {
              setState(() => _isDragging = true);
              widget.onDragStarted();
            },
            onDragEnd: (details) {
              setState(() => _isDragging = false);
              widget.onDragEnd();
            },
            feedback: Material(
              color: Colors.transparent,
              child: Transform.scale(
                scale: 1.2,
                child: _buildShapeWidget(shapeData, isFloating: true),
              ),
            ),
            childWhenDragging: Opacity(
              opacity: 0.3,
              child: _buildShapeWidget(shapeData),
            ),
            child: _buildShapeWidget(shapeData),
          ),
        );
      },
    );
  }

  Widget _buildShapeWidget(Map<String, dynamic> shapeData, {bool isFloating = false}) {
    List<Color> colors = shapeData['colors'];

    return Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white,
          width: isFloating ? 4 : 3,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isFloating ? 0.4 : 0.2),
            offset: Offset(0, isFloating ? 8 : 4),
            blurRadius: isFloating ? 20 : 12,
          ),
          if (isFloating)
            BoxShadow(
              color: Colors.white.withOpacity(0.5),
              offset: Offset(-2, -2),
              blurRadius: 8,
            ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              flex: 3,
              child: Image.asset(
                shapeData['imagePath'],
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.help_outline,
                    size: widget.size * 0.4,
                    color: Colors.white,
                  );
                },
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                margin: EdgeInsets.only(top: 2),
                padding: EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  widget.shapeData.type.name.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.indigo.shade700,
                    fontWeight: FontWeight.bold,
                    fontSize: math.max(6, widget.size * 0.06),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
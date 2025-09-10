import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'dart:math' as math;
import 'dart:ui' as ui;
import '../core/level_manager.dart'; // Import the LevelManager

// Creative shape with position and properties
class CreativeShape {
  Offset position;
  double size;
  Color color;
  ShapeType type;
  double rotation;
  bool isSelected;
  String id;

  CreativeShape({
    required this.position,
    required this.size,
    required this.color,
    required this.type,
    this.rotation = 0.0,
    this.isSelected = false,
    required this.id,
  });
}

// Enhanced shape types for creative mode
enum ShapeType {
  circle,
  square,
  triangle,
  rectangle,
  diamond,
  heart,
  star,
  pentagon,
  hexagon,
  oval,
  semicircle,
  trapezoid,
  cloud,
  flower,
  butterfly,
  sun,
  moon,
  tree,
  house,
  balloon,
}

// Art studio background painter
class ArtStudioBackgroundPainter extends CustomPainter {
  final double animation;

  ArtStudioBackgroundPainter({required this.animation});

  @override
  void paint(Canvas canvas, Size size) {
    // Draw magical gradient background
    _drawMagicalBackground(canvas, size);
    // Draw floating art supplies
    _drawFloatingArtSupplies(canvas, size);
    // Draw sparkles and magic dust
    _drawMagicSparkles(canvas, size);
    // Draw rainbow paint splashes
    _drawPaintSplashes(canvas, size);
    // Draw floating musical notes
    _drawMusicalNotes(canvas, size);
  }

  void _drawMagicalBackground(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color.lerp(Colors.purple.shade100, Colors.pink.shade100, (math.sin(animation * 2) + 1) / 2)!,
        Color.lerp(Colors.blue.shade100, Colors.cyan.shade100, (math.cos(animation * 1.5) + 1) / 2)!,
        Color.lerp(Colors.yellow.shade100, Colors.orange.shade100, (math.sin(animation * 1.8 + 1) + 1) / 2)!,
      ],
    );

    final paint = Paint()..shader = gradient.createShader(rect);
    canvas.drawRect(rect, paint);

    // Add texture with dots
    final dotPaint = Paint()..color = Colors.white.withOpacity(0.1);
    for (int i = 0; i < 50; i++) {
      double x = (i * 73.0) % size.width;
      double y = (i * 97.0) % size.height;
      double float = math.sin(animation + i * 0.5) * 5;
      canvas.drawCircle(Offset(x, y + float), 2, dotPaint);
    }
  }

  void _drawFloatingArtSupplies(Canvas canvas, Size size) {
    final supplies = [
      {'x': size.width * 0.1, 'y': size.height * 0.2, 'type': 'brush'},
      {'x': size.width * 0.9, 'y': size.height * 0.3, 'type': 'palette'},
      {'x': size.width * 0.05, 'y': size.height * 0.7, 'type': 'pencil'},
      {'x': size.width * 0.95, 'y': size.height * 0.6, 'type': 'crayon'},
    ];

    for (int i = 0; i < supplies.length; i++) {
      double float = math.sin(animation * 1.2 + i * 0.8) * 15;
      double x = supplies[i]['x']! as double;
      double y = (supplies[i]['y']! as double) + float;
      String type = supplies[i]['type']! as String;

      _drawArtSupply(canvas, Offset(x, y), type);
    }
  }

  void _drawArtSupply(Canvas canvas, Offset position, String type) {
    final paint = Paint()..style = PaintingStyle.fill;

    switch (type) {
      case 'brush':
      // Paint brush
        paint.color = Colors.brown.shade400;
        canvas.drawRect(
          Rect.fromCenter(center: position, width: 6, height: 30),
          paint,
        );
        paint.color = Colors.blue;
        canvas.drawRect(
          Rect.fromCenter(center: Offset(position.dx, position.dy - 10), width: 8, height: 10),
          paint,
        );
        paint.color = Colors.purple.shade300;
        canvas.drawOval(
          Rect.fromCenter(center: Offset(position.dx, position.dy - 18), width: 10, height: 8),
          paint,
        );
        break;

      case 'palette':
      // Artist palette
        paint.color = Colors.white;
        canvas.drawOval(
          Rect.fromCenter(center: position, width: 25, height: 15),
          paint,
        );
        // Color dots
        final colors = [Colors.red, Colors.blue, Colors.yellow, Colors.green];
        for (int i = 0; i < colors.length; i++) {
          paint.color = colors[i];
          double angle = i * math.pi / 2;
          Offset dotPos = Offset(
            position.dx + 8 * math.cos(angle),
            position.dy + 5 * math.sin(angle),
          );
          canvas.drawCircle(dotPos, 2, paint);
        }
        break;

      case 'pencil':
      // Colored pencil
        paint.color = Colors.yellow.shade600;
        canvas.drawRect(
          Rect.fromCenter(center: position, width: 4, height: 25),
          paint,
        );
        paint.color = Colors.pink.shade300;
        canvas.drawRect(
          Rect.fromCenter(center: Offset(position.dx, position.dy - 10), width: 4, height: 5),
          paint,
        );
        paint.color = Colors.black;
        canvas.drawRect(
          Rect.fromCenter(center: Offset(position.dx, position.dy - 14), width: 2, height: 3),
          paint,
        );
        break;

      case 'crayon':
      // Crayon
        paint.color = Colors.orange.shade400;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: position, width: 6, height: 20),
            Radius.circular(3),
          ),
          paint,
        );
        paint.color = Colors.red.shade300;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset(position.dx, position.dy - 12), width: 4, height: 4),
            Radius.circular(2),
          ),
          paint,
        );
        break;
    }
  }

  void _drawMagicSparkles(Canvas canvas, Size size) {
    final sparklePaint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 20; i++) {
      double x = (i * 127.0) % size.width;
      double y = (i * 83.0) % size.height;
      double float = math.sin(animation * 3 + i * 0.7) * 20;
      double sparkleSize = 3 + math.sin(animation * 2 + i) * 2;

      sparklePaint.color = Colors.yellow.shade300.withOpacity(0.8);
      _drawSparkle(canvas, Offset(x, y + float), sparkleSize, sparklePaint);
    }
  }

  void _drawSparkle(Canvas canvas, Offset center, double size, Paint paint) {
    // Draw 4-pointed star sparkle
    final path = Path();
    for (int i = 0; i < 4; i++) {
      double angle = i * math.pi / 2;
      double x = center.dx + size * math.cos(angle);
      double y = center.dy + size * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(center.dx, center.dy);
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawPaintSplashes(Canvas canvas, Size size) {
    final splashColors = [
      Colors.red.shade300,
      Colors.blue.shade300,
      Colors.yellow.shade300,
      Colors.green.shade300,
      Colors.purple.shade300,
    ];

    final splashes = [
      {'x': size.width * 0.3, 'y': size.height * 0.1},
      {'x': size.width * 0.7, 'y': size.height * 0.15},
      {'x': size.width * 0.2, 'y': size.height * 0.85},
      {'x': size.width * 0.8, 'y': size.height * 0.9},
    ];

    for (int i = 0; i < splashes.length; i++) {
      double pulse = 1.0 + math.sin(animation * 2 + i) * 0.2;
      double x = splashes[i]['x']! as double;
      double y = splashes[i]['y']! as double;

      final paint = Paint()
        ..color = splashColors[i % splashColors.length].withOpacity(0.6)
        ..style = PaintingStyle.fill;

      // Draw irregular splash shape
      canvas.drawCircle(Offset(x, y), 8 * pulse, paint);
      canvas.drawOval(
        Rect.fromCenter(center: Offset(x + 5, y - 3), width: 6 * pulse, height: 4 * pulse),
        paint,
      );
      canvas.drawOval(
        Rect.fromCenter(center: Offset(x - 4, y + 4), width: 4 * pulse, height: 6 * pulse),
        paint,
      );
    }
  }

  void _drawMusicalNotes(Canvas canvas, Size size) {
    final notePaint = Paint()
      ..color = Colors.indigo.shade300.withOpacity(0.7)
      ..style = PaintingStyle.fill;

    final notes = [
      {'x': size.width * 0.25, 'y': size.height * 0.4},
      {'x': size.width * 0.6, 'y': size.height * 0.5},
      {'x': size.width * 0.4, 'y': size.height * 0.75},
    ];

    for (int i = 0; i < notes.length; i++) {
      double float = math.sin(animation * 1.8 + i * 1.2) * 12;
      double x = notes[i]['x']! as double;
      double y = (notes[i]['y']! as double) + float;

      // Draw musical note
      canvas.drawCircle(Offset(x, y), 4, notePaint);
      canvas.drawRect(
        Rect.fromLTWH(x + 3, y - 15, 2, 15),
        notePaint,
      );
      // Note flag
      final flagPath = Path();
      flagPath.moveTo(x + 5, y - 15);
      flagPath.quadraticBezierTo(x + 12, y - 12, x + 10, y - 8);
      flagPath.lineTo(x + 5, y - 10);
      canvas.drawPath(flagPath, notePaint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

// Enhanced shape painter for creative mode
class CreativeShapePainter extends CustomPainter {
  final ShapeType shapeType;
  final Color color;
  final double size;
  final double rotation;
  final bool isSelected;

  CreativeShapePainter({
    required this.shapeType,
    required this.color,
    required this.size,
    this.rotation = 0.0,
    this.isSelected = false,
  });

  @override
  void paint(Canvas canvas, Size canvasSize) {
    canvas.save();

    // Apply rotation
    canvas.translate(canvasSize.width / 2, canvasSize.height / 2);
    canvas.rotate(rotation);
    canvas.translate(-canvasSize.width / 2, -canvasSize.height / 2);

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Add selection glow
    if (isSelected) {
      final glowPaint = Paint()
        ..color = Colors.yellow.withOpacity(0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6;
      _drawShape(canvas, canvasSize, glowPaint);
    }

    // Add shadow
    final shadowPaint = Paint()
      ..color = Colors.black26
      ..style = PaintingStyle.fill;

    canvas.save();
    canvas.translate(2, 2);
    _drawShape(canvas, canvasSize, shadowPaint);
    canvas.restore();

    // Draw main shape
    _drawShape(canvas, canvasSize, paint);

    // Add highlight
    final highlightPaint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..style = PaintingStyle.fill;

    canvas.save();
    canvas.scale(0.7);
    canvas.translate(canvasSize.width * 0.15, canvasSize.height * 0.15);
    _drawShape(canvas, Size(canvasSize.width * 0.7, canvasSize.height * 0.7), highlightPaint);
    canvas.restore();

    canvas.restore();
  }

  void _drawShape(Canvas canvas, Size size, Paint paint) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 5;

    switch (shapeType) {
      case ShapeType.circle:
        canvas.drawCircle(center, radius, paint);
        break;
      case ShapeType.square:
        final rect = Rect.fromCenter(center: center, width: radius * 1.6, height: radius * 1.6);
        canvas.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(4)), paint);
        break;
      case ShapeType.rectangle:
        final rect = Rect.fromCenter(center: center, width: radius * 2, height: radius * 1.2);
        canvas.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(4)), paint);
        break;
      case ShapeType.triangle:
        _drawTriangle(canvas, center, radius, paint);
        break;
      case ShapeType.diamond:
        _drawDiamond(canvas, center, radius, paint);
        break;
      case ShapeType.heart:
        _drawHeart(canvas, center, radius, paint);
        break;
      case ShapeType.star:
        _drawStar(canvas, center, radius, paint);
        break;
      case ShapeType.pentagon:
        _drawPolygon(canvas, center, radius, 5, paint);
        break;
      case ShapeType.hexagon:
        _drawPolygon(canvas, center, radius, 6, paint);
        break;
      case ShapeType.oval:
        final rect = Rect.fromCenter(center: center, width: radius * 2, height: radius * 1.4);
        canvas.drawOval(rect, paint);
        break;
      case ShapeType.semicircle:
        _drawSemiCircle(canvas, center, radius, paint);
        break;
      case ShapeType.trapezoid:
        _drawTrapezoid(canvas, center, radius, paint);
        break;
      case ShapeType.cloud:
        _drawCloud(canvas, center, radius, paint);
        break;
      case ShapeType.flower:
        _drawFlower(canvas, center, radius, paint);
        break;
      case ShapeType.butterfly:
        _drawButterfly(canvas, center, radius, paint);
        break;
      case ShapeType.sun:
        _drawSun(canvas, center, radius, paint);
        break;
      case ShapeType.moon:
        _drawMoon(canvas, center, radius, paint);
        break;
      case ShapeType.tree:
        _drawTree(canvas, center, radius, paint);
        break;
      case ShapeType.house:
        _drawHouse(canvas, center, radius, paint);
        break;
      case ShapeType.balloon:
        _drawBalloon(canvas, center, radius, paint);
        break;
    }
  }

  // Basic shapes (keeping existing methods)
  void _drawTriangle(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();
    path.moveTo(center.dx, center.dy - radius);
    path.lineTo(center.dx - radius * 0.866, center.dy + radius * 0.5);
    path.lineTo(center.dx + radius * 0.866, center.dy + radius * 0.5);
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawDiamond(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();
    path.moveTo(center.dx, center.dy - radius);
    path.lineTo(center.dx + radius, center.dy);
    path.lineTo(center.dx, center.dy + radius);
    path.lineTo(center.dx - radius, center.dy);
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawHeart(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();
    final r = radius * 0.8;
    path.moveTo(center.dx, center.dy + r);
    path.cubicTo(center.dx - r * 2, center.dy - r * 0.5, center.dx - r, center.dy - r * 1.5, center.dx, center.dy - r * 0.5);
    path.cubicTo(center.dx + r, center.dy - r * 1.5, center.dx + r * 2, center.dy - r * 0.5, center.dx, center.dy + r);
    canvas.drawPath(path, paint);
  }

  void _drawStar(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();
    for (int i = 0; i < 5; i++) {
      final outerAngle = (i * 72 - 90) * math.pi / 180;
      final innerAngle = ((i + 0.5) * 72 - 90) * math.pi / 180;
      final outerX = center.dx + radius * math.cos(outerAngle);
      final outerY = center.dy + radius * math.sin(outerAngle);
      final innerX = center.dx + radius * 0.4 * math.cos(innerAngle);
      final innerY = center.dy + radius * 0.4 * math.sin(innerAngle);

      if (i == 0) path.moveTo(outerX, outerY);
      else path.lineTo(outerX, outerY);
      path.lineTo(innerX, innerY);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawPolygon(Canvas canvas, Offset center, double radius, int sides, Paint paint) {
    final path = Path();
    for (int i = 0; i < sides; i++) {
      final angle = (i * 360 / sides - 90) * math.pi / 180;
      final x = center.dx + radius * math.cos(angle);
      final y = center.dy + radius * math.sin(angle);
      if (i == 0) path.moveTo(x, y);
      else path.lineTo(x, y);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawSemiCircle(Canvas canvas, Offset center, double radius, Paint paint) {
    final rect = Rect.fromCenter(center: center, width: radius * 2, height: radius * 2);
    canvas.drawArc(rect, 0, math.pi, true, paint);
  }

  void _drawTrapezoid(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();
    final topWidth = radius * 0.8;
    final bottomWidth = radius * 1.4;
    final height = radius * 1.2;

    path.moveTo(center.dx - topWidth / 2, center.dy - height / 2);
    path.lineTo(center.dx + topWidth / 2, center.dy - height / 2);
    path.lineTo(center.dx + bottomWidth / 2, center.dy + height / 2);
    path.lineTo(center.dx - bottomWidth / 2, center.dy + height / 2);
    path.close();
    canvas.drawPath(path, paint);
  }

  // Creative shapes
  void _drawCloud(Canvas canvas, Offset center, double radius, Paint paint) {
    for (int i = 0; i < 5; i++) {
      double circleX = center.dx + (i - 2) * radius * 0.3;
      double circleY = center.dy + (i % 2 == 0 ? 0 : -radius * 0.2);
      double circleSize = radius * (0.6 + (i == 2 ? 0.4 : 0.0));
      canvas.drawCircle(Offset(circleX, circleY), circleSize, paint);
    }
  }

  void _drawFlower(Canvas canvas, Offset center, double radius, Paint paint) {
    // Petals
    for (int i = 0; i < 8; i++) {
      final angle = (i * 45) * math.pi / 180;
      final petalX = center.dx + radius * 0.6 * math.cos(angle);
      final petalY = center.dy + radius * 0.6 * math.sin(angle);
      canvas.drawCircle(Offset(petalX, petalY), radius * 0.3, paint);
    }
    // Center
    final centerPaint = Paint()..color = Colors.yellow.shade400;
    canvas.drawCircle(center, radius * 0.25, centerPaint);
  }

  void _drawButterfly(Canvas canvas, Offset center, double radius, Paint paint) {
    // Body
    final bodyPaint = Paint()..color = Colors.brown.shade600;
    canvas.drawOval(
      Rect.fromCenter(center: center, width: radius * 0.1, height: radius * 1.2),
      bodyPaint,
    );

    // Wings
    canvas.drawOval(
      Rect.fromCenter(center: Offset(center.dx - radius * 0.5, center.dy - radius * 0.3), width: radius * 0.8, height: radius * 0.6),
      paint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(center.dx + radius * 0.5, center.dy - radius * 0.3), width: radius * 0.8, height: radius * 0.6),
      paint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(center.dx - radius * 0.4, center.dy + radius * 0.3), width: radius * 0.6, height: radius * 0.4),
      paint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(center.dx + radius * 0.4, center.dy + radius * 0.3), width: radius * 0.6, height: radius * 0.4),
      paint,
    );
  }

  void _drawSun(Canvas canvas, Offset center, double radius, Paint paint) {
    // Rays
    for (int i = 0; i < 12; i++) {
      double angle = (i * 30) * math.pi / 180;
      Offset start = Offset(
        center.dx + radius * 0.7 * math.cos(angle),
        center.dy + radius * 0.7 * math.sin(angle),
      );
      Offset end = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      canvas.drawLine(start, end, Paint()..color = paint.color..strokeWidth = 3..style = PaintingStyle.stroke);
    }
    // Face
    canvas.drawCircle(center, radius * 0.6, paint);
  }

  void _drawMoon(Canvas canvas, Offset center, double radius, Paint paint) {
    canvas.drawCircle(center, radius, paint);
    final shadowPaint = Paint()..color = paint.color.withOpacity(0.3);
    canvas.drawCircle(Offset(center.dx + radius * 0.3, center.dy - radius * 0.3), radius * 0.8, shadowPaint);
  }

  void _drawTree(Canvas canvas, Offset center, double radius, Paint paint) {
    // Trunk
    final trunkPaint = Paint()..color = Colors.brown.shade600;
    canvas.drawRect(
      Rect.fromCenter(center: Offset(center.dx, center.dy + radius * 0.5), width: radius * 0.3, height: radius * 0.8),
      trunkPaint,
    );
    // Leaves
    canvas.drawCircle(Offset(center.dx, center.dy - radius * 0.2), radius * 0.8, paint);
  }

  void _drawHouse(Canvas canvas, Offset center, double radius, Paint paint) {
    // House base
    canvas.drawRect(
      Rect.fromCenter(center: Offset(center.dx, center.dy + radius * 0.2), width: radius * 1.2, height: radius * 0.8),
      paint,
    );
    // Roof
    final roofPaint = Paint()..color = Colors.red.shade400;
    final roofPath = Path();
    roofPath.moveTo(center.dx - radius * 0.8, center.dy - radius * 0.2);
    roofPath.lineTo(center.dx, center.dy - radius * 0.8);
    roofPath.lineTo(center.dx + radius * 0.8, center.dy - radius * 0.2);
    roofPath.close();
    canvas.drawPath(roofPath, roofPaint);
    // Door
    final doorPaint = Paint()..color = Colors.brown.shade600;
    canvas.drawRect(
      Rect.fromCenter(center: Offset(center.dx, center.dy + radius * 0.4), width: radius * 0.3, height: radius * 0.4),
      doorPaint,
    );
  }

  void _drawBalloon(Canvas canvas, Offset center, double radius, Paint paint) {
    // Balloon
    canvas.drawOval(
      Rect.fromCenter(center: Offset(center.dx, center.dy - radius * 0.2), width: radius * 1.4, height: radius * 1.6),
      paint,
    );
    // String
    canvas.drawLine(
      Offset(center.dx, center.dy + radius * 0.5),
      Offset(center.dx, center.dy + radius * 1.2),
      Paint()..color = Colors.black..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// Canvas painter for drawing shapes
class CanvasPainter extends CustomPainter {
  final List<CreativeShape> shapes;

  CanvasPainter({required this.shapes});

  @override
  void paint(Canvas canvas, Size size) {
    // Draw a subtle grid
    final gridPaint = Paint()
      ..color = Colors.grey.shade200
      ..strokeWidth = 1;

    const gridSpacing = 30.0;
    for (double x = 0; x < size.width; x += gridSpacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += gridSpacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Draw all shapes
    for (final shape in shapes) {
      canvas.save();

      // Apply transformations
      canvas.translate(shape.position.dx, shape.position.dy);
      if (shape.rotation != 0) {
        canvas.rotate(shape.rotation);
      }

      // Create the shape painter
      final shapePainter = CreativeShapePainter(
        shapeType: shape.type,
        color: shape.color,
        size: shape.size,
        rotation: 0, // Already applied above
        isSelected: shape.isSelected,
      );

      // Paint the shape
      shapePainter.paint(canvas, Size(shape.size, shape.size));

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(CanvasPainter oldDelegate) {
    return oldDelegate.shapes != shapes;
  }
}

class LevelThirteenPage extends StatefulWidget {
  const LevelThirteenPage({super.key});

  @override
  State<LevelThirteenPage> createState() => _LevelThirteenPageState();
}

class _LevelThirteenPageState extends State<LevelThirteenPage>
    with TickerProviderStateMixin {
  final AudioPlayer _bgAudioPlayer = AudioPlayer();
  final AudioPlayer _createAudioPlayer = AudioPlayer();
  final AudioPlayer _tapAudioPlayer = AudioPlayer();

  late AnimationController _backgroundController;
  late AnimationController _toolbarController;
  late Animation<double> _backgroundAnimation;
  late Animation<double> _toolbarAnimation;

  List<CreativeShape> canvasShapes = [];
  CreativeShape? selectedShape;
  ShapeType selectedShapeType = ShapeType.circle;
  Color selectedColor = Colors.red.shade400;
  double selectedSize = 60.0;
  bool isDrawingMode = false;

  // Level tracking variables
  late DateTime levelStartTime;
  int attempts = 0;
  int actionsCompleted = 0;

  // Creative tools
  final List<Color> colorPalette = [
    Colors.red.shade400, Colors.orange.shade400, Colors.yellow.shade400,
    Colors.green.shade400, Colors.blue.shade400, Colors.purple.shade400,
    Colors.pink.shade400, Colors.teal.shade400, Colors.indigo.shade400,
    Colors.lime.shade400, Colors.cyan.shade400, Colors.amber.shade400,
  ];

  final List<ShapeType> shapeToolbar = [
    ShapeType.circle, ShapeType.square, ShapeType.triangle, ShapeType.rectangle,
    ShapeType.diamond, ShapeType.heart, ShapeType.star, ShapeType.pentagon,
    ShapeType.cloud, ShapeType.flower, ShapeType.butterfly, ShapeType.sun,
    ShapeType.moon, ShapeType.tree, ShapeType.house, ShapeType.balloon,
  ];

  @override
  void initState() {
    super.initState();
    _initializeLevel();
    _initializeAnimations();
    _playBackgroundMusic();
  }

  void _initializeLevel() {
    // Initialize LevelManager
    LevelManager.initialize();
    // Start level timing
    levelStartTime = LevelManager.startLevel();
  }

  void _initializeAnimations() {
    _backgroundController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();

    _toolbarController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _backgroundAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * math.pi,
    ).animate(CurvedAnimation(
      parent: _backgroundController,
      curve: Curves.linear,
    ));

    _toolbarAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _toolbarController,
      curve: Curves.elasticOut,
    ));

    _toolbarController.forward();
  }

  Future<void> _playBackgroundMusic() async {
    try {
      await _bgAudioPlayer.setReleaseMode(ReleaseMode.loop);
      await _bgAudioPlayer.play(AssetSource('sounds/bg_music.wav'));
      await _bgAudioPlayer.setVolume(0.3);
    } catch (e) {
      print('Error playing background music: $e');
    }
  }

  Future<void> _playCreateSound() async {
    try {
      await _createAudioPlayer.play(AssetSource('sounds/success.wav'));
    } catch (e) {
      print('Error playing create sound: $e');
    }
  }

  Future<void> _playTapSound() async {
    try {
      await _tapAudioPlayer.play(AssetSource('sounds/click.wav'));
    } catch (e) {
      print('Error playing tap sound: $e');
    }
  }

  @override
  void dispose() {
    _finishLevel(); // Complete the level when leaving
    _bgAudioPlayer.dispose();
    _createAudioPlayer.dispose();
    _tapAudioPlayer.dispose();
    _backgroundController.dispose();
    _toolbarController.dispose();
    super.dispose();
  }

  void _onCanvasTap(Offset position) {
    if (isDrawingMode) {
      _createShape(position);
    } else {
      _selectShapeAt(position);
    }
    attempts++;
  }

  void _createShape(Offset position) {
    final newShape = CreativeShape(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      position: position,
      size: selectedSize,
      color: selectedColor,
      type: selectedShapeType,
      rotation: 0.0,
    );

    setState(() {
      canvasShapes.add(newShape);
      actionsCompleted++; // Track creative actions
    });

    _playCreateSound();
    LevelManager.onCorrectAction(); // Play success sound
  }

  void _selectShapeAt(Offset position) {
    CreativeShape? tappedShape;

    // Find the topmost shape at the tapped position
    for (int i = canvasShapes.length - 1; i >= 0; i--) {
      final shape = canvasShapes[i];
      final distance = (shape.position - position).distance;
      if (distance <= shape.size / 2) {
        tappedShape = shape;
        break;
      }
    }

    setState(() {
      // Clear previous selection
      for (var shape in canvasShapes) {
        shape.isSelected = false;
      }

      if (tappedShape != null) {
        tappedShape.isSelected = true;
        selectedShape = tappedShape;
        _playTapSound();
        LevelManager.onCorrectAction();
      } else {
        selectedShape = null;
      }
    });
  }

  void _deleteSelectedShape() {
    if (selectedShape != null) {
      setState(() {
        canvasShapes.remove(selectedShape);
        selectedShape = null;
        actionsCompleted++; // Count as an action
      });
      _playTapSound();
      LevelManager.onCorrectAction();
    }
  }

  void _clearCanvas() {
    setState(() {
      canvasShapes.clear();
      selectedShape = null;
      actionsCompleted++; // Count as an action
    });
    _playTapSound();
    LevelManager.onCorrectAction();
  }

  void _duplicateSelectedShape() {
    if (selectedShape != null) {
      final newShape = CreativeShape(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        position: Offset(
          selectedShape!.position.dx + 20,
          selectedShape!.position.dy + 20,
        ),
        size: selectedShape!.size,
        color: selectedShape!.color,
        type: selectedShape!.type,
        rotation: selectedShape!.rotation,
      );

      setState(() {
        selectedShape!.isSelected = false;
        canvasShapes.add(newShape);
        newShape.isSelected = true;
        selectedShape = newShape;
        actionsCompleted++; // Count as an action
      });

      _playCreateSound();
      LevelManager.onCorrectAction();
    }
  }

  void _rotateSelectedShape() {
    if (selectedShape != null) {
      setState(() {
        selectedShape!.rotation += math.pi / 4; // Rotate 45 degrees
        if (selectedShape!.rotation >= 2 * math.pi) {
          selectedShape!.rotation = 0;
        }
        actionsCompleted++; // Count as an action
      });
      _playTapSound();
      LevelManager.onCorrectAction();
    }
  }

  // Complete the level and save progress
  void _finishLevel() async {
    // Determine if this is a "perfect" creative session
    bool isPerfect = actionsCompleted >= 15 && canvasShapes.length >= 5;

    // Calculate a creativity score based on actions and variety
    int score = math.min(100, actionsCompleted * 5 + canvasShapes.length * 2);

    // Build level result for free play
    final result = LevelManager.buildFreePlayLevelResult(
      levelNumber: 13,
      startTime: levelStartTime,
      attempts: attempts,
      score: score,
      actionsCompleted: actionsCompleted,
      isPerfect: isPerfect,
    );

    // Finish level with LevelManager
    await LevelManager.finishLevel(context, result);
  }

  // Manual level completion button
  void _completeLevelManually() {
    _finishLevel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedBuilder(
        animation: _backgroundAnimation,
        builder: (context, child) {
          return Stack(
            children: [
              // Animated background
              CustomPaint(
                painter: ArtStudioBackgroundPainter(animation: _backgroundAnimation.value),
                size: Size.infinite,
              ),

              // Main content
              Column(
                children: [
                  // Header with level info
                  Container(
                    height: 100,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.purple.shade300, Colors.blue.shade300],
                        begin: Alignment.topLeft,
                        end: Alignment.topRight,
                      ),
                    ),
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Back button
                            IconButton(
                              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                              onPressed: () => Navigator.of(context).pop(),
                            ),

                            // Level title
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Creative Studio',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'Level 13',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),

                            // Complete button
                            ElevatedButton(
                              onPressed: _completeLevelManually,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              child: Text('Done'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Canvas area
                  Expanded(
                    flex: 3,
                    child: Container(
                      margin: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: GestureDetector(
                          onTapDown: (details) {
                            final RenderBox renderBox = context.findRenderObject() as RenderBox;
                            final localPosition = renderBox.globalToLocal(details.globalPosition);
                            _onCanvasTap(localPosition - Offset(16, 116)); // Adjust for margins
                          },
                          child: CustomPaint(
                            painter: CanvasPainter(shapes: canvasShapes),
                            size: Size.infinite,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Tools panel
                  AnimatedBuilder(
                    animation: _toolbarAnimation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _toolbarAnimation.value,
                        child: Container(
                          height: 200,
                          margin: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 10,
                                offset: Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Mode toggle
                              Container(
                                padding: const EdgeInsets.all(8),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    ToggleButtons(
                                      isSelected: [isDrawingMode, !isDrawingMode],
                                      onPressed: (index) {
                                        setState(() {
                                          isDrawingMode = index == 0;
                                        });
                                        _playTapSound();
                                      },
                                      borderRadius: BorderRadius.circular(15),
                                      selectedColor: Colors.white,
                                      fillColor: Colors.blue.shade400,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                          child: Row(
                                            children: [
                                              Icon(Icons.brush, size: 20),
                                              SizedBox(width: 8),
                                              Text('Draw'),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                          child: Row(
                                            children: [
                                              Icon(Icons.touch_app, size: 20),
                                              SizedBox(width: 8),
                                              Text('Select'),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              // Shape toolbar
                              if (isDrawingMode) ...[
                                Container(
                                  height: 60,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: shapeToolbar.length,
                                    itemBuilder: (context, index) {
                                      final shapeType = shapeToolbar[index];
                                      final isSelected = shapeType == selectedShapeType;

                                      return Container(
                                        margin: const EdgeInsets.all(4),
                                        child: GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              selectedShapeType = shapeType;
                                            });
                                            _playTapSound();
                                          },
                                          child: Container(
                                            width: 50,
                                            height: 50,
                                            decoration: BoxDecoration(
                                              color: isSelected ? Colors.blue.shade400 : Colors.grey.shade200,
                                              borderRadius: BorderRadius.circular(25),
                                              border: Border.all(
                                                color: isSelected ? Colors.blue.shade600 : Colors.transparent,
                                                width: 2,
                                              ),
                                            ),
                                            child: CustomPaint(
                                              painter: CreativeShapePainter(
                                                shapeType: shapeType,
                                                color: isSelected ? Colors.white : Colors.grey.shade600,
                                                size: 30,
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),

                                // Color palette
                                Container(
                                  height: 60,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: colorPalette.length,
                                    itemBuilder: (context, index) {
                                      final color = colorPalette[index];
                                      final isSelected = color == selectedColor;

                                      return Container(
                                        margin: const EdgeInsets.all(4),
                                        child: GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              selectedColor = color;
                                            });
                                            _playTapSound();
                                          },
                                          child: Container(
                                            width: 50,
                                            height: 50,
                                            decoration: BoxDecoration(
                                              color: color,
                                              borderRadius: BorderRadius.circular(25),
                                              border: Border.all(
                                                color: isSelected ? Colors.black : Colors.white,
                                                width: isSelected ? 3 : 2,
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ] else ...[
                                // Selection tools
                                Container(
                                  padding: const EdgeInsets.all(16),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      _buildToolButton(
                                        icon: Icons.content_copy,
                                        label: 'Duplicate',
                                        onPressed: selectedShape != null ? _duplicateSelectedShape : null,
                                      ),
                                      _buildToolButton(
                                        icon: Icons.rotate_right,
                                        label: 'Rotate',
                                        onPressed: selectedShape != null ? _rotateSelectedShape : null,
                                      ),
                                      _buildToolButton(
                                        icon: Icons.delete,
                                        label: 'Delete',
                                        onPressed: selectedShape != null ? _deleteSelectedShape : null,
                                        color: Colors.red,
                                      ),
                                      _buildToolButton(
                                        icon: Icons.clear_all,
                                        label: 'Clear All',
                                        onPressed: canvasShapes.isNotEmpty ? _clearCanvas : null,
                                        color: Colors.orange,
                                      ),
                                    ],
                                  ),
                                ),
                              ],

                              // Size slider (always visible)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: Row(
                                  children: [
                                    Text('Size: '),
                                    Expanded(
                                      child: Slider(
                                        value: selectedSize,
                                        min: 20,
                                        max: 100,
                                        divisions: 8,
                                        label: selectedSize.round().toString(),
                                        onChanged: (value) {
                                          setState(() {
                                            selectedSize = value;
                                          });
                                        },
                                      ),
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
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildToolButton({
    required IconData icon,
    required String label,
    required VoidCallback? onPressed,
    Color? color,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.blue.shade400,
            foregroundColor: Colors.white,
            shape: CircleBorder(),
            padding: EdgeInsets.all(16),
          ),
          child: Icon(icon, size: 24),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
      ],
    );
  }
}
import 'dart:math'; // <-- Add this import for cos/sin
import 'package:flutter/material.dart';

// --- LikeButton Widget ---
class LikeButton extends StatefulWidget {
  final String label;
  const LikeButton({Key? key, this.label = "Like"}) : super(key: key);

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton>
    with SingleTickerProviderStateMixin {
  bool isLiked = false;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
      lowerBound: -0.1,
      upperBound: 0.1,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleLike() {
    setState(() {
      isLiked = !isLiked;
      if (isLiked) {
        _controller.forward(from: 0);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleLike,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF313131),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFF212121), width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.rotate(
                  angle: isLiked ? _controller.value : 0,
                  child: Icon(
                    isLiked ? Icons.favorite : Icons.favorite_border,
                    color: isLiked ? const Color(0xFFF52121) : Colors.white,
                    size: 32,
                  ),
                );
              },
            ),
            const SizedBox(width: 12),
            Text(
              widget.label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontFamily: 'Arial',
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// --- End LikeButton Widget ---

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: ListView.builder(
        itemCount: 5, // <-- Only show buttons 1 to 5
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              child: Text('Button ${index + 1}'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(buttonIndex: index + 1),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final int buttonIndex;
  const DetailScreen({Key? key, required this.buttonIndex}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Button $buttonIndex')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('You pressed Button $buttonIndex', style: TextStyle(fontSize: 24)),
            if (buttonIndex == 1) ...[
              const SizedBox(height: 24),
              LikeButton(),
            ],
            if (buttonIndex == 2) ...[
              const SizedBox(height: 24),
              CustomSwitch(),
            ],
            if (buttonIndex == 3) ...[
              const SizedBox(height: 24),
              CustomCheckbox(),
            ],
            if (buttonIndex == 4) ...[
              const SizedBox(height: 24),
              PixelCheckbox(),
            ],
            if (buttonIndex == 5) ...[
              const SizedBox(height: 24),
              LikeDislikeContainer(),
            ],
            // Buttons 6, 7, 8, 9, 10 have been removed
          ],
        ),
      ),
    );
  }
}

class CustomSwitch extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool>? onChanged;
  const CustomSwitch({Key? key, this.initialValue = false, this.onChanged}) : super(key: key);

  @override
  State<CustomSwitch> createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch> {
  late bool _value;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue;
  }

  void _toggleSwitch() {
    setState(() {
      _value = !_value;
      if (widget.onChanged != null) widget.onChanged!(_value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleSwitch,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.elasticOut,
        width: 56,
        height: 32,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: _value ? Color(0xFF0974F1) : Color(0xFF9FCCFA),
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 400),
              curve: Curves.elasticOut,
              left: _value ? 24 : 0,
              top: 0,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(50),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.4),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomCheckbox extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool>? onChanged;
  const CustomCheckbox({Key? key, this.initialValue = false, this.onChanged}) : super(key: key);

  @override
  State<CustomCheckbox> createState() => _CustomCheckboxState();
}

class _CustomCheckboxState extends State<CustomCheckbox> {
  late bool _checked;

  @override
  void initState() {
    super.initState();
    _checked = widget.initialValue;
  }

  void _toggle() {
    setState(() {
      _checked = !_checked;
      widget.onChanged?.call(_checked);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: Colors.grey[300], // <-- Add this line for visibility
          border: Border.all(color: Colors.white, width: 5),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Stack(
          children: [
            AnimatedScale(
              scale: _checked ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 100),
              curve: Curves.ease,
              child: Align(
                alignment: Alignment.center,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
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

class PixelCheckbox extends StatefulWidget {
  final String label;
  final bool initialValue;
  final ValueChanged<bool>? onChanged;
  const PixelCheckbox({
    Key? key,
    this.label = "ENABLE CHEATS",
    this.initialValue = false,
    this.onChanged,
  }) : super(key: key);

  @override
  State<PixelCheckbox> createState() => _PixelCheckboxState();
}

class _PixelCheckboxState extends State<PixelCheckbox>
    with SingleTickerProviderStateMixin {
  bool _checked = false;
  bool _glitch = false;
  late AnimationController _glitchController;

  @override
  void initState() {
    super.initState();
    _checked = widget.initialValue;
    _glitchController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _glitchController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _glitchController.reset();
        setState(() => _glitch = false);
      }
    });
  }

  @override
  void dispose() {
    _glitchController.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _checked = !_checked;
      widget.onChanged?.call(_checked);
    });
  }

  void _startGlitch() {
    setState(() => _glitch = true);
    _glitchController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      onTapDown: (_) => _startGlitch(),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _glitchController,
            builder: (context, child) {
              double glitchOffset = 0;
              if (_glitch) {
                final t = _glitchController.value;
                if (t < 0.2) glitchOffset = -1;
                else if (t < 0.4) glitchOffset = 1;
                else if (t < 0.6) glitchOffset = -1;
                else if (t < 0.8) glitchOffset = 1;
              }
              return Transform.translate(
                offset: Offset(glitchOffset, 0),
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: _checked
                        ? const Color(0xFF00CC66)
                        : (_glitch
                            ? const Color(0xFFFF8C42)
                            : const Color(0xFFFF6B35)),
                    border: Border.all(color: Colors.black, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black,
                        blurRadius: 0,
                        spreadRadius: 2,
                        offset: Offset(0, 0),
                      ),
                      BoxShadow(
                        color: Colors.white,
                        blurRadius: 0,
                        spreadRadius: 4,
                        offset: Offset(0, 0),
                      ),
                      BoxShadow(
                        color: Colors.black,
                        blurRadius: 0,
                        spreadRadius: 6,
                        offset: Offset(0, 0),
                      ),
                      BoxShadow(
                        color: const Color(0xFFD1451E),
                        blurRadius: 0,
                        spreadRadius: 0,
                        offset: Offset(0, 6),
                      ),
                      BoxShadow(
                        color: Colors.black,
                        blurRadius: 0,
                        spreadRadius: 2,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: _checked
                      ? Center(
                          child: Text(
                            "✓",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              shadows: [
                                Shadow(
                                  color: Colors.white,
                                  offset: Offset(1, 1),
                                  blurRadius: 0,
                                ),
                              ],
                            ),
                          ),
                        )
                      : null,
                ),
              );
            },
          ),
          const SizedBox(width: 12),
          Text(
            widget.label,
            style: const TextStyle(
              fontFamily: "Courier New",
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.black,
                  offset: Offset(2, 2),
                  blurRadius: 0,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LikeDislikeContainer extends StatefulWidget {
  const LikeDislikeContainer({Key? key}) : super(key: key);

  @override
  State<LikeDislikeContainer> createState() => _LikeDislikeContainerState();
}

class _LikeDislikeContainerState extends State<LikeDislikeContainer>
    with TickerProviderStateMixin {
  bool _closed = false;
  int _likeCount = 123;
  int _dislikeCount = 4;
  bool _liked = false;
  bool _disliked = false;
  late AnimationController _likeController;
  late AnimationController _dislikeController;

  @override
  void initState() {
    super.initState();
    _likeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _dislikeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
  }

  @override
  void dispose() {
    _likeController.dispose();
    _dislikeController.dispose();
    super.dispose();
  }

  void _close() {
    setState(() {
      _closed = true;
    });
  }

  void _toggleLike() {
    setState(() {
      if (!_liked) {
        _likeCount++;
        _likeController.forward(from: 0);
      } else {
        _likeCount--;
      }
      _liked = !_liked;
      if (_disliked && _liked) {
        _disliked = false;
        _dislikeCount--;
      }
    });
  }

  void _toggleDislike() {
    setState(() {
      if (!_disliked) {
        _dislikeCount++;
        _dislikeController.forward(from: 0);
      } else {
        _dislikeCount--;
      }
      _disliked = !_disliked;
      if (_liked && _disliked) {
        _liked = false;
        _likeCount--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_closed) return const SizedBox.shrink();
    return Center(
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF3B3B3B), Color(0xFF313131)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              right: 0,
              child: GestureDetector(
                onTap: _close,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: Colors.redAccent.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      "×",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 8),
                const Text(
                  "What did you think\nof this post?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFE9E9E9),
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Like Button
                    GestureDetector(
                      onTap: _toggleLike,
                      child: AnimatedBuilder(
                        animation: _likeController,
                        builder: (context, child) {
                          double scale = 1.0 + 0.2 * _likeController.value;
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              border: Border.all(color: Color(0xFFE0E0E0)),
                              borderRadius: BorderRadius.circular(50),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  blurRadius: _liked ? 5 : 15,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Text(
                                  '$_likeCount',
                                  style: TextStyle(
                                    color: Color(0xFFE9E9E9),
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Transform.scale(
                                  scale: scale,
                                  child: Icon(
                                    _liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    // Dislike Button
                    GestureDetector(
                      onTap: _toggleDislike,
                      child: AnimatedBuilder(
                        animation: _dislikeController,
                        builder: (context, child) {
                          double scale = 1.0 + 0.2 * _dislikeController.value;
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              border: Border.all(color: Color(0xFFE0E0E0)),
                              borderRadius: BorderRadius.circular(50),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  blurRadius: _disliked ? 5 : 15,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Transform.scale(
                                  scale: scale,
                                  child: Icon(
                                    _disliked ? Icons.thumb_down : Icons.thumb_down_outlined,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  '$_dislikeCount',
                                  style: TextStyle(
                                    color: Color(0xFFE9E9E9),
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AnimatedLikeButton extends StatefulWidget {
  const AnimatedLikeButton({Key? key}) : super(key: key);

  @override
  State<AnimatedLikeButton> createState() => _AnimatedLikeButtonState();
}

class _AnimatedLikeButtonState extends State<AnimatedLikeButton>
    with TickerProviderStateMixin {
  bool _liked = false;
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  late Animation<double> _circleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnim = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.6), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 0.6, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.ease));
    _circleAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleLike() {
    setState(() {
      _liked = !_liked;
      _controller.forward(from: 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleLike,
      child: SizedBox(
        width: 48,
        height: 48,
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedBuilder(
              animation: _circleAnim,
              builder: (context, child) {
                return Opacity(
                  opacity: _liked ? (1 - _circleAnim.value) : 0,
                  child: Container(
                    width: 35 * _circleAnim.value,
                    height: 35 * _circleAnim.value,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFE61A1A),
                        width: 1,
                      ),
                    ),
                  ),
                );
              },
            ),
            AnimatedBuilder(
              animation: _scaleAnim,
              builder: (context, child) {
                return Transform.scale(
                  scale: _scaleAnim.value,
                  child: Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    child: _HeartSVG(
                      color: _liked
                          ? const Color(0xFFE61A1A)
                          : Colors.white,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class UiLikeCheckbox extends StatefulWidget {
  const UiLikeCheckbox({Key? key}) : super(key: key);

  @override
  State<UiLikeCheckbox> createState() => _UiLikeCheckboxState();
}

class _UiLikeCheckboxState extends State<UiLikeCheckbox>
    with TickerProviderStateMixin {
  bool _checked = false;
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  late Animation<double> _burstAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnim = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.6), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 0.6, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.ease));
    _burstAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _checked = !_checked;
      _controller.forward(from: 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      child: SizedBox(
        width: 48,
        height: 48,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Burst effect (circles)
            AnimatedBuilder(
              animation: _burstAnim,
              builder: (context, child) {
                return Opacity(
                  opacity: _checked ? (1 - _burstAnim.value) : 0,
                  child: CustomPaint(
                    size: const Size(35, 35),
                    painter: _BurstPainter(_burstAnim.value, const Color(0xFFE61A1A)),
                  ),
                );
              },
            ),
            // Heart icon
            AnimatedBuilder(
              animation: _scaleAnim,
              builder: (context, child) {
                return Transform.scale(
                  scale: _scaleAnim.value,
                  child: Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    child: _HeartSVG(
                      color: _checked
                          ? const Color(0xFFE61A1A)
                          : Colors.white,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _HeartSVG extends StatelessWidget {
  final Color color;
  const _HeartSVG({required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 24,
      child: CustomPaint(
        painter: _HeartPainter(color),
      ),
    );
  }
}

class _HeartPainter extends CustomPainter {
  final Color color;
  _HeartPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final path = Path();
    path.moveTo(size.width * 0.5, size.height * 0.85);
    path.cubicTo(
      size.width * 0.5, size.height * 0.85,
      size.width * 0.1, size.height * 0.6,
      size.width * 0.1, size.height * 0.35,
    );
    path.cubicTo(
      size.width * 0.1, size.height * 0.15,
      size.width * 0.35, size.height * 0.05,
      size.width * 0.5, size.height * 0.25,
    );
    path.cubicTo(
      size.width * 0.65, size.height * 0.05,
      size.width * 0.9, size.height * 0.15,
      size.width * 0.9, size.height * 0.35,
    );
    path.cubicTo(
      size.width * 0.9, size.height * 0.6,
      size.width * 0.5, size.height * 0.85,
      size.width * 0.5, size.height * 0.85,
    );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_HeartPainter oldDelegate) => oldDelegate.color != color;
}

// Burst painter for the circles effect
class _BurstPainter extends CustomPainter {
  final double progress;
  final Color color;
  _BurstPainter(this.progress, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    if (progress == 0) return;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 * progress;
    final paint = Paint()
      ..color = color.withOpacity(1 - progress)
      ..style = PaintingStyle.fill;
    for (var i = 0; i < 8; i++) {
      final angle = i * (3.14159 * 2 / 8);
      final dx = center.dx + radius * 0.9 * cos(angle);
      final dy = center.dy + radius * 0.9 * sin(angle);
      canvas.drawCircle(Offset(dx, dy), 5 * (1 - progress), paint);
    }
  }

  @override
  bool shouldRepaint(_BurstPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}

// Add this above your DetailScreen class or with your other widgets

class SimpleCheckbox extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool>? onChanged;
  const SimpleCheckbox({Key? key, this.initialValue = false, this.onChanged}) : super(key: key);

  @override
  State<SimpleCheckbox> createState() => _SimpleCheckboxState();
}

class _SimpleCheckboxState extends State<SimpleCheckbox> {
  late bool _checked;

  @override
  void initState() {
    super.initState();
    _checked = widget.initialValue;
  }

  void _toggle() {
    setState(() {
      _checked = !_checked;
      widget.onChanged?.call(_checked);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          border: Border.all(color: Colors.white, width: 5),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Stack(
          children: [
            AnimatedScale(
              scale: _checked ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 100),
              curve: Curves.ease,
              child: Align(
                alignment: Alignment.center,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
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

class AnimatedCheckboxList extends StatefulWidget {
  const AnimatedCheckboxList({Key? key}) : super(key: key);

  @override
  State<AnimatedCheckboxList> createState() => _AnimatedCheckboxListState();
}

class _AnimatedCheckboxListState extends State<AnimatedCheckboxList> {
  final List<bool> _checked = [false, false, false, false];
  final List<String> _labels = ['One', 'Two', 'Three', 'Four'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(_labels.length, (i) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: GestureDetector(
            onTap: () {
              setState(() => _checked[i] = !_checked[i]);
            },
            child: Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        color: _checked[i] ? Color(0xFFFFC8C8) : Color(0xFF64CCC5),
                        borderRadius: BorderRadius.circular(5),
                        boxShadow: [
                          if (_checked[i])
                            BoxShadow(
                              color: Colors.pinkAccent.withOpacity(0.2),
                              blurRadius: 8,
                              spreadRadius: 1,
                            ),
                        ],
                      ),
                      transform: _checked[i]
                          ? Matrix4.translationValues(4, 4, 0)
                          : Matrix4.identity(),
                    ),
                    AnimatedScale(
                      scale: _checked[i] ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 200),
                      child: SizedBox(
                        width: 25,
                        height: 25,
                        child: CustomPaint(
                          painter: _CheckPainter(),
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 35,
                  height: 35,
                  margin: const EdgeInsets.only(left: -22),
                  decoration: BoxDecoration(
                    color: Color(0xFFDAFFFB),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  _labels[i],
                  style: const TextStyle(
                    fontSize: 22,
                    color: Color(0xFFFefefe),
                    fontFamily: 'Arial',
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _CheckPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Color(0xFFFefefe)
      ..style = PaintingStyle.fill;
    final path = Path();
    path.moveTo(size.width * 0.88, size.height * 0.21);
    path.cubicTo(
      size.width * 0.97, size.height * 0.31,
      size.width * 0.97, size.height * 0.57,
      size.width * 0.88, size.height * 0.67,
    );
    path.lineTo(size.width * 0.36, size.height * 0.88);
    path.cubicTo(
      size.width * 0.23, size.height * 0.93,
      size.width * 0.07, size.height * 0.77,
      size.width * 0.12, size.height * 0.64,
    );
    path.lineTo(size.width * 0.36, size.height * 0.88);
    path.lineTo(size.width * 0.88, size.height * 0.21);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_CheckPainter oldDelegate) => false;
}

class TisepseCheckboxList extends StatefulWidget {
  const TisepseCheckboxList({Key? key}) : super(key: key);

  @override
  State<TisepseCheckboxList> createState() => _TisepseCheckboxListState();
}

class _TisepseCheckboxListState extends State<TisepseCheckboxList> {
  final List<bool> _checked = [false, false, false, false];
  final List<String> _labels = ['One', 'Two', 'Three', 'Four'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(_labels.length, (i) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() => _checked[i] = !_checked[i]);
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        color: _checked[i] ? Color(0xFFFFC8C8) : Color(0xFF64CCC5),
                        borderRadius: BorderRadius.circular(5),
                        boxShadow: [
                          if (_checked[i])
                            BoxShadow(
                              color: Colors.pinkAccent.withOpacity(0.2),
                              blurRadius: 8,
                              spreadRadius: 1,
                            ),
                        ],
                      ),
                      transform: _checked[i]
                          ? Matrix4.translationValues(4, 4, 0)
                          : Matrix4.identity(),
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 25,
                      height: 25,
                      transform: _checked[i]
                          ? (Matrix4.identity()..rotateZ(2 * pi)..scale(1.0))
                          : (Matrix4.identity()..rotateZ(0)..scale(0.0)),
                      child: _SvgCheckIcon(),
                    ),
                  ],
                ),
              ),
              Container(
                width: 35,
                height: 35,
                margin: const EdgeInsets.only(left: -22),
                decoration: BoxDecoration(
                  color: Color(0xFFDAFFFB),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              const SizedBox(width: 16),
              Text(
                _labels[i],
                style: const TextStyle(
                  fontSize: 22,
                  color: Color(0xFFFefefe),
                  fontFamily: 'Arial',
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _SvgCheckIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(25, 25),
      painter: _SvgCheckPainter(),
    );
  }
}

class _SvgCheckPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Color(0xFFFefefe)
      ..style = PaintingStyle.fill;
    final path = Path();
    // This path matches the SVG from your HTML
    path.moveTo(size.width * 0.98, size.height * 0.21);
    path.cubicTo(
      size.width * 1.12, size.height * 0.33,
      size.width * 1.12, size.height * 0.65,
      size.width * 0.98, size.height * 0.77,
    );
    path.lineTo(size.width * 0.36, size.height * 0.98);
    path.cubicTo(
      size.width * 0.13, size.height * 1.03,
      size.width * -0.18, size.height * 0.77,
      size.width * 0.07, size.height * 0.64,
    );
    path.lineTo(size.width * 0.36, size.height * 0.98);
    path.lineTo(size.width * 0.98, size.height * 0.21);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_SvgCheckPainter oldDelegate) => false;
}

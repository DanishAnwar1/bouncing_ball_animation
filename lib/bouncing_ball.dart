import 'package:ball_animation/ball_widget.dart';
import 'package:flutter/material.dart';

class MyBouncingBall extends StatefulWidget {
  const MyBouncingBall({super.key});

  @override
  State<MyBouncingBall> createState() => _BouncingBallState();
}

class _BouncingBallState extends State<MyBouncingBall>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;

  // intializing animation controller
  @override
  void initState() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();

    _animationController.addListener(_updateBallPosition);
    super.initState();
  }

  // disposing animation controller to prevent memory leaks!
  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // ball size
  final double ballSize = 40;

  // ball x & y axis position!
  double ballXPos = 0;
  double ballYpos = 0;

  // ball x & y axis pixel movement!
  double ballXSpeed = 5;
  double ballYSpeed = 5;

  // helper method for updating the ball position!
  void _updateBallPosition() {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;

    // maximum width & height for ball vertical & horizontal movements
    final maxWidth = screenWidth - ballSize;
    final maxHeight = screenHeight - ballSize * 2;

    // now move ball from x & y position
    ballXPos += ballXSpeed;
    ballYpos += ballYSpeed;

    // checks ball x axis position to make sure ball visible on Screen!
    // And then reverse the position of the ball to make wall hit effect!
    if (ballXPos <= 0) {
      ballXPos = 0;
      ballXSpeed = -ballXSpeed;
      // upper if checks for left side and below else-if checks for right side!
    } else if (ballXPos >= maxWidth) {
      ballXPos = maxWidth;
      ballXSpeed = -ballXSpeed;
    }

    // checks ball y axis position to make sure ball visible on Screen!
    // And then reverse the position of the ball to make wall hit effect!
    if (ballYpos <= 0) {
      ballYpos = 0;
      ballYSpeed = -ballYSpeed;
      // upper if checks for top side and below else-if checks for bottom side!
    } else if (ballYpos >= maxHeight) {
      ballYpos = maxHeight;
      ballYSpeed = -ballYSpeed;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Center(
          child: Text(
            "BOUNCING BALL",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade900,
            ),
          ),
        ),
      ),
      body: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(ballXPos, ballYpos),
            child: MyBall(size: ballSize),
          );
        },
      ),
    );
  }
}


import 'package:flutter/cupertino.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimatedTextWidget extends StatelessWidget {
  final String text;
  final TextStyle textStyle;
  final Duration delay;

  const AnimatedTextWidget({
    Key? key,
    required this.text,
    required this.textStyle,
    required this.delay,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Animate(
      effects: [
        FadeEffect(duration: 800.ms, delay: delay),
        SlideEffect(duration: 800.ms, delay: delay, begin: Offset(0, 0.3), end: Offset.zero),
      ],
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: textStyle,
      ),
    );
  }
}
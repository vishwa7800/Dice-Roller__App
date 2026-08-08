import 'package:flutter/material.dart';
import 'constants.dart';

class DiceWidget extends StatefulWidget {
  final int value;
  final bool isRolling;

  const DiceWidget({
    super.key,
    required this.value,
    required this.isRolling,
  });

  @override
  State<DiceWidget> createState() => _DiceWidgetState();
}

class _DiceWidgetState extends State<DiceWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
  }

  @override
  void didUpdateWidget(DiceWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRolling && !oldWidget.isRolling) {
      _controller.repeat();
    } else if (!widget.isRolling && oldWidget.isRolling) {
      _controller.stop();
    }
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
        return Transform.rotate(
          angle: widget.isRolling ? _controller.value * 2 * 3.14159 : 0,
          child: Image.asset(
            AppConstants.getDiceImage(widget.value),
            width: 150,
            height: 150,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 150,
                height: 150,
                color: Colors.grey[300],
                child: Center(child: Text(widget.value.toString(), style: const TextStyle(fontSize: 40))),
              );
            },
          ),
        );
      },
    );
  }
}

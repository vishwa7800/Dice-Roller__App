import 'package:flutter/material.dart';
import 'constants.dart';
import 'dice_controller.dart';
import 'dice_widget.dart';

class SingleDiceScreen extends StatefulWidget {
  const SingleDiceScreen({super.key});

  @override
  State<SingleDiceScreen> createState() => _SingleDiceScreenState();
}

class _SingleDiceScreenState extends State<SingleDiceScreen> {
  final DiceController _controller = DiceController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.oneDie),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: _controller.isRolling ? null : _controller.reset,
            child: const Text(AppConstants.reset, style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DiceWidget(
              value: _controller.dice1,
              isRolling: _controller.isRolling,
            ),
            const SizedBox(height: 40),
            Text(
              _controller.isRolling ? 'Rolling...' : _controller.singleResultMessage,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 60),
            FilledButton.tonal(
              onPressed: _controller.isRolling ? null : _controller.rollSingle,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              ),
              child: const Text(AppConstants.rollDice),
            ),
          ],
        ),
      ),
    );
  }
}

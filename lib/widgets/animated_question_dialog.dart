import 'package:flutter/material.dart';

class AnimatedQuestionDialog extends StatefulWidget {
  final String title;
  final String content;
  final VoidCallback onClose;

  const AnimatedQuestionDialog({
    Key? key,
    required this.title,
    required this.content,
    required this.onClose,
  }) : super(key: key);

  @override
  _AnimatedQuestionDialogState createState() => _AnimatedQuestionDialogState();
}

class _AnimatedQuestionDialogState extends State<AnimatedQuestionDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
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
    return Center(
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AlertDialog(
          title: Text(widget.title),
          content: Text(widget.content),
          actions: [
            TextButton(
              onPressed: widget.onClose,
              child: const Text('ОК'),
            ),
          ],
        ),
      ),
    );
  }
}

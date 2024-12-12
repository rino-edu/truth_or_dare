import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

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

  String _getAnimationPath(String title) {
    // Возвращает путь к анимации в зависимости от заголовка
    if (title == "Правда") {
      return 'assets/animations/truth.json';
    } else if (title == "Действие") {
      return 'assets/animations/dare.json';
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AlertDialog(
          title: Column(
            children: [
              // Добавляем Lottie анимацию
              Lottie.asset(
                _getAnimationPath(widget.title),
                height: 200,
                width: 200,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 10),
              Text(widget.title, style: const TextStyle(fontSize: 24)),
            ],
          ),
          content: Text(
              widget.content,
              textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20
            ),
          ),
          actions: [
            TextButton(
              onPressed: widget.onClose,
              child: Text(
                'ОК',
                style: TextStyle(
                  color: theme.colorScheme.secondary,
                  fontSize: 20
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

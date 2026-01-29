import 'package:flutter/material.dart';

class SwipeToDelete extends StatelessWidget {
  const SwipeToDelete({
    super.key,
    required this.child,
    required this.onDismissed,
    required this.dismissKey,
  });

  final Widget child;
  final Function(DismissDirection) onDismissed;
  final Key dismissKey;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: dismissKey,
      direction: DismissDirection.endToStart,
      onDismissed: onDismissed,
      background: Container(
        color: Colors.redAccent,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: child,
    );
  }
}

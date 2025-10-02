import 'package:flutter/material.dart';

class CtaPremium extends StatelessWidget {
  const CtaPremium({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    // TODO: implement build
    return Container(
      width: screenWidth,
      padding: EdgeInsetsGeometry.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
            padding: EdgeInsetsGeometry.all(12),
            child: Text('💡', style: TextStyle(fontSize: 21)),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Controle total das suas contas",
                  style: TextStyle(
                    fontSize: 16,
                    color: Theme.of(context).primaryColor,
                  ),
                  softWrap: true, // garante quebra de linha
                ),
                Text(
                  "Experimente Premium",
                  style: TextStyle(
                    fontSize: 14,
                    color: Theme.of(context).primaryColor.withOpacity(0.15),
                  ),
                  softWrap: true, // garante quebra de linha
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

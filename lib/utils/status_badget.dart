import 'package:flutter/material.dart';

class BadgeStatus extends StatelessWidget {
  final String status;

  BadgeStatus({super.key, required this.status});

  // Dicionário de status com label e cor
  final Map<String, Map<String, dynamic>> statusConfig = {
    "approved": {
      "label": "Pago",
      "color": const Color.fromARGB(255, 4, 138, 62),
    },
    "pending": {
      "label": "Pendente",
      "color": const Color.fromARGB(255, 30, 61, 140),
    },
    "expired": {
      "label": "Atrasado",
      "color": const Color.fromARGB(255, 237, 132, 40),
    },
  };

  @override
  Widget build(BuildContext context) {
    final config =
        statusConfig[status] ?? {"label": "Desconhecido", "color": Colors.grey};

    final Color mainColor = config["color"];
    final String label = config["label"];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: mainColor.withOpacity(0.2), // cor fraquinha no fundo
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: mainColor, // cor forte no texto
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }
}

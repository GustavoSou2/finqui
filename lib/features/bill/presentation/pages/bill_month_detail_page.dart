import 'package:flutter/material.dart';
import 'package:finqui/utils/status_badget.dart';

class MonthDetailList extends StatelessWidget {
  const MonthDetailList({super.key});

  @override
  Widget build(BuildContext context) {
    final meses = [
      "Janeiro",
      "Fevereiro",
      "Março",
      "Abril",
      "Maio",
      "Junho",
      "Julho",
      "Agosto",
      "Setembro",
      "Outubro",
      "Novembro",
      "Dezembro",
    ];

    // Simulando dados de status e detalhes de cada mês
    final Map<String, String> statusMes = {
      "Janeiro": "approved",
      "Fevereiro": "approved",
      "Março": "approved",
      "Abril": "approved",
      "Maio": "approved",
      "Junho": "approved",
      "Julho": "approved",
      "Agosto": "expired",
      "Setembro": "pending",
      "Outubro": "pending",
      "Novembro": "pending",
      "Dezembro": "pending",
    };

    final Map<String, List<Map<String, String>>> detalhesMes = {
      "Janeiro": [
        {"valor": "R\$ 250,00", "data": "05/01/2025"},
      ],
      "Fevereiro": [
        {"valor": "R\$ 180,00", "data": "05/02/2025"},
      ],
      "Março": [
        {"valor": "R\$ 300,00", "data": "05/03/2025"},
      ],
      "Agosto": [
        {"valor": "R\$ 312,00", "data": "05/03/2025"},
      ],
      // Complete os demais meses se quiser
    };

    return Expanded(
      child: ListView.builder(
        itemCount: meses.length,
        itemBuilder: (context, index) {
          final mes = meses[index];
          final status = statusMes[mes] ?? "pending";
          final detalhes = detalhesMes[mes] ?? [];

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ExpansionTile(
              collapsedBackgroundColor: Colors.grey[100],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    mes,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  BadgeStatus(status: status),
                ],
              ),
              children: detalhes.map((item) {
                final isExpired = status == "expired";
                return ListTile(
                  title: Text("Valor: ${item['valor']}"),
                  subtitle: Text(
                    status == "approved"
                        ? "Pago em ${item['data']}"
                        : "Venceu em ${item['data']}",
                    style: TextStyle(
                      color: isExpired ? Colors.orange : Colors.grey[700],
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}

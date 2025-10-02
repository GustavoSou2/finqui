import 'package:finqui/features/bill/models/account.dart';
import 'package:finqui/features/bill/models/bill.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

class AccountDetailPage extends StatefulWidget {
  final Account account;
  final List<Bill> bills;

  const AccountDetailPage({
    super.key,
    required this.account,
    required this.bills,
  });

  @override
  State<AccountDetailPage> createState() => _AccountDetailPageState();
}

class _AccountDetailPageState extends State<AccountDetailPage> {
  int selectedYear = DateTime.now().year;

  // Calcula o status do mês baseado em bills e data de vencimento
  Bill _getBillForMonth(int month) {
    final bill = widget.bills.firstWhere(
      (b) => b.monthId == selectedYear * 100 + month,
      orElse: () => Bill(
        id: -1,
        accountId: widget.account.id,
        monthId: selectedYear * 100 + month,
        status: 'pendente',
        value: 0,
        dateToDue: DateTime(selectedYear, month, 28),
        notify: false,
      ),
    );

    if (bill.status == 'pago') return bill;

    if (DateTime.now().isAfter(bill.dateToDue)) {
      return bill.copyWith(status: 'atrasado');
    }
    return bill.copyWith(status: 'pendente');
  }

  void _markAsPaid(Bill bill) async {
    final TextEditingController controller = TextEditingController();
    double? valor;

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Marcar como pago"),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: "Valor pago"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () {
              valor = double.tryParse(controller.text);
              if (valor != null) Navigator.pop(context);
            },
            child: const Text("Confirmar"),
          ),
        ],
      ),
    );

    if (valor != null) {
      setState(() {
        final index = widget.bills.indexWhere((b) => b.monthId == bill.monthId);
        if (index != -1) {
          widget.bills[index] = widget.bills[index].copyWith(
            status: 'pago',
            value: valor!,
            datePaid: DateTime.now(),
          );
        } else {
          widget.bills.add(
            bill.copyWith(
              status: 'pago',
              value: valor!,
              datePaid: DateTime.now(),
            ),
          );
        }
      });
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pago':
        return Colors.green;
      case 'pendente':
        return Colors.orange;
      case 'atrasado':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'pago':
        return Icons.check_circle;
      case 'pendente':
        return Icons.schedule;
      case 'atrasado':
        return Icons.warning;
      default:
        return Icons.help;
    }
  }

  @override
  void initState() {
    super.initState();
    initializeDateFormatting('pt_BR', null);
  }

  @override
  Widget build(BuildContext context) {
    // Gera lista de meses 1..12
    final months = List.generate(12, (i) => i + 1);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.account.title),
        leading: BackButton(onPressed: () => {context.go('/home')}),
        actions: [
          // Seletor simples de ano
          DropdownButton<int>(
            value: selectedYear,
            items: List.generate(5, (i) => DateTime.now().year - i)
                .map((y) => DropdownMenuItem(value: y, child: Text("$y")))
                .toList(),
            onChanged: (v) {
              if (v != null) setState(() => selectedYear = v);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: months.map((month) {
            final bill = _getBillForMonth(month);
            final statusColor = _getStatusColor(bill.status);

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header do mês
                    Row(
                      children: [
                        Icon(_getStatusIcon(bill.status), color: statusColor),
                        const SizedBox(width: 8),
                        Text(
                          DateFormat.MMMM('pt_BR').format(
                            DateTime(selectedYear, month),
                          ),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          bill.status.toUpperCase(),
                          style: TextStyle(
                            color: statusColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Conteúdo conforme status
                    if (bill.status == 'pago') ...[
                      Text("Valor pago: R\$ ${bill.value.toStringAsFixed(2)}"),
                      Text(
                        "Data do pagamento: ${bill.datePaid != null ? DateFormat.yMd().format(bill.datePaid!) : '-'}",
                      ),
                      ElevatedButton(
                        onPressed: () => _markAsPaid(bill),
                        child: const Text("Editar pagamento"),
                      ),
                    ] else if (bill.status == 'pendente') ...[
                      Text(
                        "Data de vencimento: ${DateFormat.yMd().format(bill.dateToDue)}",
                      ),
                      ElevatedButton(
                        onPressed: () => _markAsPaid(bill),
                        child: const Text("Marcar como pago"),
                      ),
                    ] else if (bill.status == 'atrasado') ...[
                      Text(
                        "Atraso: ${DateTime.now().difference(bill.dateToDue).inDays} dias",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () => _markAsPaid(bill),
                        child: const Text("Marcar como pago"),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

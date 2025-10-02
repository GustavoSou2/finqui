import 'package:finqui/features/bill/models/bill.dart';

final List<Bill> bills = [
  // Luz
  Bill(
    id: 1,
    accountId: 1,
    monthId: 202509,
    status: 'pago',
    value: 120.0,
    dateToDue: DateTime(2025, 9, 10),
    datePaid: DateTime(2025, 9, 9),
  ),
  

  // Internet
  Bill(
    id: 4,
    accountId: 2,
    monthId: 202509,
    status: 'pago',
    value: 90.0,
    dateToDue: DateTime(2025, 9, 5),
    datePaid: DateTime(2025, 9, 4),
  ),

  // Netflix
  Bill(
    id: 6,
    accountId: 3,
    monthId: 202509,
    status: 'pago',
    value: 35.0,
    dateToDue: DateTime(2025, 9, 1),
    datePaid: DateTime(2025, 8, 31),
  ),
  Bill(
    id: 7,
    accountId: 3,
    monthId: 202510,
    status: 'pago',
    value: 190.0,
    dateToDue: DateTime(2025, 10, 1),
  ),
];

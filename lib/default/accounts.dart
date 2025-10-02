import 'package:finqui/features/bill/models/account.dart';

final List<Account> accounts = [
  Account(
    id: 1,
    title: "Conta de Luz",
    description: "Conta de luz residencial",
    idCategory: 1,
    categoryName: "Energia",
    emoji: "💡",
  ),
  Account(
    id: 2,
    title: "Internet",
    description: "Plano de internet fibra óptica",
    idCategory: 2,
    categoryName: "Internet",
    emoji: "🌐",
  ),
  Account(
    id: 3,
    title: "Netflix",
    description: "Assinatura mensal do streaming",
    idCategory: 3,
    categoryName: "Entretenimento",
    emoji: "🎬",
  ),
];

// account.dart
class Account {
  final int id;
  final String title; // Nome da conta, ex: Luz, Internet
  final String description; // Descrição detalhada
  final int idCategory;
  final String categoryName;
  final String emoji;
  final bool recurring; // Se a conta se repete todo mês

  Account({
    required this.id,
    required this.title,
    required this.description,
    required this.idCategory,
    required this.categoryName,
    required this.emoji,
    this.recurring = true,
  });
}

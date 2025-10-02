import 'package:flutter/material.dart';

class Category {
  final String name;
  final IconData icon;

  Category({required this.name, required this.icon});
}

class Categories extends StatelessWidget {
  const Categories({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Lista de categorias com ícones
    final List<Category> categories = [
      Category(name: 'Moradia', icon: Icons.house_outlined),
      Category(name: 'Comunicação', icon: Icons.wifi_outlined),
      Category(name: 'Transporte', icon: Icons.car_repair_outlined),
      Category(name: 'Saúde', icon: Icons.healing_outlined),
      Category(name: 'Entretenimento', icon: Icons.computer_outlined),
      Category(name: 'Financeiro', icon: Icons.card_travel_outlined),
      Category(name: 'Outros', icon: Icons.category_rounded),
    ];

    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final category = categories[index];
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Icon(
                  category.icon,
                  size: 20,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              SizedBox(height: 5),
              Text(category.name),
            ],
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';

class MonthScroll extends StatefulWidget {
  final ValueChanged<int> onMonthSelected; // callback para o pai

  const MonthScroll({super.key, required this.onMonthSelected});

  @override
  State<MonthScroll> createState() => _MonthScrollState();
}

class _MonthScrollState extends State<MonthScroll> {
  final ScrollController _scrollController = ScrollController();
  final List<String> meses = [
    "Jan",
    "Fev",
    "Mar",
    "Abr",
    "Mai",
    "Jun",
    "Jul",
    "Ago",
    "Set",
    "Out",
    "Nov",
    "Dez",
  ];

  int selectedIndex = DateTime.now().month - 1; // mês selecionado

  @override
  void initState() {
    super.initState();

    // Centraliza o mês atual
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final itemWidth = 80.0;
      final screenWidth = MediaQuery.of(context).size.width;
      final scrollPosition =
          selectedIndex * itemWidth - (screenWidth / 2 - itemWidth / 2);
      _scrollController.jumpTo(scrollPosition);
    });
  }

  void _onMonthTap(int index) {
    setState(() {
      selectedIndex = index;
    });

    // Emite para o pai
    widget.onMonthSelected(index + 1); // meses de 1 a 12
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        itemCount: meses.length,
        itemBuilder: (context, index) {
          final isSelected = index == selectedIndex;
          return GestureDetector(
            onTap: () => _onMonthTap(index),
            child: Container(
              width: 80,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: isSelected ? Colors.blueAccent : Colors.transparent,
                borderRadius: BorderRadius.circular(24),
              ),
              alignment: Alignment.center,
              child: Text(
                meses[index],
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey[100],
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 16,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

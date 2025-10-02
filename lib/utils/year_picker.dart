import 'package:flutter/material.dart';

/// Função para abrir o YearPicker como diálogo
Future<int?> showYearPickerDialog({
  required BuildContext context,
  required int startYear,
  required int endYear,
  required int initialYear,
}) async {
  int selectedYear = initialYear;

  return showDialog<int>(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Selecione o ano"),
        content: SizedBox(
          width: double.maxFinite,
          height: 300,
          child: ListView.builder(
            itemCount: endYear - startYear + 1,
            itemBuilder: (context, index) {
              final year = endYear - index; // <-- começa do maior
              final isSelected = year == selectedYear;

              return ListTile(
                selectedColor: isSelected
                    ? Colors.grey[300]
                    : Colors.transparent,
                title: Text(
                  year.toString(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: isSelected ? Colors.blue : Colors.black,

                    fontSize: 18,
                  ),
                ),
                onTap: () {
                  selectedYear = year;
                  Navigator.of(context).pop(selectedYear);
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(null),
            child: const Text("Cancelar"),
          ),
        ],
      );
    },
  );
}

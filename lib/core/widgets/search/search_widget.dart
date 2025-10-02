import 'package:flutter/material.dart';

class Search extends StatelessWidget {
  final ValueChanged<String> onSearchChanged;

  const Search({Key? key, required this.onSearchChanged}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Pesquisar...',
        prefixIcon: Icon(Icons.search, color: Colors.grey),
        contentPadding: EdgeInsets.all(6),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade300), // cinza claro
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).primaryColor, // cor primária do tema
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      onChanged: onSearchChanged,
    );
  }
}

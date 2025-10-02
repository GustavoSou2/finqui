import 'package:finqui/core/widgets/search/search_widget.dart';
import 'package:finqui/default/accounts.dart';
import 'package:finqui/default/bills.dart';
import 'package:finqui/features/bill/models/account.dart';
import 'package:finqui/features/bill/models/bill.dart';
import 'package:finqui/features/bill/presentation/widget/bill_card.dart';
import 'package:finqui/features/bill/presentation/pages/bill_month_detail_page.dart';
import 'package:finqui/utils/year_picker.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class BillPage extends StatefulWidget {
  const BillPage({super.key});

  @override
  State<BillPage> createState() => _BillPageState();
}

class _BillPageState extends State<BillPage> {
  // Lista original (importada do seu default/bills.dart)
  final List<Bill> _allBills = bills;
  final List<Account> _accounts = accounts;

  // Lista filtrada (mostrada na tela)
  List<Account> _filteredBills = [];

  @override
  void initState() {
    super.initState();
    _filteredBills = _accounts; // no início, mostra todas
  }

  void _handleSearch(String query) {
    // setState(() {
    //   if (query.isEmpty) {
    //     _filteredBills = _allBills;
    //   } else {
    //     _filteredBills = _allBills.where((bill) {
    //       final titleLower = bill.title.toLowerCase();
    //       final categoryLower = bill.categoryName.toLowerCase();
    //       final searchLower = query.toLowerCase();

    //       // filtra pelo título ou categoria
    //       return titleLower.contains(searchLower) ||
    //           categoryLower.contains(searchLower);
    //     }).toList();
    //   }
    // });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Contas",
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  const SizedBox(height: 20),
                  Search(onSearchChanged: _handleSearch),
                  const SizedBox(height: 20),
                  _listBills(context),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _listBills(BuildContext context) {
    if (_filteredBills.isEmpty) {
      return const Center(child: Text("Nenhuma conta encontrada"));
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _filteredBills.length,
      itemBuilder: (context, index) {
        final account = _filteredBills[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _billElevatedButton(account, context),
        );
      },
    );
  }

  Widget _billElevatedButton(Account account, BuildContext context) {
    // Pega a Account correspondente
    // Pega todos os Bills dessa Account
    final accountBills = _allBills
        .where((b) => b.accountId == account.id)
        .toList();

    return ElevatedButton(
      onPressed: () {
        context.go(
          '/account/${account.id}',
          extra: {'account': account, 'bills': accountBills},
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[200],
        foregroundColor: Colors.grey[200],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
        padding: const EdgeInsets.all(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(5),
                child: Text(account.emoji), // mostra emoji da Account
              ),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    account.title, // mostra título da Account
                    style: GoogleFonts.inter(
                      color: const Color.fromARGB(255, 9, 9, 29),
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    account.categoryName,
                    style: GoogleFonts.inter(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Icon(
            Icons.keyboard_arrow_right_rounded,
            color: Colors.grey,
            size: 20,
          ),
        ],
      ),
    );
  }
}

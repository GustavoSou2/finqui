import 'package:finqui/default/bills.dart';
import 'package:finqui/features/bill/presentation/widget/bill_card.dart';
import 'package:finqui/features/home/presentation/widgets/categories.dart';
import 'package:finqui/shared/components/cta_premium.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Gustavo Souza",
                            style: TextStyle(fontSize: 22, color: Colors.black),
                          ),
                          Text(
                            "05 de Setembro, 2025",
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.notifications_active_outlined,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Cards resumo
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 25,
                            horizontal: 15,
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Theme.of(context).primaryColor,
                                const Color.fromARGB(255, 78, 24, 242),
                              ],
                              begin: Alignment.bottomRight,
                              end: Alignment.topLeft,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Total pago",
                                style: TextStyle(
                                  color: Colors.white54,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                "R\$ 379,62",
                                style: GoogleFonts.montserrat(
                                  fontSize: screenWidth * 0.07,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Categorias
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: const [
                      Text(
                        "Categorias",
                        style: TextStyle(fontSize: 18, color: Colors.black),
                      ),
                    ],
                  ),
                  const Categories(),
                  const SizedBox(height: 20),

                  // CTA Premium
                  const CtaPremium(),
                  const SizedBox(height: 20),

                  // Contas
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "Contas",
                        style: TextStyle(fontSize: 18, color: Colors.black),
                      ),
                      Text(
                        "Ver mais",
                        style: TextStyle(fontSize: 14, color: Colors.blue),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Lista de Bills (scroll interno do body)
                  // Column(
                  //   children: List.generate(
                  //     bills.length,
                  //     (index) => Padding(
                  //       padding: const EdgeInsets.only(bottom: 12),
                  //       child: BillCard(bill: bills[index]),
                  //     ),
                  //   ),
                  // ),
                  const SizedBox(height: 20), // espaçamento final
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

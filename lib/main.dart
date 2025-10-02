import 'package:finqui/core/layout/main/main_app.dart';
import 'package:finqui/core/theme.dart';
import 'package:finqui/core/widgets/slash/slash.dart';
import 'package:finqui/features/bill/models/account.dart';
import 'package:finqui/features/bill/models/bill.dart';
import 'package:finqui/features/bill/presentation/pages/bill_detail.dart';
import 'package:finqui/features/login/presentation/pages/login_page.dart';
import 'package:finqui/features/bill/presentation/pages/bill_page.dart';

import 'package:finqui/theme/finqui_theme.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      initialLocation: '/splash',
      routes: [
        GoRoute(path: '/splash', builder: (_, __) => const SplashPage()),
        GoRoute(path: '/login', builder: (_, __) => const LoginPage()),
        GoRoute(path: '/home', builder: (_, __) => const MainApp()),
        GoRoute(
          path: '/account/:id',
          name: 'accountDetail',
          builder: (context, state) {
            final extra = state.extra as Map<String, dynamic>;

            final account = extra['account'] as Account;
            final bills = extra['bills'] as List<Bill>;

            return AccountDetailPage(account: account, bills: bills);
          },
        ),
      ],
      // redirect: (context, state) {
      //   final loggedIn = false; // seu estado de auth
      //   if (!loggedIn && state.uri.toString() != '/login') return '/login';
      //   return null; // sem redirecionamento
      // },
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: FinquiTheme.lightTheme, // tema claro
      darkTheme: FinquiTheme.darkTheme, // tema escuro
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}

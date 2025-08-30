import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:v_card/modals/contact_model.dart';
import 'package:v_card/pages/contact_detail_page.dart';
import 'package:v_card/pages/form_page.dart';
import 'package:v_card/pages/home_page.dart';
import 'package:v_card/pages/scan_page.dart';
import 'package:v_card/providers/contact_provider.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create: (context) => ContactProvider(),
    child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      builder: EasyLoading.init(),
      routerConfig: _router,
      title: 'Flutter Demo',
      theme: ThemeData(
        
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
     
    );
  }
}

final _router = GoRouter(
  debugLogDiagnostics: true,
  routes: [
      GoRoute(
        name: HomePage.routeName,
        path: HomePage.routeName,
        builder: (context, state) => HomePage(),
      routes: [
        GoRoute(
          path: ContactDetailPage.routeName,
          name: ContactDetailPage.routeName,
          builder: (context, state) => ContactDetailPage(id: state.extra! as int,),
          ),
        GoRoute(
          name: ScanPage.routeName,
          path: ScanPage.routeName,
          builder: (context, state) => ScanPage(),
          routes: [
            GoRoute(
              path: FormPage.routeName,
              name: FormPage.routeName,
              builder: (context, state)=> FormPage(contactModel: state.extra! as ContactModel,)
              )
          ]
          ),
      ]
      
        ),
  ]);


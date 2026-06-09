import 'package:flutter/material.dart';

import 'package:flutter_localizations/flutter_localizations.dart';

import 'l10n/app_localizations.dart';

import 'screens/tours_screen.dart';
import 'screens/login_screen.dart';

void main() {

  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    const CamTravelApp(),
  );
}

class CamTravelApp
    extends StatelessWidget {

  const CamTravelApp({
    super.key,
  });

  @override
  Widget build(
      BuildContext context) {

    return MaterialApp(

      // =====================
      // APP INFO
      // =====================

      debugShowCheckedModeBanner:
          false,

      title: 'CamTravel+',

      // =====================
      // LOCALIZATION
      // =====================

      localizationsDelegates: const [

        AppLocalizations.delegate,

        GlobalMaterialLocalizations
            .delegate,

        GlobalWidgetsLocalizations
            .delegate,

        GlobalCupertinoLocalizations
            .delegate,
      ],

      supportedLocales: const [

        Locale('en'),

        Locale('tr'),

        Locale('fr'),
      ],

      // =====================
      // THEME
      // =====================

     theme: ThemeData(

  brightness:
      Brightness.light,

  colorScheme:
      ColorScheme.fromSeed(

    seedColor:
        Colors.blue,
  ),

  useMaterial3: true,
),

darkTheme: ThemeData(

  brightness:
      Brightness.dark,

  colorScheme:
      ColorScheme.fromSeed(

    seedColor:
        Colors.blue,

    brightness:
        Brightness.dark,
  ),

  useMaterial3: true,
),

themeMode:
    ThemeMode.system,
      // =====================
      // HOME
      // =====================

      home:
          const LoginScreen(),

      // =====================
      // ROUTES
      // =====================

      routes: {

        '/tours':
            (context) =>
                const ToursScreen(),
      },
    );
  }
}
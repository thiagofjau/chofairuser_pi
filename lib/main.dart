

import 'package:chofair_user/info_handler/app_info.dart';
import 'package:chofair_user/splashScreen/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

//ARGB em material color
Map<int, Color> color = {
  50:  const Color.fromRGBO(136, 14, 79, .1),
  100: const Color.fromRGBO(136, 14, 79, .2),
  200: const Color.fromRGBO(136, 14, 79, 0.29),
  300: const Color.fromRGBO(136, 14, 79, .4),
  400: const Color.fromRGBO(136, 14, 79, .5),
  500: const Color.fromRGBO(136, 14, 79, .6),
  600: const Color.fromRGBO(136, 14, 79, .7),
  700: const Color.fromRGBO(136, 14, 79, .8),
  800: const Color.fromRGBO(136, 14, 79, .9),
  900: const Color(0xFF222222),
};
MaterialColor colorCustom = MaterialColor(0xFF222222, color);

void main() async {
  try {
    print('🚀 [DEBUG] Iniciando app...');
    WidgetsFlutterBinding.ensureInitialized();
    print('🚀 [DEBUG] WidgetsFlutterBinding inicializado');
    
    await Firebase.initializeApp();
    print('🚀 [DEBUG] Firebase inicializado com sucesso!');

    print('🚀 [DEBUG] Executando runApp...');
      runApp(
      MyApp(
        child: ChangeNotifierProvider(
          create: (context) => AppInfo(),
          child: MaterialApp(
            title: 'Chofair driver',
            theme: ThemeData(
              primarySwatch: colorCustom,
            ),
            home: const MySplashScreen(),
            debugShowCheckedModeBanner: false,
          ),
        ),
      ),
    );
    print('🚀 [DEBUG] App iniciado com sucesso!');
  } catch (e, stackTrace) {
    print('❌ [ERRO FATAL] Erro ao iniciar app: $e');
    print('❌ [STACK TRACE] $stackTrace');
  }
}

class MyApp extends StatefulWidget {
  final Widget? child;
  MyApp({key, this.child});

//reiniciar app, global variáveis e métodos, por conta de muitas telas criadas
  static void restartApp(BuildContext context) {
    context.findAncestorStateOfType<_MyAppState>()!.restartApp();
  }

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Key key = UniqueKey();
  void restartApp() {
    setState(() {
      key = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    return KeyedSubtree(
      key: key,
      child: widget.child!,
    );
  }
}

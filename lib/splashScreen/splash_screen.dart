import 'dart:async';
import 'package:chofair_user/assistants/assistant_methods.dart';
import 'package:chofair_user/authentication/login_screen.dart';
import 'package:chofair_user/global/global.dart';
import 'package:chofair_user/mainscreens/main_screen.dart';
import 'package:flutter/material.dart';

class MySplashScreen extends StatefulWidget
{
  const MySplashScreen({Key? key}) : super(key: key);

  @override
  _MySplashScreenState createState() => _MySplashScreenState();

}

class _MySplashScreenState extends State<MySplashScreen>
{

  startTimer() {
    print('⏱️ [DEBUG] startTimer iniciado');
    try {
      print('⏱️ [DEBUG] Verificando fAuth.currentUser...');
      if (fAuth.currentUser != null) {
        print('⏱️ [DEBUG] Usuário autenticado encontrado');
        AssistantMethods.readCurrentOnlineUserInfo();
      } else {
        print('⏱️ [DEBUG] Nenhum usuário autenticado');
      }
      
      print('⏱️ [DEBUG] Configurando Timer de 3 segundos...');
      Timer(const Duration(seconds: 3), () {
        print('⏰ [DEBUG] Timer de 3 segundos executado');
        try {
          if (fAuth.currentUser != null) {
            print('⏰ [DEBUG] Navegando para MainScreen...');
            currentFirebaseUser = fAuth.currentUser;
            if (mounted) {
              Navigator.pushReplacement(
                context, 
                MaterialPageRoute(builder: (c) => MainScreen()),
              );
            } else {
              print('⚠️ [AVISO] Widget desmontado, não navegando');
            }
          } else {
            print('⏰ [DEBUG] Navegando para LoginScreen...');
            if (mounted) {
              Navigator.pushReplacement(
                context, 
                MaterialPageRoute(builder: (c) => LoginScreen()),
              );
            } else {
              print('⚠️ [AVISO] Widget desmontado, não navegando');
            }
          }
        } catch (e, stackTrace) {
          print('❌ [ERRO] Erro no Timer callback: $e');
          print('❌ [STACK TRACE] $stackTrace');
        }
      });
    } catch (e, stackTrace) {
      print('❌ [ERRO] Erro no startTimer: $e');
      print('❌ [STACK TRACE] $stackTrace');
    }
  }

  @override
  void initState() {
    super.initState();
    print('🎯 [DEBUG] SplashScreen initState chamado');
    try {
      startTimer();
      print('🎯 [DEBUG] startTimer executado com sucesso');
    } catch (e, stackTrace) {
      print('❌ [ERRO] Erro no initState: $e');
      print('❌ [STACK TRACE] $stackTrace');
    }
  }

  @override
  Widget build(BuildContext context) {
  return Material(
    child: Container(
      color: const Color(0xFFFFFFFF),
    child: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("images/chofairlogo.png"),
          const SizedBox(height: 10),
          const Text(
            'Viage com segurança e preço justo!',
            style: TextStyle(
              fontSize: 28,
              color: Color(0xFFFFFFFF),
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ) ,
    ),
    )
    
  );
  }
}
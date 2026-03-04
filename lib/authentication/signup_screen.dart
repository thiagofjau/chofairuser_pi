import 'package:chofair_user/authentication/login_screen.dart';
import 'package:chofair_user/global/global.dart';
import 'package:chofair_user/splashScreen/splash_screen.dart';
import 'package:chofair_user/widgets/snack_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _celularController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  
  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nomeController.dispose();
    _emailController.dispose();
    _celularController.dispose();
    _senhaController.dispose();
    super.dispose();
  }

  Future<void> _validateAndRegister() async {
    // Validações
    if (_nomeController.text.trim().length < 3) {
      showRedSnackBar(context, 'Digite seu nome completo (mínimo 3 caracteres)');
      return;
    }
    
    if (!_emailController.text.trim().contains('@') || 
        !_emailController.text.trim().contains('.')) {
      showRedSnackBar(context, 'Insira um e-mail válido');
      return;
    }
    
    if (_celularController.text.trim().isEmpty || 
        _celularController.text.trim().length < 10 || 
        _celularController.text.trim().length > 15) {
      showRedSnackBar(context, 'Insira um número de celular válido');
      return;
    }
    
    if (_senhaController.text.trim().length < 6) {
      showRedSnackBar(context, 'A senha deve ter pelo menos 6 caracteres');
      return;
    }

    await _createAccount();
  }

  Future<void> _createAccount() async {
    setState(() => _isLoading = true);

    try {
      final UserCredential userCredential = await fAuth.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _senhaController.text.trim(),
      );

      final User? firebaseUser = userCredential.user;

      if (firebaseUser != null) {
        // Salvar dados do usuário no Database
        final Map<String, dynamic> userMap = {
          "id": firebaseUser.uid,
          "name": _nomeController.text.trim(),
          "email": _emailController.text.trim(),
          "phone": _celularController.text.trim(),
        };
        
        DatabaseReference usersRef = FirebaseDatabase.instance.ref().child("users");
        await usersRef.child(firebaseUser.uid).set(userMap);

        currentFirebaseUser = firebaseUser;
        
        if (mounted) {
          showGreenSnackBar(context, 'Conta criada com sucesso! Bem-vindo!');
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (c) => const MySplashScreen()),
          );
        }
      }
    } on FirebaseAuthException catch (e) {
      setState(() => _isLoading = false);
      
      String errorMessage;
      switch (e.code) {
        case 'email-already-in-use':
          errorMessage = 'Este e-mail já está cadastrado. Utilize outro ou recupere sua senha';
          break;
        case 'invalid-email':
          errorMessage = 'E-mail inválido';
          break;
        case 'weak-password':
          errorMessage = 'Senha muito fraca. Use letras, números e símbolos';
          break;
        default:
          errorMessage = 'Erro ao criar conta: ${e.message}';
      }
      
      if (mounted) {
        showRedSnackBar(context, errorMessage);
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        showRedSnackBar(context, 'Erro inesperado: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo
                Image.asset(
                  "images/chofairlogo.png",
                  height: 120,
                  width: 120,
                  fit: BoxFit.contain,
                ),
                
                const SizedBox(height: 32),
                
                // Título
                const Text(
                  'CRIAR CONTA',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF222222),
                  ),
                ),
                
                const SizedBox(height: 8),
                
                const Text(
                  'Registrar como passageiro',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                
                const SizedBox(height: 32),
                
                // Card com campos de cadastro
                Card(
                  elevation: 2,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        // Campo Nome
                        TextField(
                          controller: _nomeController,
                          textInputAction: TextInputAction.next,
                          enabled: !_isLoading,
                          decoration: InputDecoration(
                            labelText: 'Nome Completo',
                            prefixIcon: const Icon(Icons.person, color: Color(0xFF222222)),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.grey[300]!),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Color(0xFF222222), width: 2),
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Campo E-mail
                        TextField(
                          controller: _emailController,
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.emailAddress,
                          enabled: !_isLoading,
                          decoration: InputDecoration(
                            labelText: 'E-mail',
                            prefixIcon: const Icon(Icons.email, color: Color(0xFF222222)),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.grey[300]!),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Color(0xFF222222), width: 2),
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Campo Celular
                        TextField(
                          controller: _celularController,
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.phone,
                          enabled: !_isLoading,
                          decoration: InputDecoration(
                            labelText: 'Celular',
                            prefixIcon: const Icon(Icons.phone, color: Color(0xFF222222)),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.grey[300]!),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Color(0xFF222222), width: 2),
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Campo Senha
                        TextField(
                          controller: _senhaController,
                          obscureText: _obscurePassword,
                          textInputAction: TextInputAction.done,
                          enabled: !_isLoading,
                          onSubmitted: (_) => _validateAndRegister(),
                          decoration: InputDecoration(
                            labelText: 'Senha',
                            prefixIcon: const Icon(Icons.lock, color: Color(0xFF222222)),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword ? Icons.visibility_off : Icons.visibility,
                                color: Colors.grey,
                              ),
                              onPressed: () {
                                setState(() => _obscurePassword = !_obscurePassword);
                              },
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.grey[300]!),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Color(0xFF222222), width: 2),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Botão Criar Conta
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _validateAndRegister,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF222222),
                      disabledBackgroundColor: Colors.grey[400],
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            'CRIAR CONTA',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Link para Login
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Já tem uma conta?',
                      style: TextStyle(color: Colors.grey),
                    ),
                    TextButton(
                      onPressed: _isLoading
                          ? null
                          : () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (c) => LoginScreen()),
                              );
                            },
                      child: const Text(
                        'Entrar',
                        style: TextStyle(
                          color: Color(0xFF222222),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


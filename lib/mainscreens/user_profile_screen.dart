import 'package:chofair_user/authentication/login_screen.dart';
import 'package:chofair_user/global/global.dart';
import 'package:chofair_user/widgets/user_profile_components.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: const Color(0xFF222222),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Minha Conta',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header do perfil
            ProfileHeader(
              name: userModelCurrentInfo?.name ?? 'Usuário',
              email: userModelCurrentInfo?.email ?? 'email@exemplo.com',
              phone: userModelCurrentInfo?.phone,
              photoUrl: null, // TODO: Implementar foto de perfil
              rating: 4.8, // TODO: Buscar rating real do usuário
              totalTrips: 0, // TODO: Buscar total de viagens
              onEditProfile: () {
                // TODO: Implementar edição de perfil
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Edição de perfil em breve!')),
                );
              },
            ),
            
            const SizedBox(height: 16),
            
            // Estatísticas
            UsageStatsCard(
              totalTrips: 0, // TODO: Buscar dados reais
              totalSpent: 'R\$ 0,00',
              favoriteDestination: 'Centro',
              mostUsedTime: 'Manhã',
            ),
            
            const SizedBox(height: 8),
            
            // Menu de opções
            _buildMenuSection('Conta', [
              ProfileMenuCard(
                title: 'Editar Perfil',
                subtitle: 'Nome, telefone, foto',
                icon: Icons.person_outline,
                onTap: () {
                  // TODO: Navegar para tela de edição de perfil
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Edição de perfil em breve!')),
                  );
                },
              ),
              ProfileMenuCard(
                title: 'Métodos de Pagamento',
                subtitle: 'Cartões e formas de pagamento',
                icon: Icons.credit_card_outlined,
                onTap: () {
                  // TODO: Navegar para tela de pagamento
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Métodos de pagamento em breve!')),
                  );
                },
              ),
              ProfileMenuCard(
                title: 'Endereços Salvos',
                subtitle: 'Casa, trabalho, favoritos',
                icon: Icons.bookmark_border,
                onTap: () {
                  // TODO: Navegar para tela de favoritos
                  Navigator.pushNamed(context, '/favorites');
                },
              ),
            ]),
            
            const SizedBox(height: 8),
            
            _buildMenuSection('Preferências', [
              ProfileMenuCard(
                title: 'Notificações',
                subtitle: 'Gerencie suas notificações',
                icon: Icons.notifications_outlined,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Notificações em breve!')),
                  );
                },
              ),
              ProfileMenuCard(
                title: 'Privacidade',
                subtitle: 'Controle seus dados',
                icon: Icons.lock_outline,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Privacidade em breve!')),
                  );
                },
              ),
            ]),
            
            const SizedBox(height: 8),
            
            _buildMenuSection('Suporte', [
              ProfileMenuCard(
                title: 'Ajuda',
                subtitle: 'Central de ajuda e FAQ',
                icon: Icons.help_outline,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Ajuda em breve!')),
                  );
                },
              ),
              ProfileMenuCard(
                title: 'Sobre',
                subtitle: 'Versão 1.0.0',
                icon: Icons.info_outline,
                onTap: () {
                  showAboutDialog(
                    context: context,
                    applicationName: 'Chofair User',
                    applicationVersion: '1.0.0',
                    applicationIcon: const FlutterLogo(size: 48),
                    children: [
                      const Text('Aplicativo de solicitação de corridas.'),
                      const SizedBox(height: 8),
                      const Text('© 2026 Chofair. Todos os direitos reservados.'),
                    ],
                  );
                },
              ),
            ]),
            
            const SizedBox(height: 16),
            
            // Botão de logout
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _showLogoutDialog(context),
                  icon: const Icon(Icons.logout, color: Colors.red),
                  label: const Text(
                    'Sair da Conta',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 24, bottom: 8, top: 8),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
              letterSpacing: 0.5,
            ),
          ),
        ),
        ...items,
      ],
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Sair da conta?'),
        content: const Text('Tem certeza que deseja sair da sua conta?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              FirebaseAuth.instance.signOut();
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (c) => const LoginScreen()),
              );
            },
            child: const Text(
              'Sair',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:chofair_user/widgets/user_profile_components.dart';
import 'package:flutter/material.dart';

class FavoriteLocationsScreen extends StatefulWidget {
  const FavoriteLocationsScreen({super.key});

  @override
  State<FavoriteLocationsScreen> createState() => _FavoriteLocationsScreenState();
}

class _FavoriteLocationsScreenState extends State<FavoriteLocationsScreen> {
  // TODO: Integrar com Firebase para salvar/carregar favoritos
  final List<Map<String, dynamic>> _favorites = [
    {
      'id': '1',
      'title': 'Casa',
       'address': 'Rua Exemplo, 123 - Centro',
      'icon': Icons.home_rounded,
    },
    {
      'id': '2',
      'title': 'Trabalho',
      'address': 'Av. Principal, 456 - Jardim',
      'icon': Icons.work_rounded,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Locais Favoritos',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        centerTitle: false,
      ),
      body: _favorites.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.only(top: 16, bottom: 100),
              itemCount: _favorites.length,
              itemBuilder: (context, index) {
                final favorite = _favorites[index];
                return FavoriteLocationCard(
                  title: favorite['title'],
                  address: favorite['address'],
                  icon: favorite['icon'],
                  onTap: () {
                    // TODO: Usar este local como destino
                    Navigator.pop(context, favorite);
                  },
                  onEdit: () => _showEditDialog(favorite),
                  onDelete: () => _showDeleteDialog(favorite['id']),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddFavoriteDialog,
        backgroundColor: const Color(0xFF222222),
        label: const Text(
          'Adicionar Local',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        icon: const Icon(Icons.add_location),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.bookmark_border,
            size: 80,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          Text(
            'Nenhum local favorito',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Adicione locais que você visita com frequência',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: _showAddFavoriteDialog,
            icon: const Icon(Icons.add_location),
            label: const Text('Adicionar Local'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF222222),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddFavoriteDialog() {
    final titleController = TextEditingController();
    final addressController = TextEditingController();
    IconData selectedIcon = Icons.location_on;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(20)),
        title: const Text('Adicionar Local Favorito'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Nome',
                  hintText: 'Ex: Casa, Trabalho, Academia',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: addressController,
                decoration: const InputDecoration(
                  labelText: 'Endereço',
                  hintText: 'Digite o endereço completo',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 16),
              const Text(
                'Escolha um ícone:',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 12,
                children: [
                  _buildIconOption(Icons.home_rounded, selectedIcon == Icons.home_rounded),
                  _buildIconOption(Icons.work_rounded, selectedIcon == Icons.work_rounded),
                  _buildIconOption(Icons.fitness_center, selectedIcon == Icons.fitness_center),
                  _buildIconOption(Icons.shopping_bag, selectedIcon == Icons.shopping_bag),
                  _buildIconOption(Icons.local_hospital, selectedIcon == Icons.local_hospital),
                  _buildIconOption(Icons.school, selectedIcon == Icons.school),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty && addressController.text.isNotEmpty) {
                setState(() {
                  _favorites.add({
                    'id': DateTime.now().millisecondsSinceEpoch.toString(),
                    'title': titleController.text,
                    'address': addressController.text,
                    'icon': selectedIcon,
                  });
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Local adicionado com sucesso!')),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF222222),
            ),
            child: const Text('Adicionar'),
          ),
        ],
      ),
    );
  }

  Widget _buildIconOption(IconData icon, bool isSelected) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF222222) : Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        icon,
        color: isSelected ? Colors.white : Colors.grey[600],
      ),
    );
  }

  void _showEditDialog(Map<String, dynamic> favorite) {
    // TODO: Implementar edição de favorito
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Edição em breve!')),
    );
  }

  void _showDeleteDialog(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Remover local?'),
        content: const Text('Tem certeza que deseja remover este local favorito?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _favorites.removeWhere((fav) => fav['id'] == id);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Local removido!')),
              );
            },
            child: const Text(
              'Remover',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}

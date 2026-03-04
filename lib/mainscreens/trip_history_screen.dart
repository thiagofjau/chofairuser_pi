import 'package:chofair_user/widgets/user_profile_components.dart';
import 'package:flutter/material.dart';

class TripHistoryScreen extends StatefulWidget {
  const TripHistoryScreen({super.key});

  @override
  State<TripHistoryScreen> createState() => _TripHistoryScreenState();
}

class _TripHistoryScreenState extends State<TripHistoryScreen> {
  // TODO: Integrar com Firebase para carregar histórico real
  final List<Map<String, dynamic>> _tripHistory = [
    {
      'id': '1',
      'from': 'Rua Exemplo, 123 - Centro',
      'to': 'Av. Principal, 456 - Jardim',
      'date': '04/03/2026 às 14:30',
      'price': 'R\$ 25,50',
      'driverName': 'João Silva',
      'rating': 5.0,
    },
    {
      'id': '2',
      'from': 'Shopping Center',
      'to': 'Casa - Rua Exemplo, 123',
      'date': '03/03/2026 às 19:15',
      'price': 'R\$ 18,00',
      'driverName': 'Maria Santos',
      'rating': 4.5,
    },
    {
      'id': '3',
      'from': 'Aeroporto Internacional',
      'to': 'Hotel Downtown',
      'date': '01/03/2026 às 10:20',
      'price': 'R\$ 45,00',
      'driverName': 'Pedro Oliveira',
      'rating': 5.0,
    },
  ];

  String _selectedFilter = 'Todos';
  final List<String> _filterOptions = ['Todos', 'Última semana', 'Último mês', 'Último ano'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Histórico de Viagens',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        centerTitle: false,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.filter_list),
            onSelected: (value) {
              setState(() {
                _selectedFilter = value;
              });
              // TODO: Filtrar viagens por período
            },
            itemBuilder: (context) => _filterOptions.map((option) {
              return PopupMenuItem(
                value: option,
                child: Row(
                  children: [
                    if (_selectedFilter == option)
                      const Icon(Icons.check, size: 18)
                    else
                      const SizedBox(width: 18),
                    const SizedBox(width: 8),
                    Text(option),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
      body: _tripHistory.isEmpty
          ? _buildEmptyState()
          : Column(
              children: [
                // Resumo
                _buildSummaryCard(),
                
                // Lista de viagens
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: _tripHistory.length,
                    itemBuilder: (context, index) {
                      final trip = _tripHistory[index];
                      return TripHistoryCard(
                        from: trip['from'],
                        to: trip['to'],
                        date: trip['date'],
                        price: trip['price'],
                        driverName: trip['driverName'],
                        rating: trip['rating'],
                        onTap: () => _showTripDetails(trip),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildSummaryCard() {
    // TODO: Calcular valores reais do Firebase
    final totalTrips = _tripHistory.length;
    final totalSpent = _calculateTotalSpent();
    
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF222222),
            const Color(0xFF333333),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildSummaryItem(
            icon: Icons.local_taxi,
            label: 'Viagens em $_selectedFilter',
            value: totalTrips.toString(),
          ),
          Container(
            width: 1,
            height: 40,
            color: Colors.white.withOpacity(0.2),
          ),
          _buildSummaryItem(
            icon: Icons.attach_money,
            label: 'Total Gasto',
            value: totalSpent,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white.withOpacity(0.8),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  String _calculateTotalSpent() {
    double total = 0;
    for (var trip in _tripHistory) {
      final priceStr = trip['price'].toString().replaceAll('R\$ ', '').replaceAll(',', '.');
      total += double.tryParse(priceStr) ?? 0;
    }
    return 'R\$ ${total.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.history,
            size: 80,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          Text(
            'Nenhuma viagem ainda',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Seu histórico de viagens aparecerá aqui',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  void _showTripDetails(Map<String, dynamic> trip) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            const Text(
              'Detalhes da Viagem',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            
            _buildDetailRow(Icons.calendar_today, 'Data', trip['date']),
            const SizedBox(height: 16),
            _buildDetailRow(Icons.person, 'Motorista', trip['driverName']),
            const SizedBox(height: 16),
            _buildDetailRow(Icons.star, 'Avaliação', '${trip['rating']} estrelas'),
            const SizedBox(height: 16),
            _buildDetailRow(Icons.attach_money, 'Valor Pago', trip['price']),
            
            const Divider(height: 32),
            
            _buildDetailRow(Icons.radio_button_checked, 'De', trip['from']),
            const SizedBox(height: 16),
            _buildDetailRow(Icons.location_on, 'Para', trip['to']),
            
            const SizedBox(height: 24),
            
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // TODO: Solicitar ajuda/suporte
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Suporte em breve!')),
                      );
                    },
                    icon: const Icon(Icons.help_outline, size: 18),
                    label: const Text('Ajuda'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // TODO: Repetir viagem
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Repetir viagem em breve!')),
                      );
                    },
                    icon: const Icon(Icons.refresh, size: 18),
                    label: const Text('Repetir'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF222222),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'login_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({Key? key}) : super(key: key);

  @override
  _AdminDashboardScreenState createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final AuthService _authService = AuthService();

  // Lista de oficinas fictícias aguardando aprovação do ADM
  final List<Map<String, String>> _solicitacoesPendentes = [
    {
      'id': '1',
      'nome': 'Oficina Mecânica Flow Premium',
      'endereco': 'Rua das Flores, 123 - Centro',
      'dono': 'gestor.oficina@email.com'
    },
    {
      'id': '2',
      'nome': 'Auto Elétrica Faísca',
      'endereco': 'Av. Central, 456 - Alvorada',
      'dono': 'faisca.autos@email.com'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header Superior do ADM
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 50, left: 24, right: 24, bottom: 24),
            decoration: const BoxDecoration(
              color: Color(0xFF1C3144), // Um azul escuro imponente para o ADM
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Painel de Controle', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    Text('Administrador Geral', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.logout, color: Colors.redAccent),
                  onPressed: () async {
                    await _authService.deslogarUsuario();
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                      (route) => false,
                    );
                  },
                )
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Título da Lista
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Row(
              children: [
                const Icon(Icons.gavel_outlined, color: Color(0xFF1C3144)),
                const SizedBox(width: 8),
                Text(
                  'Solicitações Pendentes (${_solicitacoesPendentes.length})',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Lista de solicitações para o ADM aprovar ou rejeitar
          Expanded(
            child: _solicitacoesPendentes.isEmpty
                ? const Center(child: Text('Nenhuma solicitação pendente! 🎉'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    itemCount: _solicitacoesPendentes.length,
                    itemBuilder: (context, index) {
                      final item = _solicitacoesPendentes[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.grey.shade200),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 6)],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item['nome']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            const SizedBox(height: 4),
                            Text('Endereço: ${item['endereco']!}', style: const TextStyle(color: Colors.grey, fontSize: 13)),
                            Text('Solicitante: ${item['dono']!}', style: const TextStyle(color: Colors.grey, fontSize: 12, fontStyle: FontStyle.italic)),
                            const Divider(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton(
                                  onPressed: () {
                                    setState(() {
                                      _solicitacoesPendentes.removeAt(index);
                                    });
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Cadastro Recusado.'), backgroundColor: Colors.redAccent),
                                    );
                                  },
                                  child: const Text('RECUSAR', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                                ),
                                const SizedBox(width: 8),
                                ElevatedButton(
                                  onPressed: () {
                                    setState(() {
                                      _solicitacoesPendentes.removeAt(index);
                                    });
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Oficina Aprovada com Sucesso! 🚀'), backgroundColor: Colors.green),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  ),
                                  child: const Text('APROVAR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                ),
                              ],
                            )
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
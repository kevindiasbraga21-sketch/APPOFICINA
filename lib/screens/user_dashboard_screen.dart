import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'login_screen.dart';

class UserDashboardScreen extends StatefulWidget {
  const UserDashboardScreen({Key? key}) : super(key: key);

  @override
  _UserDashboardScreenState createState() => _UserDashboardScreenState();
}

class _UserDashboardScreenState extends State<UserDashboardScreen> {
  int _indiceAtual = 0;

  // Lista com as 3 telas principais do fluxo do Usuário
  final List<Widget> _telas = [
    const AbaExplorar(),
    const AbaAgenda(),
    const AbaPerfil(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _telas[_indiceAtual],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceAtual,
        onTap: (index) {
          setState(() {
            _indiceAtual = index;
          });
        },
        selectedItemColor: const Color(0xFF4A77AE),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Explorar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined),
            label: 'Agenda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 1ª ABA: EXPLORAR (BUSCA DE OFICINAS)
// ==========================================
class AbaExplorar extends StatelessWidget {
  const AbaExplorar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Azul com mini Avatar e Campo de CEP
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 50, left: 24, right: 24, bottom: 24),
              decoration: const BoxDecoration(
                color: Color(0xFF4A77AE),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Saudação no topo esquerdo
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: const Color(0xFFFFD700).withOpacity(0.3),
                        radius: 18,
                        child: const Text('F', style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Bem-vindo,', style: TextStyle(color: Colors.white70, fontSize: 12)),
                          Text('Felipe', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 25),
                  const Text(
                    'Onde está o seu veículo hoje?',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  // Input de CEP
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Digite seu CEP para localizar',
                      prefixIcon: const Icon(Icons.location_on_outlined, color: Color(0xFFFFD700)),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Botão de Busca Dourado
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD4A333),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      ),
                      child: const Text(
                        'BUSCAR OFICINAS PRÓXIMAS',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ),
                  )
                ],
              ),
            ),

            // Lista de Oficinas Disponíveis
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Oficinas Disponíveis',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  IconButton(
                    icon: const Icon(Icons.tune, color: Colors.grey),
                    onPressed: () {},
                  )
                ],
              ),
            ),

            // Cards de Exemplo das Oficinas
            const CardOficina(nome: 'Oficina Mecânica Flow 1'),
            const CardOficina(nome: 'Oficina Mecânica Flow 2'),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// Widget auxiliar para os Cards das oficinas
class CardOficina extends StatelessWidget {
  final String nome;
  const CardOficina({Key? key, required this.nome}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, spreadRadius: 2),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.directions_car_filled, color: Color(0xFF4A77AE), size: 30),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nome, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                const Text('Especialista em Freios e Suspensão', style: TextStyle(color: Colors.grey, fontSize: 13)),
                const SizedBox(height: 6),
                Row(
                  children: const [
                    Icon(Icons.star, color: Color(0xFFFFD700), size: 16),
                    SizedBox(width: 4),
                    Text('4.9 ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    Text('(120 avaliações)', style: TextStyle(color: Colors.grey, fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 38,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.grey),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    child: const Text(
                      'VER SERVIÇOS E AGENDAR',
                      style: TextStyle(color: Colors.black87, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

// ==========================================
// 2ª ABA: AGENDA (MEUS AGENDAMENTOS)
// ==========================================
class AbaAgenda extends StatelessWidget {
  const AbaAgenda({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Seus Agendamentos', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, spreadRadius: 1),
                ],
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.calendar_today, color: Colors.green, size: 24),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Troca de Óleo - Oficina Flow 1', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        SizedBox(height: 4),
                        Text('Data: 25/05/2026 às 14:00', style: TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 3ª ABA: PERFIL DO USUÁRIO
// ==========================================
class AbaPerfil extends StatelessWidget {
  const AbaPerfil({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final AuthService _authService = AuthService(); // Instanciado para usar no logout

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header Superior Curto Azul
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 50, left: 24, bottom: 16),
            color: const Color(0xFF4A77AE),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFFFFD700).withOpacity(0.3),
                  radius: 16,
                  child: const Text('F', style: TextStyle(color: Color(0xFFFFD700), fontSize: 12, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Bem-vindo,', style: TextStyle(color: Colors.white70, fontSize: 11)),
                    Text('Felipe', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                  ],
                )
              ],
            ),
          ),

          const SizedBox(height: 30),

          // Avatar Gigante Central de Perfil
          CircleAvatar(
            radius: 50,
            backgroundColor: const Color(0xFF4A77AE).withOpacity(0.8),
            child: const Icon(Icons.person, size: 60, color: Colors.white),
          ),
          const SizedBox(height: 12),
          const Text('Felipe', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
          const Text('felipe@email.com', style: TextStyle(fontSize: 14, color: Colors.grey)),

          const SizedBox(height: 40),

          // Botões de Opção da Lista do Perfil
          ItemMenuPerfil(
            icone: Icons.notifications_none, 
            texto: 'Notificações', 
            onTap: () {},
          ),
          ItemMenuPerfil(
            icone: Icons.star_border, 
            texto: 'Avaliar App', 
            onTap: () {},
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0),
            child: Divider(),
          ),
          ItemMenuPerfil(
            icone: Icons.logout, 
            texto: 'Sair da Conta', 
            corTexto: Colors.redAccent, 
            onTap: () async {
              // ARRUMADO: Executa o logout no Firebase e retorna limpando as telas até a tela de Login
              await _authService.deslogarUsuario();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}

// Widget auxiliar para as linhas de menu do Perfil
class ItemMenuPerfil extends StatelessWidget {
  final IconData icone;
  final String texto;
  final Color corTexto;
  final VoidCallback onTap;

  const ItemMenuPerfil({
    Key? key,
    required this.icone,
    required this.texto,
    this.corTexto = Colors.black87,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      leading: Icon(icone, color: corTexto == Colors.redAccent ? Colors.redAccent : const Color(0xFF4A77AE)),
      title: Text(
        texto,
        style: TextStyle(color: corTexto, fontSize: 16, fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
    );
  }
}
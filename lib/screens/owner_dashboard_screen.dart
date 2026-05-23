import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'login_screen.dart';

class OwnerDashboardScreen extends StatefulWidget {
  const OwnerDashboardScreen({Key? key}) : super(key: key);

  @override
  _OwnerDashboardScreenState createState() => _OwnerDashboardScreenState();
}

class _OwnerDashboardScreenState extends State<OwnerDashboardScreen> {
  int _indiceAtual = 0;

  // Lista com as 4 abas atualizadas conforme o protótipo do Dono
  final List<Widget> _telas = [
    const OwnerAbaInicio(),
    const OwnerAbaCriarOficina(),
    const OwnerAbaSolicitacoes(),
    const OwnerAbaPerfil(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _telas[_indiceAtual],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceAtual,
        type: BottomNavigationBarType.fixed,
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
            icon: Icon(Icons.bar_chart),
            label: 'Início',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_business_outlined),
            label: 'Criar Oficina',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            label: 'Solicitações',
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
// 1ª ABA: INÍCIO (DASHBOARD / MÉTRICAS)
// ==========================================
class OwnerAbaInicio extends StatelessWidget {
  const OwnerAbaInicio({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.white.withOpacity(0.2),
                        radius: 18,
                        child: const Icon(Icons.store, color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Oficina Gerenciada', style: TextStyle(color: Colors.white70, fontSize: 12)),
                          Text('Oficina Mecânica Flow 1', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 25),
                  const Text(
                    'Resumo de Hoje',
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Acompanhe o desempenho do seu negócio',
                    style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                children: [
                  Expanded(
                    child: CardMetrica(
                      titulo: 'Receita Estimada',
                      valor: 'R\$ 1.250,00',
                      icone: Icons.monetization_on_outlined,
                      corIcone: Colors.green,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CardMetrica(
                      titulo: 'Agendamentos',
                      valor: '5 hoje',
                      icone: Icons.schedule,
                      corIcone: const Color(0xFF4A77AE),
                    ),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(left: 24.0, top: 24.0, bottom: 12.0),
              child: Text(
                'Próximos Carros na Oficina',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
            ),
            const CardStatusCarro(cliente: 'Carlos Silva', carro: 'Civic G10 - Preto', servico: 'Troca de Óleo', hora: '09:00'),
            const CardStatusCarro(cliente: 'Mariana Costa', carro: 'Onix Red - 2022', servico: 'Alinhamento', hora: '10:30'),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 2ª ABA: CRIAR OFICINA (LAYOUT CONFORME PROTÓTIPO)
// ==========================================
class OwnerAbaCriarOficina extends StatefulWidget {
  const OwnerAbaCriarOficina({Key? key}) : super(key: key);

  @override
  State<OwnerAbaCriarOficina> createState() => _OwnerAbaCriarOficinaState();
}

class _OwnerAbaCriarOficinaState extends State<OwnerAbaCriarOficina> {
  final _nomeController = TextEditingController();
  final _enderecoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Cadastrar Minha Oficina', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Área de seleção da foto da Oficina
            Center(
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  width: double.infinity,
                  height: 160,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.add_a_photo_outlined, size: 42, color: Colors.grey),
                      SizedBox(height: 10),
                      Text('Clique para adicionar a foto da fachada', style: TextStyle(color: Colors.grey, fontSize: 13)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            
            // Campo Nome da Oficina
            const Text('Nome da Oficina', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
            const SizedBox(height: 8),
            TextField(
              controller: _nomeController,
              decoration: InputDecoration(
                hintText: 'Ex: Oficina Mecânica Flow Premium',
                filled: true,
                fillColor: const Color(0xFFF5F5F5),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                prefixIcon: const Icon(Icons.business, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 20),

            // Campo Endereço
            const Text('Endereço Completo', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
            const SizedBox(height: 8),
            TextField(
              controller: _enderecoController,
              decoration: InputDecoration(
                hintText: 'Rua, Número, Bairro, Cidade',
                filled: true,
                fillColor: const Color(0xFFF5F5F5),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                prefixIcon: const Icon(Icons.location_on_outlined, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 35),

            // Botão de Envio de Solicitação
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Solicitação enviada para análise do Administrador! 🚀'), backgroundColor: Colors.blue),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4A77AE),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: const Text('ENVIAR PARA ANÁLISE', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 15)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 3ª ABA: SOLICITAÇÕES (ANÁLISE DO ADM)
// ==========================================
class OwnerAbaSolicitacoes extends StatelessWidget {
  const OwnerAbaSolicitacoes({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Status de Solicitações', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          const Text(
            'Histórico de pedidos enviados para a moderação do sistema:',
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 20),
          
          // Card Exemplo 1: Pendente
          const CardSolicitacaoModulo(
            oficina: 'Oficina Mecânica Flow 1',
            data: 'Hoje às 14:30',
            status: 'Em análise',
            corStatus: Colors.orange,
            corFundoStatus: Color(0xFFFFF3E0),
            detalhe: 'Aguardando verificação dos dados cadastrais pelo ADM.',
          ),
          
          // Card Exemplo 2: Aceito / Aprovado
          const CardSolicitacaoModulo(
            oficina: 'Filial Flow Zona Sul',
            data: '18/05/2026',
            status: 'Aprovado',
            corStatus: Colors.green,
            corFundoStatus: Color(0xFFE8F5E9),
            detalhe: 'Sua oficina já está visível para os clientes no mapa!',
          ),
        ],
      ),
    );
  }
}

// Widget do item de Solicitação
class CardSolicitacaoModulo extends StatelessWidget {
  final String oficina;
  final String data;
  final String status;
  final Color corStatus;
  final Color corFundoStatus;
  final String detalhe;

  const CardSolicitacaoModulo({
    Key? key,
    required this.oficina,
    required this.data,
    required this.status,
    required this.corStatus,
    required this.corFundoStatus,
    required this.detalhe,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // CORRIGIDO: Modificado de 'buttom(16)' para 'only(bottom: 16)'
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(oficina, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: corFundoStatus, borderRadius: BorderRadius.circular(10)),
                child: Text(status, style: TextStyle(color: corStatus, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text('Enviado: $data', style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const Divider(height: 20),
          Text(detalhe, style: const TextStyle(color: Colors.black54, fontSize: 13)),
        ],
      ),
    );
  }
}

// ==========================================
// 4ª ABA: PERFIL DO DONO (COM LOGOUT INTEGRADO)
// ==========================================
class OwnerAbaPerfil extends StatelessWidget {
  const OwnerAbaPerfil({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final AuthService _authService = AuthService();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 50, left: 24, bottom: 16),
            color: const Color(0xFF4A77AE),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white.withOpacity(0.2),
                  radius: 16,
                  child: const Icon(Icons.store, color: Colors.white, size: 16),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Painel do Gestor,', style: TextStyle(color: Colors.white70, fontSize: 11)),
                    Text('Administrador Dono', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(height: 30),
          CircleAvatar(
            radius: 50,
            backgroundColor: const Color(0xFF4A77AE).withOpacity(0.8),
            child: const Icon(Icons.person, size: 60, color: Colors.white),
          ),
          const SizedBox(height: 12),
          const Text('Dono Mobil Flow', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
          const Text('gestor.oficina@email.com', style: TextStyle(fontSize: 14, color: Colors.grey)),
          const SizedBox(height: 40),
          
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 24),
            leading: const Icon(Icons.notifications_none, color: Color(0xFF4A77AE)),
            title: const Text('Notificações do Sistema', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            onTap: () {},
          ),
          const Padding(padding: EdgeInsets.symmetric(horizontal: 24.0), child: Divider()),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 24),
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text('Sair da Conta', style: TextStyle(color: Colors.redAccent, fontSize: 16, fontWeight: FontWeight.w500)),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            onTap: () async {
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

// ==========================================
// COMPONENTES AUXILIARES DE UI COMPARTILHADOS
// ==========================================
// 1. Componente dos Cards de Métrica (Receita e Agendamentos)
class CardMetrica extends StatelessWidget {
  final String titulo;
  final String valor;
  final IconData icone;
  final Color corIcone;

  const CardMetrica({
    Key? key,
    required this.titulo,
    required this.valor,
    required this.icone,
    required this.corIcone,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 6),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icone, color: corIcone, size: 28),
          const SizedBox(height: 12),
          Text(titulo, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 4),
          Text(valor, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
        ],
      ),
    );
  }
}

// 2. Componente da lista "Próximos Carros na Oficina"
class CardStatusCarro extends StatelessWidget {
  final String cliente;
  final String carro;
  final String servico;
  final String hora;

  const CardStatusCarro({
    Key? key,
    required this.cliente,
    required this.carro,
    required this.servico,
    required this.hora,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 6),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF4A77AE).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.directions_car, color: Color(0xFF4A77AE)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(carro, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 4),
                Text('Cliente: $cliente • $servico', style: const TextStyle(color: Colors.grey, fontSize: 13)),
              ],
            ),
          ),
          Text(
            hora,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4A77AE), fontSize: 14),
          ),
        ],
      ),
    );
  }
}
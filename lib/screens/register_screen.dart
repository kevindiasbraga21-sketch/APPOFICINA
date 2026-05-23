import 'package:flutter/material.dart';
import 'auth_service.dart';
// ADICIONADOS: Imports dos três dashboards para onde o app deve navegar
import 'user_dashboard_screen.dart';
import 'owner_dashboard_screen.dart';
import 'admin_dashboard_screen.dart'; // 🚀 Novo Import da tela de ADM

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nomeController = TextEditingController();
  final _emailController = TextEditingController();
  final _senhaController = TextEditingController();
  final _authService = AuthService();
  bool _carregando = false;
  String _perfilSelecionado = 'Usuario'; 

  void _cadastrar() async {
    if (_emailController.text.isEmpty || _senhaController.text.isEmpty || _nomeController.text.isEmpty) {
      _mostrarMensagem('Preencha todos os campos!');
      return;
    }

    String emailDigitado = _emailController.text.toLowerCase().trim();
    
    // VALIDAÇÃO AJUSTADA: Se for o e-mail de ADM geral, pula a trava dos termos "dono"/"oficina"
    if (emailDigitado != 'admin@gmail.com') {
      if (_perfilSelecionado == 'Oficina' && 
          !emailDigitado.contains('dono') && 
          !emailDigitado.contains('oficina')) {
        _mostrarMensagem('Para testar como Oficina, use "dono" ou "oficina" no e-mail!');
        return;
      }
    }

    setState(() => _carregando = true);
    String? erro = await _authService.cadastrarUsuario(
      _emailController.text.trim(),
      _senhaController.text.trim(),
    );
    setState(() => _carregando = false);

    if (erro == null) {
      _mostrarMensagem('Conta criada com sucesso!', sucesso: true);
      
      // AJUSTADO: Estrutura de direcionamento pós-cadastro incluindo o ADM Geral
      if (emailDigitado == 'admin@gmail.com') {
        // 1ª REGRA: Se cadastrou o e-mail mestre de administrador
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const AdminDashboardScreen()),
          (route) => false,
        );
      } else if (_perfilSelecionado == 'Usuario') {
        // 2ª REGRA: Cadastro de cliente comum
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const UserDashboardScreen()),
          (route) => false,
        );
      } else {
        // 3ª REGRA: Cadastro de dono de oficina
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const OwnerDashboardScreen()),
          (route) => false,
        );
      }
    } else {
      _mostrarMensagem(erro);
    }
  }

  void _mostrarMensagem(String texto, {bool sucesso = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(texto), backgroundColor: sucesso ? Colors.green : Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tamanhoTela = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Painel com curva inferior esquerda e seta flutuante
            Stack(
              children: [
                Container(
                  height: tamanhoTela.height * 0.25,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFF4A77AE),
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(80)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.person_add_alt_1, size: 50, color: Color(0xFFFFD700)),
                      SizedBox(height: 8),
                      Text(
                        'CRIAR CONTA',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.1),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 40,
                  left: 16,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Selecione seu perfil:', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  
                  // Seletor Gráfico de Categorias de Perfil (Motorista vs Oficina)
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _perfilSelecionado = 'Usuario'),
                          child: Container(
                            height: 65,
                            decoration: BoxDecoration(
                              color: _perfilSelecionado == 'Usuario' ? const Color(0xFFD0A94A) : const Color(0xFFF5F5F5),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.directions_car, color: _perfilSelecionado == 'Usuario' ? Colors.white : Colors.grey),
                                Text('Usuário', style: TextStyle(color: _perfilSelecionado == 'Usuario' ? Colors.white : Colors.grey, fontSize: 12)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _perfilSelecionado = 'Oficina'),
                          child: Container(
                            height: 65,
                            decoration: BoxDecoration(
                              color: _perfilSelecionado == 'Oficina' ? const Color(0xFFD0A94A) : const Color(0xFFF5F5F5),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.build, color: _perfilSelecionado == 'Oficina' ? Colors.white : Colors.grey),
                                Text('Dono de Oficina', style: TextStyle(color: _perfilSelecionado == 'Oficina' ? Colors.white : Colors.grey, fontSize: 12)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),

                  // Elemento Nome
                  TextField(
                    controller: _nomeController,
                    decoration: InputDecoration(
                      hintText: 'Nome Completo',
                      prefixIcon: const Icon(Icons.person_outline, color: Colors.grey),
                      filled: true,
                      fillColor: const Color(0xFFF5F5F5),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Elemento E-mail
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: 'E-mail',
                      prefixIcon: const Icon(Icons.email_outlined, color: Colors.grey),
                      filled: true,
                      fillColor: const Color(0xFFF5F5F5),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Elemento Senha
                  TextField(
                    controller: _senhaController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: 'Senha',
                      prefixIcon: const Icon(Icons.lock_outline, color: Colors.grey),
                      filled: true,
                      fillColor: const Color(0xFFF5F5F5),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Acionador do Registro
                  _carregando
                      ? const Center(child: CircularProgressIndicator())
                      : SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: _cadastrar,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF4A77AE),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            ),
                            child: const Text('FINALIZAR CADASTRO', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
                          ),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
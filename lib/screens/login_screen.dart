import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'register_screen.dart';
import 'forgot_password_screen.dart';
// ADICIONADOS: Imports dos três dashboards para navegação pós-login
import 'user_dashboard_screen.dart';
import 'owner_dashboard_screen.dart';
import 'admin_dashboard_screen.dart'; // 🚀 Novo Import da tela de ADM

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _senhaController = TextEditingController();
  final _authService = AuthService();
  bool _carregando = false;
  bool _ocultarSenha = true;

  void _entrar() async {
    if (_emailController.text.isEmpty || _senhaController.text.isEmpty) {
      _mostrarMensagem('Preencha todos os campos!');
      return;
    }
    setState(() => _carregando = true);
    String? erro = await _authService.logarUsuario(
      _emailController.text.trim(),
      _senhaController.text.trim(),
    );
    setState(() => _carregando = false);

    if (erro == null) {
      _mostrarMensagem('Login realizado com sucesso! 🎉', sucesso: true);
      
      // AJUSTADO: Estrutura de decisão de perfis baseada no e-mail
      String emailDigitado = _emailController.text.trim().toLowerCase();

      if (emailDigitado == 'admin@gmail.com') {
        // 1ª REGRA: Se for o e-mail exato do administrador geral
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const AdminDashboardScreen()),
          (route) => false,
        );
      } else if (emailDigitado.contains('dono') || emailDigitado.contains('oficina')) {
        // 2ª REGRA: Se contiver dono ou oficina, vai para o painel do dono
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const OwnerDashboardScreen()),
          (route) => false,
        );
      } else {
        // 3ª REGRA: Usuário comum/cliente
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const UserDashboardScreen()),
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
            // Cabeçalho Azul Curvado conforme Protótipo
            Container(
              height: tamanhoTela.height * 0.35,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color(0xFF4A77AE),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(80),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.directions_car, size: 70, color: Color(0xFFFFD700)),
                  const SizedBox(height: 10),
                  Text(
                    'MOBIL FLOW',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.2),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Sua oficina na palma da mão',
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),
            
            // Formulário de Credenciais
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 40.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Login',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                  const SizedBox(height: 25),
                  
                  // Campo E-mail
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: 'E-mail',
                      prefixIcon: const Icon(Icons.email_outlined, color: Colors.grey),
                      filled: true,
                      fillColor: const Color(0xFFF5F5F5),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Campo Senha
                  TextField(
                    controller: _senhaController,
                    obscureText: _ocultarSenha,
                    decoration: InputDecoration(
                      hintText: 'Senha',
                      prefixIcon: const Icon(Icons.lock_outline, color: Colors.grey),
                      suffixIcon: IconButton(
                        icon: Icon(_ocultarSenha ? Icons.visibility_off : Icons.visibility, color: Colors.grey),
                        onPressed: () => setState(() => _ocultarSenha = !_ocultarSenha),
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF5F5F5),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  
                  // Link recuperar senha
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const ForgotPasswordScreen()));
                      },
                      child: const Text('Esqueceu a senha?', style: TextStyle(color: Colors.grey, fontSize: 13)),
                    ),
                  ),
                  const SizedBox(height: 15),
                  
                  // Botão de Envio de Login
                  _carregando
                      ? const Center(child: CircularProgressIndicator())
                      : SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: _entrar,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF4A77AE),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            ),
                            child: const Text('ENTRAR', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                          ),
                        ),
                  const SizedBox(height: 30),
                  
                  // Link de Navegação para Cadastro
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Não tem uma conta? ', style: TextStyle(color: Colors.grey)),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterScreen()));
                        },
                        child: const Text('Cadastre-se', style: TextStyle(color: Color(0xFFD0A94A), fontWeight: FontWeight.bold)),
                      ),
                    ],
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
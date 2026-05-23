import 'package:flutter/material.dart';
import 'auth_service.dart'; // Importação ajustada conforme sua estrutura

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({Key? key}) : super(key: key);

  @override
  _ForgotPasswordScreenState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  final _authService = AuthService();
  bool _carregando = false;

  void _enviarLink() async {
    if (_emailController.text.isEmpty) {
      _mostrarMensagem('Digite seu e-mail de cadastro.');
      return;
    }
    setState(() => _carregando = true);
    
    // Método chamado com 'S' maiúsculo para funcionar perfeitamente com seu AuthService
    String? erro = await _authService.recuperarSenha(_emailController.text.trim());
    
    setState(() => _carregando = false);

    if (erro == null) {
      _mostrarMensagem('Link enviado com sucesso! Verifique sua caixa de entrada.', sucesso: true);
      Navigator.pop(context);
    } else {
      _mostrarMensagem(erro);
    }
  }

  void _mostrarMensagem(String texto, {bool sucesso = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(texto), 
        backgroundColor: sucesso ? Colors.green : Colors.red,
      ),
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
            // Cabeçalho Azul Curvado com Botão Voltar integrado (Conforme o Protótipo)
            Stack(
              children: [
                Container(
                  height: tamanhoTela.height * 0.25,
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
                      Icon(Icons.history_toggle_off, size: 55, color: Color(0xFFFFD700)),
                      SizedBox(height: 8),
                      Text(
                        'RECUPERAR CONTA',
                        style: TextStyle(
                          fontSize: 24, 
                          fontWeight: FontWeight.bold, 
                          color: Colors.white, 
                          letterSpacing: 1.1,
                        ),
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

            // Formulário de Recuperação
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 40.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Esqueceu sua senha?',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Insira seu e-mail cadastrado e enviaremos um link com as instruções para redefinir sua senha.',
                    style: TextStyle(color: Colors.black54, fontSize: 14, height: 1.4),
                  ),
                  const SizedBox(height: 35),

                  // Campo E-mail de Cadastro (Arredondado com fundo cinza claro)
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: 'E-mail de Cadastro',
                      prefixIcon: const Icon(Icons.email_outlined, color: Colors.grey),
                      filled: true,
                      fillColor: const Color(0xFFF5F5F5),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20), 
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 35),

                  // Botão Enviar Instruções conforme layout azul escuro
                  _carregando
                      ? const Center(child: CircularProgressIndicator())
                      : SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: _enviarLink,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF4A77AE),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: const Text(
                              'ENVIAR INSTRUÇÕES', 
                              style: TextStyle(
                                fontSize: 15, 
                                fontWeight: FontWeight.bold, 
                                color: Colors.white,
                              ),
                            ),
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
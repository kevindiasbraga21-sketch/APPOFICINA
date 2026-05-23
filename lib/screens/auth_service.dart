import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // ADICIONADO: Método para verificar se há um usuário logado no momento
  User? get usuarioAtual => _auth.currentUser;

  // Criar Conta - RF01 (Mantido exatamente igual)
  Future<String?> cadastrarUsuario(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') return 'A senha é muito fraca.';
      if (e.code == 'email-already-in-use') return 'Este e-mail já está em uso.';
      return e.message;
    } catch (e) {
      return 'Erro inesperado ao cadastrar.';
    }
  }

  // Realizar Login - RF02 (Mantido exatamente igual)
  Future<String?> logarUsuario(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found' || e.code == 'wrong-password' || e.code == 'invalid-credential') {
        return 'E-mail ou senha incorretos.';
      }
      return e.message;
    } catch (e) {
      return 'Erro inesperado ao fazer login.';
    }
  }

  // Método de Recuperação de Senha (Mantido exatamente igual)
  Future<String?> recuperarSenha(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return null; // Sucesso
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found' || e.code == 'invalid-email') {
        return 'E-mail inválido ou não cadastrado.';
      }
      return e.message;
    } catch (e) {
      return 'Erro inesperado ao solicitar redefinição.';
    }
  }

  // ADICIONADO: Método para deslogar (necessário para o botão Sair do Perfil)
  Future<void> deslogarUsuario() async {
    await _auth.signOut();
  }
}
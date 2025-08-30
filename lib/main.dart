import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

void main() {
  runApp(const GeradorSenhasApp()); // Inicia o app
}

// Classe principal do aplicativo
class GeradorSenhasApp extends StatelessWidget {
  const GeradorSenhasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gerador de Senhas',
      theme: ThemeData( // Personalização visual
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const TelaPrincipal(), // Define a tela inicial
      debugShowCheckedModeBanner: false,
    );
  }
}

// Tela principal (Stateful pois a senha muda dinamicamente)
class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});
  @override
  State<TelaPrincipal> createState() => _TelaPrincipalEstado();
}

class _TelaPrincipalEstado extends State<TelaPrincipal> {
  final _formKey = GlobalKey<FormState>(); // Validação do formulário
  final _campoServico = TextEditingController(); // Texto digitado no campo serviço
  final _campoFrase = TextEditingController();   // Texto digitado no campo frase-base

  double _tamanhoSenha = 12; // Valor inicial do tamanho da senha
  String _algoritmoSelecionado = 'SHA256'; // Algoritmo padrão
  String? _senhaGerada; // Senha gerada ficará armazenada aqui

  // Função para gerar senha com base no serviço + frase secreta
  void _gerarSenha() {
    if (_formKey.currentState!.validate()) {
      final semente = "${_campoServico.text}:${_campoFrase.text}";
      final bytes = utf8.encode(semente); // Converte para bytes

      // Calcula o hash conforme algoritmo selecionado
      Digest resumo;
      if (_algoritmoSelecionado == 'MD5') {
        resumo = md5.convert(bytes);
      } else if (_algoritmoSelecionado == 'SHA1') {
        resumo = sha1.convert(bytes);
      } else {
        resumo = sha256.convert(bytes);
      }

      // Transforma em Base64 e corta no tamanho escolhido
      final senhaBase64 = base64UrlEncode(resumo.bytes);
      final senhaFinal = senhaBase64.substring(
        0,
        _tamanhoSenha.toInt().clamp(1, senhaBase64.length),
      );

      setState(() {
        _senhaGerada = senhaFinal; // Atualiza interface com a senha
      });
    }
  }

  // Copia a senha para a área de transferência do sistema
  void _copiarSenha() {
    if (_senhaGerada != null) {
      Clipboard.setData(ClipboardData(text: _senhaGerada ?? ''));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: const Text("Senha copiada!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( // Barra superior
        title: const Text("Gerador de Senhas"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView( // Permite rolagem em telas menores
          child: Form(
            key: _formKey, // Ativa validação
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Campo de entrada do serviço
                TextFormField(
                  controller: _campoServico,
                  decoration: const InputDecoration(labelText: "Serviço ou site"),
                  validator: (v) => v == null || v.isEmpty ? "Informe o serviço" : null,
                ),
                const SizedBox(height: 16),
                // Campo de entrada da frase-base
                TextFormField(
                  controller: _campoFrase,
                  decoration: const InputDecoration(labelText: "Frase-base"),
                  obscureText: true, // Oculta texto como senha
                  validator: (v) => v == null || v.isEmpty ? "Informe a frase-base" : null,
                ),
                const SizedBox(height: 20),
                // Slider para definir tamanho da senha
                Slider(
                  min: 8,
                  max: 32,
                  value: _tamanhoSenha,
                  divisions: 24,
                  label: _tamanhoSenha.toInt().toString(),
                  onChanged: (v) => setState(() => _tamanhoSenha = v),
                ),
                const SizedBox(height: 16),
                // Dropdown para escolher algoritmo de hash
                DropdownButtonFormField<String>(
                  value: _algoritmoSelecionado,
                  items: const [
                    DropdownMenuItem(value: "MD5", child: Text("MD5")),
                    DropdownMenuItem(value: "SHA1", child: Text("SHA-1")),
                    DropdownMenuItem(value: "SHA256", child: Text("SHA-256")),
                  ],
                  onChanged: (v) => setState(() => _algoritmoSelecionado = v!),
                ),
                const SizedBox(height: 24),
                // Botão para gerar a senha
                ElevatedButton(
                  onPressed: _gerarSenha,
                  child: const Text("Gerar Senha"),
                ),
                const SizedBox(height: 24),
                // Exibição da senha (só aparece se existir)
                if (_senhaGerada != null) ...[
                  SelectableText( // Texto copiável
                    _senhaGerada!,
                    textAlign: TextAlign.center,
                  ),
                  IconButton( // Botão de copiar
                    icon: const Icon(Icons.copy),
                    onPressed: _copiarSenha,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

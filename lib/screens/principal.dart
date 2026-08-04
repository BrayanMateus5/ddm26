import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Principal extends StatefulWidget {
  const Principal({super.key});

  @override
  State<StatefulWidget> createState() {
    return PrincipalState();
  }
}

class PrincipalState extends State<Principal> {
  final formKey = GlobalKey<FormState>();

  TextEditingController nomeController = TextEditingController();
  TextEditingController numeroController = TextEditingController();

  String nome = '';
  int numero = 0;

  static const corPrincipal = Color.fromARGB(255, 23, 32, 119);

  @override
  void initState() {
    super.initState();
    carregarDados();
  }

  Future<void> carregarDados() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    final nomeSalvo = pref.getString('nome') ?? '';
    final numeroSalvo = pref.getInt('numero');
    setState(() {
      nome = nomeSalvo;
      nomeController.text = nomeSalvo;
      if (numeroSalvo != null) {
        numero = numeroSalvo;
        numeroController.text = numeroSalvo.toString();
      }
    });
  }

  void definirNome() {
    setState(() {
      nome = nomeController.text;
    });
  }

  void definirNumero() {
    setState(() {
      numero = int.parse(numeroController.text);
    });
  }

  String? validarNumero(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Digite um número';
    }
    final numeroDigitado = int.tryParse(value);
    if (numeroDigitado == null) {
      return 'Digite um número válido';
    }
    if (numeroDigitado < 0 || numeroDigitado > 9) {
      return 'O número deve estar entre 0 e 9';
    }
    return null;
  }

  Future<void> saveDate() async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    definirNome();
    definirNumero();

    pref.setString('nome', nome);
    pref.setInt('numero', numero);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Solta o ponto pra mensagem do dia'),
        centerTitle: true,
        backgroundColor: corPrincipal,
        foregroundColor: const Color.fromARGB(255, 255, 255, 255),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.auto_awesome,
                    size: 72,
                    color: corPrincipal,
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: nomeController,
                    decoration: InputDecoration(
                      labelText: 'Nome',
                      hintText: 'Digite seu nome',
                      prefixIcon: const Icon(Icons.person),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Digite seu nome';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: numeroController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Número',
                      hintText: 'Escolha um número de 0 a 9',
                      prefixIcon: const Icon(Icons.pin),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: validarNumero,
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: corPrincipal,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.save),
                      onPressed: () async {
                        if (!formKey.currentState!.validate()) {
                          return;
                        }
                        await saveDate();
                        if (context.mounted) {
                          context.go('/segunda');
                        }
                      },
                      label: Text('Salvar'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

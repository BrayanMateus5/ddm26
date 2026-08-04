import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Terceira extends StatefulWidget {
  const Terceira({super.key});

  @override
  State<StatefulWidget> createState() {
    return TerceiraState();
  }
}

class TerceiraState extends State<Terceira> {
  final listaMensagens = [
    "O sucesso é a soma de pequenos esforços repetidos dia após dia. — Robert Collier",
    "Não espere por circunstâncias ideais; crie-as.",
    "A coragem não é a ausência de medo, mas a decisão de que algo é mais importante do que ele. — Ambrose Redmoon",
    "Você não precisa ver toda a escada, apenas dê o primeiro passo. — Martin Luther King Jr",
    "O único lugar onde o sucesso vem antes do trabalho é no dicionário. — Vidal Sassoon",
    "Acredite que você pode, e você já está no meio do caminho. — Theodore Roosevelt",
    "Grandes coisas nunca vêm de zonas de conforto.",
    "Seja a mudança que você deseja ver no mundo. — Mahatma Gandhi",
    "O impossível é apenas uma opinião, não um fato.",
    "A melhor maneira de prever o futuro é criá-lo. — Peter Drucker",
  ];

  int numero = 0;
  String nome = '';
  String mensagem = '';

  Future<void> carregarNome() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    setState(() {
      nome = pref.getString('nome') ?? '';
    });
  }

  Future<void> carregarNumero() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    setState(() {
      numero = pref.getInt('numero') ?? 0;
    });
  }

  @override
  void initState() {
    super.initState();
    carregarNome();
    carregarNumero();
  }

  static const corPrincipal = Color.fromARGB(255, 209, 11, 11);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Solta o ponto pra mensagem do dia'),
        centerTitle: true,
        backgroundColor: corPrincipal,
        foregroundColor: const Color.fromARGB(255, 234, 212, 233),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.format_quote, size: 72, color: corPrincipal),
                const SizedBox(height: 16),
                Text(
                  '$nome, toma te a palavra do dia:',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      listaMensagens[numero],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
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
                    icon: const Icon(Icons.home),
                    onPressed: () {
                      context.go('/');
                    },
                    label: Text('Voltar ao início'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

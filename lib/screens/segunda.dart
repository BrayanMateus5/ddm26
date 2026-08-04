import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Segunda extends StatefulWidget {
  const Segunda({super.key});

  @override
  State<StatefulWidget> createState() {
    return SegundaState();
  }
}

class SegundaState extends State<Segunda> {
  String nomeUser = '';

  Future<void> carregarNome() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    setState(() {
      nomeUser = pref.getString('nome') ?? '';
    });
  }

  @override
  void initState() {
    super.initState();
    carregarNome();
  }

  static const corPrincipal = Color.fromARGB(255, 230, 22, 22);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Aguarde, que a gente tá pensando aqui chefe :)'),
        centerTitle: true,
        backgroundColor: corPrincipal,
        foregroundColor: const Color.fromARGB(255, 0, 0, 0),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.hourglass_top, size: 72, color: corPrincipal),
                const SizedBox(height: 24),
                Text(
                  'Faaala, $nomeUser !!',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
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
                    icon: const Icon(Icons.auto_fix_high),
                    onPressed: () {
                      context.go('/terceira');
                    },
                    label: Text('Clique aqui pa tú vê a mensagem'),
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

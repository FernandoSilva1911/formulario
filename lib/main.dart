import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: HomePage()));

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String generoSelecionado = "Homem";
  DateTime? dataDeNascimento;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Text("Título")),

          SizedBox(height: 8),
          Text("Nome completo: "),

          SizedBox(height: 8),
          TextField(),

          SizedBox(height: 8),
          Text("Selecione seu gênero:"),

          SizedBox(height: 8),
          DropdownButton<String>(
              value: generoSelecionado,
              items: [
                DropdownMenuItem(value: "Homem", child: Text("Homem")),
                DropdownMenuItem(value: "Mulher", child: Text("Mulher")),
              ],
              onChanged: (String? novoValor) {
                setState(() {
                  generoSelecionado = novoValor!;
                });
              }),

          SizedBox(height: 8),
          Text("Selecione sua data de nascimento:"),

          SizedBox(height: 8),
          TextButton(
            onPressed: () async {
              DateTime? dataEscolhida = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(1900),
                lastDate: DateTime.now(),
              );

              if (dataEscolhida != null) {
                setState(() {
                  dataDeNascimento = dataEscolhida;
                });
              }
            },
            child: Text(
              dataDeNascimento == null
                  ? "Selecionar data"
                  : "${dataDeNascimento!.day}/${dataDeNascimento!.month}/${dataDeNascimento!.year}",
            ),
          ),

          SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              if (dataDeNascimento == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Selecione a data de nascimento")),
                );
                return;
              }

              final hoje = DateTime.now();
              final idade = hoje.year - dataDeNascimento!.year;
              final aniversarioEsteAno = DateTime(hoje.year, dataDeNascimento!.month, dataDeNascimento!.day);

              final Maior = idade > 18 || (idade == 18 && hoje.isAfter(aniversarioEsteAno));

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    Maior ? "Formulário enviado" : "O usuário deve ser maior de 18 anos",
                  ),
                ),
              );
            },
            child: Text("Enviar"),
          )
        ],
      ),
    );
  }
}
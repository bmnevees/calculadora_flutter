import 'package:flutter/material.dart';

class CalculadoraScreen extends StatefulWidget {
  const CalculadoraScreen({super.key});

  @override
  State<CalculadoraScreen> createState() => _CalculadoraScreenState();
}

class _CalculadoraScreenState extends State<CalculadoraScreen> {
  String display = "";
  String operacao = "";
  double valor1 = 0;
  double valor2 = 0;
  bool resultadoMostrado = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        color: Colors.black,
        child: Column(
          children: [
            SizedBox(height: 50),
            SizedBox(
              width: double.infinity,
              child: Text(
                display,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 70,
                  fontFamily: "sans-serif-thin",
                  decoration: TextDecoration.none,
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: getBotaoDeAcao("AC", limpar)),
                Expanded(child: getBotaoDeAcao("+/-", inverterSinal)),
                Expanded(child: getBotaoDeAcao("%", porcentagem)),
                Expanded(child: getBotaoOperacao("÷")),
              ],
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Expanded(child: getBotaoNumerico("7")),
                Expanded(child: getBotaoNumerico("8")),
                Expanded(child: getBotaoNumerico("9")),
                Expanded(child: getBotaoOperacao("X")),
              ],
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Expanded(child: getBotaoNumerico("4")),
                Expanded(child: getBotaoNumerico("5")),
                Expanded(child: getBotaoNumerico("6")),
                Expanded(child: getBotaoOperacao("+")),
              ],
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Expanded(child: getBotaoNumerico("1")),
                Expanded(child: getBotaoNumerico("2")),
                Expanded(child: getBotaoNumerico("3")),
                Expanded(child: getBotaoOperacao("-")),
              ],
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Expanded(flex: 2, child: getBotaoNumerico("0")),
                Expanded(child: getBotaoNumerico(".")),
                Expanded(child: getBotaoOperacao("=")),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget getBotao(
    String descricao,
    void Function()? onPressed,
    Color? backgroundColor,
    Color? foregroundColor,
  ) {
    return SizedBox(
      width: 80,
      height: 80,
      child: FloatingActionButton(
        onPressed: onPressed,
        shape: CircleBorder(),
        backgroundColor: backgroundColor ?? Colors.white,
        foregroundColor: foregroundColor ?? Colors.white,
        child: Text(descricao, style: TextStyle(fontSize: 30)),
      ),
    );
  }

  Widget getBotaoDeAcao(String descricao, void Function()? onPressed) {
    return getBotao(descricao, onPressed, Colors.grey, Colors.white);
  }

  Widget getBotaoOperacao(String descricao) {
    return getBotao(
      descricao,
      () {
        setState(() {
          if (descricao == "=") {
            calcular();
            return;
          }

          if (display.isEmpty) return;

          operacao = descricao;
          valor1 = double.parse(display);
          display = "";
        });
      },
      Colors.orangeAccent,
      Colors.white,
    );
  }

  Widget getBotaoNumerico(String descricao) {
    return getBotao(
      descricao,
      () {
        setState(() {
          if (resultadoMostrado) {
            display = "";
            resultadoMostrado = false;
          }

          // evitar dois pontos
          if (descricao == "." && display.contains(".")) return;

          if (display == "0" && descricao != ".") {
            display = descricao;
          } else {
            display += descricao;
          }
        });
      },
      Colors.white,
      Colors.black,
    );
  }

  // AC
  void limpar() {
    setState(() {
      display = "";
      operacao = "";
      valor1 = 0;
      valor2 = 0;
    });
  }

  // +/-
  void inverterSinal() {
    if (display.isEmpty) return;

    setState(() {
      double valor = double.parse(display);
      valor = -valor;
      display = valor.toString();
    });
  }

  // %
  void porcentagem() {
    if (display.isEmpty) return;

    setState(() {
      double valor = double.parse(display);
      valor = valor / 100;
      display = valor.toString();
    });
  }

  // Cálculo
  void calcular() {
    if (display.isEmpty || operacao.isEmpty) return;

    valor2 = double.parse(display);
    double resultado = 0;

    switch (operacao) {
      case "÷":
        if (valor2 == 0) {
          display = "Erro";
          return;
        }
        resultado = valor1 / valor2;
        break;
      case "X":
        resultado = valor1 * valor2;
        break;
      case "+":
        resultado = valor1 + valor2;
        break;
      case "-":
        resultado = valor1 - valor2;
        break;
    }
    setState(() {
      display = _formatResultado(resultado);
      operacao = "";
      resultadoMostrado = true;
    });
  }

  String _formatResultado(double valor) {
    if (valor % 1 == 0) {
      return valor.toInt().toString();
    }
    return valor.toString();
  }
}

import 'package:flutter/material.dart';
import 'package:myfirstapp/components/editor.dart';
import 'package:myfirstapp/models/transferencia.dart';

class FormularioTransferencia extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return FormularioTransferenciaState();
  }
  
}

class FormularioTransferenciaState extends State<FormularioTransferencia> {
  final TextEditingController _textEditingControllerAccount = TextEditingController();
  final TextEditingController _textEditingControllerValuation = TextEditingController();



  @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Criando Transferencia'),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Editor(
                  controller: _textEditingControllerAccount,
                  rotulo: 'Número da conta',
                  dica: '0000'),
              Editor(
                  controller: _textEditingControllerValuation,
                  rotulo: 'Valor',
                  dica: '0.00',
                  icon: Icons.monetization_on),
              ElevatedButton(
                  onPressed: () => _criaTransferencia(context),
                  child: const Text('Confirmar'))
            ],
          ),
        )
      );
    }

    void _criaTransferencia(BuildContext context) {
      final int? numeroConta = int.tryParse(_textEditingControllerAccount.text);
      // Substitui vírgula por ponto, para aceitar "12,50" também
      final String valorTexto = _textEditingControllerValuation.text.replaceAll(',', '.');
      final double? valor = double.tryParse(valorTexto);

      if (numeroConta != null && valor != null) {
        final transferenciaCriada = Transferencia(valor, numeroConta);
        Navigator.pop(context, transferenciaCriada);
      }
    }
}
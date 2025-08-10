import 'package:flutter/material.dart';
import 'package:myfirstapp/models/transferencia.dart';
import 'package:myfirstapp/screens/transferencia/formulario.dart';


class ListaTransferencia extends StatefulWidget {
  final List<Transferencia> _listaTransf = [];

  @override
  State<StatefulWidget> createState() {
    return ListaTransferenciasState();
  }
}

class ListaTransferenciasState extends State<ListaTransferencia> {
  
  @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Transferências'),
        ),
        body: ListView.builder(
          itemCount: widget._listaTransf.length,
          itemBuilder: (context, index) {
            final transf = widget._listaTransf[index];

            return ItemTransferencia(
                transf.valor.toString(), transf.numeroConta.toString());
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            final Future<Transferencia?> future = Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return FormularioTransferencia();
                },
              ),
            );

            future.then((transferenciaRecebida) {
                if (transferenciaRecebida != null) {
                  setState(() {
                    widget._listaTransf.add(transferenciaRecebida);
                  });
                } else {
                  debugPrint('Nenhuma transferência recebida');
                }
            });
          },
          child: Icon(Icons.add),
        ),
      );
    }

}

class ItemTransferencia extends StatelessWidget {
  final String valor;
  final String numeroConta;

  ItemTransferencia(this.valor, this.numeroConta);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.monetization_on),
        title: Text(valor),
        subtitle: Text(numeroConta),
      ),
    );
  }
}

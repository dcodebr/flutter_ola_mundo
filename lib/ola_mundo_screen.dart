import 'package:flutter/material.dart';

class OlaMundoScreen extends StatefulWidget {
  const OlaMundoScreen({super.key});

  @override
  State<OlaMundoScreen> createState() => _OlaMundoScreenState();
}

class _OlaMundoScreenState extends State<OlaMundoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text("Olá Mundo!", style: TextStyle(fontSize: 30)),
        ),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: double.infinity,
            child: FloatingActionButton(
              child: Text("Clique aqui!", style: TextStyle(fontSize: 30)),
              onPressed: () {
                showOlaMundoPlayStore();
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> showOlaMundoPlayStore() async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Mensagem'),
          content: const SingleChildScrollView(
            child: ListBody(
              children: <Widget>[Text('Olá, Mundo!'), Text('Play Store')],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Ok'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}

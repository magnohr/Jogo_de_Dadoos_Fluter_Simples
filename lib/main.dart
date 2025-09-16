import 'dart:math';

import 'package:flutter/material.dart';
import 'telaApresentacao.dart';

void main() {
  runApp(Dadoos());
}

class Dadoos extends StatefulWidget {
  const Dadoos({super.key});

  @override
  State<Dadoos> createState() => _DadoosState();
}

class _DadoosState extends State<Dadoos> {
  int numeroDadoEsquerdo =1;
  int numeroDadosDireito = 1;

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.teal.shade700,
        appBar: AppBar(
          centerTitle: true,
          title: Text('Dadoos',
            style: TextStyle(
              fontSize: 20.0,
              color: Colors.white,

            ),
          ),
          backgroundColor: Colors.teal.shade900,
        ),
        body: Center(

          child: Row(
            children: [
              Expanded(
                //flex : proporcao das imagens
                child:  Padding(
                  padding: const EdgeInsets.all(0.0),
                  child: TextButton(onPressed: () {
                    setState(() {
                      numeroDadoEsquerdo = Random().nextInt(6)+ 1;
                      numeroDadosDireito = Random().nextInt(6)+ 1;
                    });
                  },
                      child: Image.asset('imagens/dado$numeroDadoEsquerdo.png')
                  ),
                ),
              ),
              SizedBox(
                width: 8.0,
              ),

              Expanded(
                child:  Padding(
                  padding: const EdgeInsets.all(0.0),
                  child: TextButton(
                    //funçao vazia
                      onPressed: () {
                        setState(() {
                          numeroDadosDireito = Random().nextInt(6)+ 1;
                          numeroDadoEsquerdo = Random().nextInt(6)+ 1;
                        });
                      },
                      child: Image.asset('imagens/dado$numeroDadosDireito.png')
                  ),
                ),
              ),
            ],//
          ),
        ),

      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
// Adicionado para simular o JSON (map)
import 'dart:async';

import 'Post.dart';

class Home extends StatefulWidget { // "home" alterado para "Home" (boas práticas)
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String _urlBase = "https://jsonplaceholder.typicode.com";

  Post post = Post(0, 0, "", "");

  // CORREÇÃO 1: O mtodo deve retornar um Future<Map> e ser async
  Future<List<Post>> _recuperaPostagens() async {
    var url = Uri.parse(_urlBase + "/posts");
    http.Response response = await http.get(url);
    var dadosJson = json.decode( response.body);
    List<Post> postagem = [];
    for(var post in dadosJson){
      Post p = Post(post["userId"], post["id"], post["title"], post["body"]);
      postagem.add(p);
    }
    return postagem;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( // Adicionei um Scaffold para ter estrutura básica
      appBar: AppBar(title: const Text("FutureBuilder")),
      body: Center(
        child: FutureBuilder<List<Post>>(
          future: _recuperaPostagens(),
          builder: (context, snapshot) {
            String resultado;

            switch (snapshot.connectionState) {
              case ConnectionState.none:
              case ConnectionState.waiting:
                CircularProgressIndicator();
                // CORREÇÃO 2: Retornar um widget de carregamento imediatamente
                return const CircularProgressIndicator();

              case ConnectionState.active:
              case ConnectionState.done:
                print("conexao done");
                if (snapshot.hasError) {
                  resultado = "Erro ao carregar os dados.";
                } else {
                  resultado = "Lista Carregou";
                  return ListView.builder(
                      itemCount: snapshot.data?.length,
                      itemBuilder: (context, index){

                        List<Post>? lista = snapshot.data;
                        Post? post = lista?[index];
                        return ListTile(
                          title: Text(post!.titlr),
                         subtitle: Text(post!.body),
                        );
                      }
                  );
                }
                break;

            // Caso padrão para garantir que sempre tenha valor
              default:
                resultado = "Carregando...";
            }
            return Text("ok");
          },
        ),
      ),
    );
  }
}

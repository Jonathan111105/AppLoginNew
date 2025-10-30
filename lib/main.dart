import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      home: Inicio(),
    );
  }
}

class Inicio extends StatelessWidget {
  const Inicio({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App Login'),
      ),
      body: Cuerpo(),
    );
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage("https://imagenes.eldebate.com/files/new_main_image/uploads/2024/05/23/664f7badb63e1.jpeg"),
          fit: BoxFit.cover
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Titulo(),
          CampoUser(),
          CampoPass(),
          SizedBox(height: 20),
          BotonLog()
        ],
      ),
    );
  }
}

  Widget Titulo() {
    return Container(child: Center(child: Text("Login",
      style: TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.bold,
        color: Colors.white,   
      )
      ),
    ),
  );
}

Widget CampoUser() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 20.0),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Ingresa tu usuario",
          fillColor: Colors.white,
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      )
  );
}

Widget CampoPass() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.0),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Ingresa tu contraseña",
          fillColor: Colors.white,
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      )
  );
}

Widget BotonLog(){
  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 100.0, vertical: 15.0),
      ),
    onPressed: () {},
    child: Text("Entrar", style:TextStyle(fontSize: 20, color: Colors.lightBlue)),
  );
}
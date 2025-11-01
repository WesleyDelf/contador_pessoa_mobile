import 'package:flutter/material.dart';

void main(){
  runApp(
    MyApp()
  );
}
class MyApp extends StatelessWidget {
const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Homepage()
    );
  }
}

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int contador = 0;

  void decrements(){
    setState(() {
      contador--;
    });
    print("decremento");
  }
  void increments(){
    setState(() {
      contador++;
    });
    print("incrementar");
  }

  bool get isEmpty => contador == 0;
  bool get isFull => contador == 10;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/image/imagem.png'),
            fit: BoxFit.cover,
            ),
        ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(padding: EdgeInsets.all(40),
          child: Text(
           isFull ? 'Lotado' : 'Pode Entrar',
          style: TextStyle(
            fontSize: 26,
            color: isFull ? Colors.red : const Color.fromRGBO(33, 150, 243, 1),
            fontWeight: FontWeight.w700,
          ),
          ),
          ),
          Padding(padding: EdgeInsets.all(40),
          child: Text(
            contador.toString(),
          style: TextStyle(
            fontSize:26,
            color: isFull ? Colors.red : const  Color.fromRGBO(33, 150, 243, 1),
            fontWeight: FontWeight.w700,
          ),
          ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(onPressed: isEmpty ? null: decrements,
              style: TextButton.styleFrom(
                backgroundColor: isEmpty ? Colors.black.withOpacity(0.2) : Colors.black,
                fixedSize: const Size(100, 100),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
               child: Text("Sair",
               style: TextStyle(
                color: Colors.red,
                fontSize: 16,
               ),
               ),
               ),

               SizedBox(
                width: 32,
               ),

               TextButton(onPressed: isFull ? null: increments,
               style: TextButton.styleFrom(
                backgroundColor: isFull ? Colors.black.withOpacity(0.2) : Colors.black,
                fixedSize: const Size(100, 100),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
               ),
                child: Text("Entrar",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                ),),
                ),
            ],
          )
        ],
      ),
      ),
    );
  }
}
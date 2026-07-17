import 'package:flutter/material.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<String>images = 
  const [
  'assets/images/beetle.png',
  'assets/images/butterfly.png',
  'assets/images/spider.png',
  'assets/images/mantis.png',
  'assets/images/worms.png',
  'assets/images/aligator_1.png',
  'assets/images/beetle_2.png',
  'assets/images/butterfly.png',
  'assets/images/centipede.png',
  'assets/images/dice.png', 
  'assets/images/eye.png', 
  'assets/images/flower.png',
  'assets/images/frog_1.png',
  'assets/images/frog_2.png',
  'assets/images/goat.png', 
  'assets/images/mantis_2.png', 
  'assets/images/mantis.png', 
  'assets/images/octo_1.png', 
  'assets/images/octo_2.png', 
  'assets/images/scorpio_1.png',
  'assets/images/snake_1.png',
  'assets/images/snake_2.png', 
  'assets/images/snake_3.png', 
  'assets/images/tentacle.png', 
  'assets/images/wasp_1.png', 
  'assets/images/cithaerius.png',
  'assets/images/wasp_2.png', 
  ];

  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(title:
        const Text(
        "Amna's Gallery",
        style: TextStyle(
          fontSize: 40,
          fontWeight: FontWeight.bold,
          color: Colors.white70,
        )       
        ),    
      centerTitle: true,
      backgroundColor: const Color.fromARGB(255, 8, 8, 8),
      ),
      body: GridView.builder(
        
        padding: const EdgeInsets.all(20),
        itemCount: images.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          ), 
        itemBuilder: (context , index){
          final imagepath = images[index];
          return GestureDetector(
            onTap: (){
              Navigator.push(
                context, 
                MaterialPageRoute( 
                  builder:(context) => DetailScreen(imagepath: imagepath)
              ));
            },
            child: Hero(
              tag: imagepath,
               child: Image.asset(imagepath, fit: BoxFit.cover)
               ),
        );
        }
        ),
      
    );
  }
}
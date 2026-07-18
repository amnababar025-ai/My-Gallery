import 'package:flutter/material.dart';
import 'package:photo_gallery/widget/gallery_tile.dart';
import 'detail_screen.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
  class _HomeScreenState extends State<HomeScreen>{
   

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
      backgroundColor: const Color.fromARGB(255, 234, 234, 234),
      appBar: AppBar(title:
        const Text(
        "Amna's Gallery",
        style: TextStyle(
          fontSize: 40,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        )    
          
        ),    
      centerTitle: true,
      backgroundColor: const Color.fromARGB(255, 159, 158, 158),
      ),
      body: MasonryGridView.count(
        
        padding: const EdgeInsets.all(20),
        itemCount: images.length,
          crossAxisCount: 4,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          
           
        itemBuilder: (context , index){
          
          final imagepath = images[index];
          
          final title = [
          'Stag Beetle',
          'Spider-butterfly Hybrid',
          'Silhouette Spider',
          'Praying Mantis',
          'Earthworms',
          'Crocodile',
          'Strawberry Beetle',
          'Butterfly-Spider Hybrid',
          'Centipede',
          'Greed Dice',
          'Watching Eye',
          'Leopard Lily',
          'Metallic Frog Figurine',
          'Pink Poison Dart Frog',
          'Cyclops Animal Skull',
          'Mantis Face',
          'Praying Mantis',
          'Octopus',
          'Octo Eye',
          'Scorpion',
          'Nature Snake',
          'Sceze Snake',
          "Lust's Mouth",
          'Sucking Tentacle',
          'Blue Wasp',
          'Cithaerias Butterfly',
          'Hornet',
           ] ;
           
          return GestureDetector(
            onTap: (){
              Navigator.push(
                context, 
                MaterialPageRoute( 
                  builder:(context) => DetailScreen(imagepath: imagepath)
              ));
            },

            child: GalleryTile(
              imagepath: imagepath,
              title: title[index],
              )
       
        ) ;
        }
      )
        );
            
        }
         
  }
        
      
              
        
          
        
        
      
    
  

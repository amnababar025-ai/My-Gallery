import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String imagepath;
  const DetailScreen({super.key, required this.imagepath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Image Detail'),
      backgroundColor: const Color.fromARGB(255, 171, 183, 188)
      ),
      body: Center(
        child: Hero(
          tag: imagepath, 
          child: Image.asset(imagepath)
          ),         
      ),
    floatingActionButton: FloatingActionButton(
      onPressed: () {
        showDialog(
        context: context,
        builder: (_) {
          return AlertDialog(
        title: const Text('Image Info'),
        content: Text('Path : $imagepath'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Close'))
        ],
        ) ;
        }
        );
      },
      child: const Icon(Icons.info),
      ),
    );
  }
}
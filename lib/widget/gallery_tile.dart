import 'package:flutter/material.dart';

class GalleryTile extends StatefulWidget {
  final String imagepath;
  final String title;
  const GalleryTile ({super.key, required this.imagepath, required this.title});
 
  @override
  State<GalleryTile>createState() => _GalleryTileState();

} 
class _GalleryTileState extends  State<GalleryTile>{
  bool _isHovered = false;

  @override
Widget build (BuildContext context) {
return MouseRegion(
  onEnter: (_) => setState(() {
    _isHovered = true;
  }),
  onExit: (_)=> setState(() {
    _isHovered = false;
  }),

  child: Column(
    children: [
      Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(widget.imagepath, fit: BoxFit.cover,),
            ),
            Positioned(
              right: 8,
              top: 8,
              child: AnimatedOpacity(
                opacity: _isHovered ? 1.0 : 0.0,
                 duration:const Duration(milliseconds: 200),
                 
              child : Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 94, 94, 94),
                  shape : BoxShape.circle,
                   
                ),
                padding: const EdgeInsets.all(5),
              child: Icon(Icons.unfold_more, color: Colors.white),
              )
              )
            )
        ],
      ),
              const SizedBox(height: 2),
               Text(
                widget.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.right,
                style : const TextStyle(
                 fontSize: 15,
                 fontWeight: FontWeight.w600,
                 
                )
               ),
              const SizedBox(height : 20)
    ],
  ),
);
}
}
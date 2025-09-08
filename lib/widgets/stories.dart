import 'package:copy_of_instagram/data/images_url.dart';
import 'package:flutter/material.dart';

//Precisei transformar o Feed em Stateful e transformei o Stories sem querer...
//Acontece!!
class Stories extends StatefulWidget {
  const Stories({super.key, required this.userStoryImage, required this.userName});

  final String userStoryImage;
  final String userName;

  @override
  State<StatefulWidget> createState() {
    return _StoriesState();
  }
}

class _StoriesState extends State<Stories> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 90,
          margin: EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.purple, Colors.pink, Colors.amber],
              begin: Alignment.topRight,
              end: Alignment.bottomCenter,
            ),
            shape: BoxShape.circle,
          ),
          child: Container(
            // width: 80,
            margin: EdgeInsets.all(2.5),
            decoration: BoxDecoration(
              border: BoxBorder.all(color: Colors.black, width: 4),
              image: DecorationImage(
                image: NetworkImage(widget.userStoryImage),
                fit: BoxFit.cover,
              ),
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),
        ),
        
        Positioned(
          bottom: 0,
          child: SizedBox(
            width: 100,
            child: Text(
              widget.userName,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class StoriesDoUser extends StatelessWidget {
  const StoriesDoUser({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 85,
          margin: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
        ),
        Positioned(
          left: 3,
          right: 3,
          bottom: 3,
          top: 3,
          child: Container(
            width: 80,
            margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(imagesURL[7]),
                fit: BoxFit.cover,
              ),
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),
        ),
        
        Positioned(
          left: 66,
          right: 10,
          bottom: 10,
          top: 68,
          child: Container(
            //width: 10,
            //margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.black, width: 2),
              color: Colors.white,
            ),
            child: Icon(Icons.add, color: Colors.black, size: 15),
          ),
        ),
        Positioned(
          bottom: 0,
          child: SizedBox (
            width: 100,
            child: Text(
              'Seu story',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

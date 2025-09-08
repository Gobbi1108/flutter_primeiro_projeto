import 'package:flutter/material.dart';

class AbaInformationFeed extends StatelessWidget {
  const AbaInformationFeed({
    super.key,
    required this.usernameInfo,
    this.musicInfo,
    required this.usernameFoto,
  });

  final String usernameFoto;
  final String usernameInfo;
  final String? musicInfo;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 60,
      padding: EdgeInsets.only(left: 10, bottom: 0, top: 8),
      color: Colors.black,
      child: Row(
        children: [
          
          Stack(
            children: [
              Container(
                width: 40,
                margin: EdgeInsets.all(1),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.pink, Colors.amber],
                    begin: Alignment.topRight,
                    end: Alignment.bottomCenter,
                  ),
                  shape: BoxShape.circle,
                ),
              ),
              Positioned(
                left: 3,
                right: 3,
                bottom: 3,
                top: 3,
                child: Container(
                  decoration: BoxDecoration(
                    border: BoxBorder.all(color: Colors.black, width: 2),
                    image: DecorationImage(
                      image: NetworkImage(usernameFoto),
                      fit: BoxFit.cover,
                    ),
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 10),
          TemMusica(temNome: usernameInfo, temMusica: musicInfo),
        ],
      ),
    );
  }
}

class TemMusica extends StatelessWidget {
  const TemMusica({super.key, this.temMusica, required this.temNome});

  final String? temMusica;
  final String temNome;

  @override
  Widget build(BuildContext context) {
    if (temMusica == null) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            temNome,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 15,
            ),
          ),
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            temNome,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 15,
            ),
          ),
          Row(
            children: [
              Icon(Icons.music_note, size: 15),
              Text(temMusica!, style: TextStyle(color: Colors.white, fontSize: 12)),
            ],
          ),
        ],
      );
    }
  }
}

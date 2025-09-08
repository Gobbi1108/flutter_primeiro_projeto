import 'package:copy_of_instagram/widgets/widgets_feed/aba_information_feed.dart';
import 'package:flutter/material.dart';

class Feed extends StatefulWidget {
  const Feed({
    super.key,
    required this.imageFeed,
    required this.username,
    this.music,
    required this.userFoto,
  });

  final String username;
  final String? music;
  final String imageFeed;
  final String userFoto;

  @override
  State<StatefulWidget> createState() {
    return _FeedState();
  }
}

class _FeedState extends State<Feed> {
  bool _isFavorite = false;
  bool _isSaved = false;
  @override
  Widget build(BuildContext context) {
    if (widget.music == null) {}
    return Stack(
      children: [
        //Conteúdo principal
        Container(
          height: MediaQuery.of(context).size.height * 0.8,
          width: MediaQuery.of(context).size.width,
          color: Colors.orange,
          child: Image.network(widget.imageFeed, fit: BoxFit.cover),
        ),

        //Primeira "Aba" - (Nome do usuário, musica, e afins)
        AbaInformationFeed(
          musicInfo: widget.music,
          usernameInfo: widget.username,
          usernameFoto: widget.userFoto,
        ),

        //Aba de ação (Curtir, comentar, compartilhar, salvar).
        Positioned(
          bottom: 0,
          child: Container(
            height: 50,
            width: MediaQuery.of(context).size.width,
            color: Colors.black,
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (_isFavorite == false) {
                        _isFavorite = true;
                      } else {
                        _isFavorite = false;
                      }
                    });
                  },
                  icon: _isFavorite
                      ? Icon(Icons.favorite, color: Colors.red)
                      : Icon(Icons.favorite_outline),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.chat_bubble_outline_rounded),
                ),
                IconButton(onPressed: () {}, icon: Icon(Icons.send_rounded)),
                Spacer(),
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (_isSaved == false) {
                        _isSaved = true;
                      } else {
                        _isSaved = false;
                      }
                    });
                  },
                  icon: _isSaved
                      ? Icon(Icons.bookmark_rounded, size: 30)
                      : Icon(Icons.bookmark_outline_rounded, size: 30),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

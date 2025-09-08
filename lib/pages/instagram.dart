import 'package:copy_of_instagram/data/feed_dummy.dart';
import 'package:copy_of_instagram/widgets/feed.dart';
import 'package:copy_of_instagram/widgets/stories.dart';
import 'package:copy_of_instagram/data/images_url.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Instagram extends StatelessWidget {
  const Instagram({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: false,

        iconSize: 25,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home Instagram',
            backgroundColor: Colors.black,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.play_circle_outline_rounded),
            label: 'Reels Instagram',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.messenger_outline_rounded),
            label: 'Mensagens Instagram',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search Instagram',
          ),
          BottomNavigationBarItem(
            icon: Container(
              width: 25,
              height: 25,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(imagesURL[7]),
                  fit: BoxFit.cover,
                ),
                shape: BoxShape.circle,
                color: Colors.white,
              ),
            ),
            label: 'Perfil Instagram',
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(height: MediaQuery.of(context).padding.top),
                Row(
                  children: [
                    Container(width: 20),
                    Text(
                      'Instagram',
                      style: GoogleFonts.pacifico(
                        textStyle: TextStyle(color: Colors.white, fontSize: 28),
                      ),
                    ),
                    Spacer(),
                    IconButton(icon: Icon(Icons.add_a_photo), onPressed: () {}),
                    IconButton(
                      icon: Icon(Icons.favorite_outline_outlined),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: listaUserStory.length,
                itemBuilder: (context, index) {
                  final story = listaUserStory[index];
                  if (index == 0) {
                    return StoriesDoUser();
                  } else {
                    return Stories(
                      userStoryImage: story.foto,
                      userName: story.username,
                    );
                  }
                },
              ),
            ),
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final post = conteudoFeed[index];
              return Feed(
                userFoto: post.user.foto,
                imageFeed: post.fotoFeed,
                username: post.user.username,
                music: post.music,
              );
            }, childCount: conteudoFeed.length),
          ),
        ],
      ),
    );
  }
}

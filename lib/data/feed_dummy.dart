import 'package:copy_of_instagram/data/images_url.dart';
import 'package:copy_of_instagram/data/user_dummy.dart';
import 'package:copy_of_instagram/model/feed_model.dart';

List<String> listaDeMusica = [
  'Charlie Brown JR • Céu Azul',
  'Gorillaz • Feel Good Inc.',
  'Radiohead • Creep',
  'The Strokes • Last Nite',
  'Surf Curse • Freaks',
];

List<String> nomeUsers = [
  'rafa.bororo',
  'gabriel.gobbi',
  'rafa.bororo',
  'adnael.arruda',
  'tata',
  'rafa.bororo',
  '_baroni',
  'carolzinha_',
  'adnael.arruda',
  'tata',
  'bushy_war',
  'ma_zinho',
];

List<String> fotosFeed = [
  'https://wallpapers.com/images/hd/pingu-hula-hoop-mjaxwvo5d85plxg6.jpg',
  'https://static.wikia.nocookie.net/cswikia/images/3/37/Cs2_boxart.jpg/revision/latest/thumbnail/width/360/height/360?cb=20230930151452',
  'https://w7.pngwing.com/pngs/55/751/png-transparent-pingu-going-to-school-cartoons-pingu-thumbnail.png',
  'https://pbs.twimg.com/profile_images/1144338301954011137/gbYmeEd3_400x400.jpg',
  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ2H6ZnODl980Q_Q0xhfzLXjCi1icY9MKXAoA&s',
  'https://static.wikia.nocookie.net/pingu4940/images/8/8d/O_Primeiro_beijo_do_Pingu.jpg/revision/latest?cb=20160928013257&path-prefix=pt-br',
  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQM8iiF75ThILLJrv00dUwloLDx34isk8A1Ww&s',
  'https://store-images.s-microsoft.com/image/apps.21507.13663857844271189.4c1de202-3961-4c40-a0aa-7f4f1388775a.20ed7782-0eda-4f9d-b421-4cc47492edc6',
  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcStE-QBHddDtAVDTwA40IKYpIlVAgY7F-nD5g&s',
  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSwgNQO1oUZQqucAJThJhVz0bUUowdGbfAH3A&s',
  'https://i.pinimg.com/736x/1c/ed/62/1ced624076ee0da26e13a072b3b7fb73.jpg',
  'https://p2.trrsf.com/image/fget/cf/1200/1600/middle/images.terra.com/2025/04/17/853359977-ready-or-not.png',
  'https://app.skin.land/blogfiles/tcM9xQ4xDE3NhaW55xHiEN20SMtzxy7fFr9biJWF.png',
];

List<FeedModel> conteudoFeed = [
  FeedModel(user: usuarios[1], fotoFeed: fotosFeed[0]),
  FeedModel(user: usuarios[0], fotoFeed: fotosFeed[1], music: listaDeMusica[1]),
  FeedModel(user: usuarios[1], fotoFeed: fotosFeed[2]),
  FeedModel(user: usuarios[2], fotoFeed: fotosFeed[3]),
  FeedModel(user: usuarios[3], fotoFeed: fotosFeed[4], music: listaDeMusica[4]),
  FeedModel(user: usuarios[4], fotoFeed: fotosFeed[6]),
  FeedModel(user: usuarios[5], fotoFeed: fotosFeed[7], music: listaDeMusica[2]),
  FeedModel(user: usuarios[2], fotoFeed: fotosFeed[8]),
  FeedModel(user: usuarios[0], fotoFeed: imagesURL[0], music: listaDeMusica[0]),
  FeedModel(user: usuarios[1], fotoFeed: fotosFeed[5], music: listaDeMusica[3]),
  FeedModel(user: usuarios[3], fotoFeed: fotosFeed[9]),
  FeedModel(user: usuarios[6], fotoFeed: fotosFeed[10]),
  FeedModel(user: usuarios[7], fotoFeed: fotosFeed[11]),
  FeedModel(user: usuarios[8], fotoFeed: fotosFeed[12]),
];

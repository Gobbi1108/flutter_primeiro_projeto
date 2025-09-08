import 'package:copy_of_instagram/model/user_model.dart';

class FeedModel {
  const FeedModel({required this.user, required this.fotoFeed, this.music});
  
  final UserModel user;
  final String fotoFeed;
  final String? music;
}
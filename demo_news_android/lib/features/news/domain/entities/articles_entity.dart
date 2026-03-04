import 'package:equatable/equatable.dart';

class Source extends Equatable{
  final String? id;//questin mark for null also is can be null,!can not be null,??"condition ?? if null then"###"
  final String name;

  const Source({
    this.id,//because it is nulable thats why is not required
    required this.name,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [id,name];
}


class ArticlesEntity extends Equatable{
  final String authar;
  final String title;
  final String description;
  final String url;
  final String urlToImage;
  final String published;
  final String content;

  const ArticlesEntity({
    required this.authar,
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.published,
    required this.content,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [authar,title,description,url,urlToImage,published,content];

}

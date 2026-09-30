 
 import 'package:dio/dio.dart';
 import '../models/post_model.dart';
 import 'posts_remote_data_source.dart';

 
 
 class PostsRemoteDataSourceImpl
    implements PostsRemoteDataSource {

  final Dio dio ;
  PostsRemoteDataSourceImpl(this.dio);

@override 
Future<List<PostModel>> getPosts() async {
 final response = await dio.get (
          'https://jsonplaceholder.typicode.com/posts',
 );
 return(response.data as List).map((json)=>PostModel.fromJson(json)).toList();

}
@override 
Future<PostModel>addPost(PostModel post) async{
    final response = await  dio.post(
              'https://jsonplaceholder.typicode.com/posts',
               data: post.toJson(),

    );
    return PostModel.fromJson(response.data);
}
 @override
 Future<PostModel> updatePost(PostModel post) async{
    final response = await  dio.put(
        'https://jsonplaceholder.typicode.com/posts/${post.id}',        
        data: post.toJson(),

        
    );
    return PostModel.fromJson(response.data);
 }
 @override
 Future<void>deletePost (int id )async{
      await dio.delete(
        'https://jsonplaceholder.typicode.com/posts/$id',
     );
   
 }



















    }







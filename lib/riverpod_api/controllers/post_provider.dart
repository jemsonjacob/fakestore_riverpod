import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:statemngnt_riverpod/riverpod_api/models/posts_model.dart';
import 'package:statemngnt_riverpod/riverpod_api/services/posts_services.dart';

//create provider for postservices
final apiServiceProvider = Provider<PostService>((ref) {
  return PostService();
});

final postProvider = FutureProvider<List<PostModel>>((ref) {
  final apiServices = ref.read(apiServiceProvider);

  return apiServices.fetchPosts();
});

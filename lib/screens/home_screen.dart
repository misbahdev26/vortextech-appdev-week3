import 'package:flutter/material.dart';

import '../models/post.dart';
import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Post>> _futurePosts;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _futurePosts = _apiService.fetchPosts();
  }

  Future<void> _refresh() async {
    setState(() {
      _futurePosts = _apiService.fetchPosts();
    });
    await _futurePosts;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => setState(() => _futurePosts = _apiService.fetchPosts()),
          )
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: FutureBuilder<List<Post>>(
          future: _futurePosts,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Error: ${snapshot.error}',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () => setState(() => _futurePosts = _apiService.fetchPosts()),
                        child: const Text('Try Again'),
                      )
                    ],
                  ),
                ),
              );
            }

            final posts = snapshot.data;
            if (posts == null || posts.isEmpty) {
              return const Center(child: Text('No posts found'));
            }

            return ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final p = posts[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(p.title),
                    subtitle: Text(p.body, maxLines: 2, overflow: TextOverflow.ellipsis),
                    trailing: Text('#${p.id}'),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

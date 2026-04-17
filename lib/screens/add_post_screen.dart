import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/post_service.dart';

class AddPostScreen extends StatefulWidget {
  const AddPostScreen({super.key});

  @override
  State<AddPostScreen> createState() => _AddPostScreenState();
}

class _AddPostScreenState extends State<AddPostScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _postService = PostService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Post')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _titleController, decoration: const InputDecoration(labelText: 'Judul')),
            TextField(controller: _contentController, decoration: const InputDecoration(labelText: 'Konten'), maxLines: 3),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final post = Post(title: _titleController.text, content: _contentController.text);
                bool success = await _postService.createPost(post);
                if (success && mounted) Navigator.pop(context);
              },
              child: const Text('Simpan Post'),
            )
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/post_service.dart';

class EditPostScreen extends StatefulWidget {
  final Post post;
  const EditPostScreen({super.key, required this.post});

  @override
  State<EditPostScreen> createState() => _EditPostScreenState();
}

class _EditPostScreenState extends State<EditPostScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  final _postService = PostService();

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.post.title);
    _contentController = TextEditingController(text: widget.post.content);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Post')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _titleController, decoration: const InputDecoration(labelText: 'Judul')),
            TextField(controller: _contentController, decoration: const InputDecoration(labelText: 'Konten'), maxLines: 3),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final updatedPost = Post(
                  id: widget.post.id,
                  title: _titleController.text,
                  content: _contentController.text
                );
                bool success = await _postService.updatePost(widget.post.id!, updatedPost);
                if (success && mounted) Navigator.pop(context);
              },
              child: const Text('Update Post'),
            )
          ],
        ),
      ),
    );
  }
}
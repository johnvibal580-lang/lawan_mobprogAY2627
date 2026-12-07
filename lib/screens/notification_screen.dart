import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/notifications.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<_NotificationPost> _posts = [
    _NotificationPost(
      name: 'Test',
      post: 'Post',
      description: 'Description',
      date: DateTime.now(),
      showImagePlaceholder: true,
    ),
    _NotificationPost(
      name: 'Alex',
      post: 'A new post',
      description: 'No image attached',
      date: DateTime.now().subtract(const Duration(days: 1)),
      showImagePlaceholder: false,
    ),
  ];

  Future<void> _addPost() async {
    final post = await _showAddPostDialog(context);
    if (post == null || !mounted) return;

    setState(() {
      _posts.insert(
        0,
        _NotificationPost(
          name: post.name,
          post: post.post,
          description: post.description,
          date: DateTime.now(),
          showImagePlaceholder: post.showImagePlaceholder,
        ),
      );
    });
  }

  Future<_PostDraft?> _showAddPostDialog(BuildContext context) async {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController();
    final postController = TextEditingController();
    final descriptionController = TextEditingController();
    var showImagePlaceholder = true;

    try {
      return await showDialog<_PostDraft>(
        context: context,
        builder: (dialogContext) => StatefulBuilder(
          builder: (context, setDialogState) => AlertDialog(
            title: const Text('Add post'),
            content: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: 'Name'),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Enter a name'
                          : null,
                    ),
                    TextFormField(
                      controller: postController,
                      decoration: const InputDecoration(labelText: 'Post'),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Enter post text'
                          : null,
                    ),
                    TextFormField(
                      controller: descriptionController,
                      decoration: const InputDecoration(
                        labelText: 'Description',
                      ),
                    ),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Show image placeholder'),
                      value: showImagePlaceholder,
                      onChanged: (value) {
                        setDialogState(() {
                          showImagePlaceholder = value ?? false;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () {
                  if (!formKey.currentState!.validate()) return;
                  Navigator.pop(
                    dialogContext,
                    _PostDraft(
                      name: nameController.text.trim(),
                      post: postController.text.trim(),
                      description: descriptionController.text.trim(),
                      showImagePlaceholder: showImagePlaceholder,
                    ),
                  );
                },
                child: const Text('Add'),
              ),
            ],
          ),
        ),
      );
    } finally {
      nameController.dispose();
      postController.dispose();
      descriptionController.dispose();
    }
  }

  void _removePost(int index) {
    setState(() {
      _posts.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(12)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Posts: ${_posts.length}'),
              FilledButton.icon(
                onPressed: _addPost,
                icon: const Icon(Icons.add),
                label: const Text('Add post'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _posts.length,
            itemBuilder: (context, index) {
              final post = _posts[index];
              return notif.Notification(
                name: post.name,
                post: post.post,
                description: post.description,
                date: post.date,
                showImagePlaceholder: post.showImagePlaceholder,
                onDelete: () => _removePost(index),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _NotificationPost {
  const _NotificationPost({
    required this.name,
    required this.post,
    required this.description,
    required this.date,
    required this.showImagePlaceholder,
  });

  final String name;
  final String post;
  final String description;
  final DateTime date;
  final bool showImagePlaceholder;
}

class _PostDraft {
  const _PostDraft({
    required this.name,
    required this.post,
    required this.description,
    required this.showImagePlaceholder,
  });

  final String name;
  final String post;
  final String description;
  final bool showImagePlaceholder;
}

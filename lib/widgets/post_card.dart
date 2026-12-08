import 'package:material_ui/material_ui.dart';

import 'custom_text.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.profileImageUrl,
    this.imageUrl,
  });

  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final String? profileImageUrl;
  final String? imageUrl;

  Widget _buildImage(String? imageUrl, double width, double height) {
    if (imageUrl == null || imageUrl.isEmpty) {
      return Container(width: width, height: height, color: Colors.grey[300]);
    }

    final isNetworkImage =
        imageUrl.startsWith('http://') || imageUrl.startsWith('https://');
    final image = isNetworkImage
        ? Image.network(
            imageUrl,
            width: width,
            height: height,
            fit: BoxFit.cover,
          )
        : Image.asset(
            imageUrl,
            width: width,
            height: height,
            fit: BoxFit.cover,
          );

    if (width == height) {
      return ClipOval(child: image);
    }
    return ClipRRect(borderRadius: BorderRadius.circular(8), child: image);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildImage(profileImageUrl, 44, 44),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(text: date, fontSize: 12, color: Colors.grey),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            CustomText(text: postContent, fontSize: 14, color: Colors.black),
            if (imageUrl != null) ...[
              const SizedBox(height: 12),
              _buildImage(imageUrl, double.infinity, 220),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.thumb_up_alt_outlined, size: 18),
                const SizedBox(width: 6),
                CustomText(
                  text: '$numOfLikes',
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

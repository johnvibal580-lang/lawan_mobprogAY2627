import 'package:material_ui/material_ui.dart';

import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;

  Widget _buildLeadingImage() {
    if (icon != null) {
      return SizedBox(width: 50, height: 50, child: Center(child: icon));
    }

    if (imageUrl == null || imageUrl!.isEmpty) {
      return Container(width: 50, height: 50, color: Colors.grey[300]);
    }

    final isNetworkImage =
        imageUrl!.startsWith('http://') || imageUrl!.startsWith('https://');
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: isNetworkImage
          ? Image.network(imageUrl!, width: 50, height: 50, fit: BoxFit.cover)
          : Image.asset(imageUrl!, width: 50, height: 50, fit: BoxFit.cover),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: _buildLeadingImage(),
      title: CustomText(text: name, fontSize: 14, color: Colors.grey),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: post,
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          CustomText(text: description, fontSize: 13, color: Colors.grey),
        ],
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    );
  }
}

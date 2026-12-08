import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_font.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.date,
    required this.showImagePlaceholder,
    required this.onDelete,
    this.avatarUrl,
    this.imageUrl,
  });

  final String name;
  final String post;
  final String description;
  final DateTime date;
  final bool showImagePlaceholder;
  final VoidCallback onDelete;
  final String? avatarUrl;
  final String? imageUrl;

  Widget _buildImage({required String source, required double height}) {
    if (source.trim().isEmpty) {
      return Container(
        width: double.infinity,
        height: height,
        color: AppColors.placeholder,
        child: const Center(
          child: Icon(
            Icons.image_outlined,
            size: 48,
            color: AppColors.secondaryText,
          ),
        ),
      );
    }

    final isNetworkImage =
        source.startsWith('http://') || source.startsWith('https://');
    final fallback = Container(
      width: double.infinity,
      height: height,
      color: AppColors.placeholder,
      child: const Center(
        child: Icon(
          Icons.broken_image,
          size: 48,
          color: AppColors.secondaryText,
        ),
      ),
    );

    return SizedBox(
      width: double.infinity,
      height: height,
      child: isNetworkImage
          ? Image.network(
              source,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => fallback,
            )
          : Image.asset(
              source,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => fallback,
            ),
    );
  }

  Widget _buildAvatar() {
    final source = avatarUrl?.trim() ?? '';
    if (source.isEmpty) {
      return Icon(Icons.person, size: ScreenUtil().setSp(42));
    }
    return ClipOval(
      child: _buildImage(source: source, height: ScreenUtil().setSp(42)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setSp(10),
        vertical: ScreenUtil().setSp(5),
      ),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SizedBox(
                  width: ScreenUtil().setSp(42),
                  height: ScreenUtil().setSp(42),
                  child: _buildAvatar(),
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFont(
                        text: name,
                        fontSize: ScreenUtil().setSp(18),
                        color: AppColors.text,
                        fontWeight: FontWeight.w800,
                      ),
                      Text(
                        MaterialLocalizations.of(
                          context,
                        ).formatMediumDate(date),
                        style: TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: ScreenUtil().setSp(12),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete_outline),
                  tooltip: 'Remove post',
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(6)),
            CustomFont(
              text: 'Posted: $post',
              fontSize: ScreenUtil().setSp(13),
              color: AppColors.text,
            ),
            if (description.isNotEmpty)
              CustomFont(
                text: description,
                fontSize: ScreenUtil().setSp(12),
                color: AppColors.text,
                fontStyle: FontStyle.italic,
              ),
            if (showImagePlaceholder) ...[
              SizedBox(height: ScreenUtil().setHeight(8)),
              _buildImage(
                source: imageUrl?.trim() ?? '',
                height: ScreenUtil().setHeight(150),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

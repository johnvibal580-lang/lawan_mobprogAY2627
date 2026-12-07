import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_font.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String avatarUrl;
  final String? imageUrl;
  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    required this.avatarUrl,
    this.imageUrl,
    required this.date,
  });

  Widget _buildAvatar(double diameter) {
    return ClipOval(
      child: Image.network(
        avatarUrl,
        width: diameter,
        height: diameter,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          width: diameter,
          height: diameter,
          color: AppColors.placeholder,
          child: const Icon(Icons.person, color: AppColors.surface),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildAvatar(ScreenUtil().setSp(40)),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFont(
                      text: userName,
                      fontSize: ScreenUtil().setSp(15),
                      color: AppColors.text,
                      fontWeight: FontWeight.bold,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomFont(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: AppColors.secondaryText,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(3)),
                        Icon(
                          Icons.public,
                          color: AppColors.secondaryText,
                          size: ScreenUtil().setSp(15),
                        ),
                      ],
                    ),
                  ],
                ),
                Spacer(),
                Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            // Post Content
            CustomFont(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: AppColors.text,
            ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            hasImage == true
                ? imageUrl == null
                      ? Container(
                          width: double.infinity,
                          height: ScreenUtil().setHeight(200),
                          color: AppColors.placeholder,
                          child: const Center(
                            child: Icon(
                              Icons.image,
                              size: 48,
                              color: AppColors.secondaryText,
                            ),
                          ),
                        )
                      : Image.network(
                          imageUrl!,
                          width: double.infinity,
                          height: ScreenUtil().setHeight(200),
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                width: double.infinity,
                                height: ScreenUtil().setHeight(200),
                                color: AppColors.placeholder,
                                child: const Center(
                                  child: Icon(
                                    Icons.broken_image,
                                    size: 48,
                                    color: AppColors.secondaryText,
                                  ),
                                ),
                              ),
                        )
                : SizedBox(height: ScreenUtil().setHeight(1)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.thumb_up, color: AppColors.accent),
                    SizedBox(width: ScreenUtil().setWidth(4)),
                    CustomFont(
                      text: numOfLikes.toString(),
                      fontSize: ScreenUtil().setSp(12),
                      color: AppColors.accent,
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.comment, color: AppColors.accent),
                    SizedBox(width: ScreenUtil().setWidth(4)),
                    CustomFont(
                      text: 'Comment',
                      fontSize: ScreenUtil().setSp(12),
                      color: AppColors.accent,
                    ),
                  ],
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.redo, color: AppColors.accent),
                  label: CustomFont(
                    text: 'Share',
                    fontSize: ScreenUtil().setSp(12),
                    color: AppColors.accent,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                _buildAvatar(ScreenUtil().setSp(28)),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Container(
                  padding: EdgeInsets.fromLTRB(ScreenUtil().setSp(10), 0, 0, 0),
                  alignment: Alignment.centerLeft,
                  height: ScreenUtil().setHeight(25),
                  width: ScreenUtil().setWidth(330),
                  decoration: BoxDecoration(
                    color: AppColors.subtleSurface,
                    borderRadius: BorderRadius.all(
                      Radius.circular(ScreenUtil().setSp(10)),
                    ),
                  ),
                  child: CustomFont(
                    text: 'Write a comment...',
                    fontSize: ScreenUtil().setSp(11),
                    color: AppColors.secondaryText,
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomFont(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ],
        ),
      ),
    );
  }
}

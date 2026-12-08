import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/newsfeed_card.dart';
import '../widgets/custom_text.dart';

import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: AssetImage('assets/bg.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage('assets/kuyabeng.jpg'),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Cyrus John Lawan',
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: '9M',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '1.2k',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: AppColors.accent,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _posts() {
  return Column(
    children: [
      const NewsFeedCard(
        userName: 'Cyrus John Lawan',
        postContent: 'Oh bat andito ka?',
        numOfLikes: 100,
        date: 'December 6',
        avatarUrl: 'assets/kuyabeng.jpg',
      ),
      const NewsFeedCard(
        userName: 'Cyrus John Lawan',
        postContent: 'Whattaaa View!!',
        numOfLikes: 100,
        date: 'December 6',
        hasImage: true,
        imageUrl: 'assets/bg.jpg',
        avatarUrl: 'assets/kuyabeng.jpg',
      ),
      const NewsFeedCard(
        userName: 'Cyrus John Lawan',
        postContent: 'BOSSING?!.',
        numOfLikes: 100,
        date: 'December 6',
        hasImage: true,
        imageUrl: 'assets/bossing.jpg',
        avatarUrl: 'assets/kuyabeng.jpg',
      ),
    ],
  );
}

Widget _about() {
  return Column(
    children: [
      const CustomInformation(
        name: 'About',
        post: 'Cyrus John Lawan',
        description: 'BSIT student',
        imageUrl: 'assets/kuyabeng.jpg',
      ),
      CustomInformation(
        name: 'Studied at',
        post: 'National University',
        description: 'BSIT MWA',
        imageUrl: 'assets/nu.jpg',
      ),
      CustomInformation(
        name: 'In a relationship',
        post: 'Makati',
        description: 'since 2023',
        icon: Icon(Icons.favorite, size: ScreenUtil().setSp(35)),
      ),
    ],
  );
}

Widget _photos() {
  return GridView.count(
    primary: false,
    padding: const EdgeInsets.all(20),
    crossAxisSpacing: 10,
    mainAxisSpacing: 10,
    crossAxisCount: 2,
    children: const <Widget>[
      _ProfilePhoto(imageSource: 'assets/kuyabeng.jpg'),
      _ProfilePhoto(imageSource: 'assets/bg.jpg'),
      _ProfilePhoto(imageSource: 'assets/nu.jpg'),
      _ProfilePhoto(imageSource: 'assets/bossing.jpg'),
    ],
  );
}

class _ProfilePhoto extends StatelessWidget {
  const _ProfilePhoto({required this.imageSource});

  final String imageSource;

  @override
  Widget build(BuildContext context) {
    final source = imageSource.trim();
    if (source.isEmpty) {
      return Container(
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
    return isNetworkImage
        ? Image.network(
            source,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: AppColors.placeholder,
              child: const Icon(
                Icons.broken_image,
                color: AppColors.secondaryText,
              ),
            ),
          )
        : Image.asset(
            source,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: AppColors.placeholder,
              child: const Icon(
                Icons.broken_image,
                color: AppColors.secondaryText,
              ),
            ),
          );
  }
}

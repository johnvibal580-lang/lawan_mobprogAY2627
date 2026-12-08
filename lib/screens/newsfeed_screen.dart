import 'package:material_ui/material_ui.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Lycute',
          postContent: 'babae usto, istento ayaw... talaga talaga ka',
          numOfLikes: 8000,
          avatarUrl:
              'assets/ly.jpg',
          date: 'October 11',
        ),
        NewsFeedCard(
          userName: 'CYRUS JOHN LAWAN',
          postContent: 'otw kahit walang pupuntahan.',
          numOfLikes: 6000,
          hasImage: true,
          avatarUrl: 'assets/kuyabeng.jpg',
          imageUrl: 'assets/kuyabeng1.jpg',
          date: 'December 8',
        ),
        NewsFeedCard(
          userName: 'Boss Atan',
          postContent: 'isang kindat ka lang',
          numOfLikes: 8000,
          hasImage: true,
          avatarUrl:
              'assets/atan.jpg',
          imageUrl:
              'assets/atan.jpg',
          date: 'December 2',
        ),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'JOE GOLDBERG',
          postContent: 'LIKA NGA',
          numOfLikes: 100,
          avatarUrl:
              'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200&h=200&fit=crop&crop=faces',
          date: 'October 11',
        ),
        NewsFeedCard(
          userName: 'CYRUS JOHN LAWAN',
          postContent: 'Asset image from the local project.',
          numOfLikes: 100,
          hasImage: true,
          avatarUrl: 'assets/kuyabeng.jpg',
          imageUrl: 'assets/bg.jpg',
          date: 'December 8',
        ),
        NewsFeedCard(
          userName: 'EVA ELFIE',
          postContent: 'GANDA DIBA?',
          numOfLikes: 200,
          hasImage: true,
          avatarUrl:
              'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&h=200&fit=crop&crop=faces',
          imageUrl:
              'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=1200&auto=format&fit=crop',
          date: 'December 2',
        ),
      ],
    );
  }
}

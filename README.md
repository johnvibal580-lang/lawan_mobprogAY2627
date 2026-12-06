# Cyrus John V. Lawan

## INF - 246

## CTMOBPGL

## Lab Activity 1

### Laboratory Discussion: Adding Dynamic Images to the Newsfeed

In this activity, I added network images to `newsfeed_card.dart` using Flutter's `Image.network` widget. The post image is controlled by the `hasImage` and `imageUrl` values passed to each `NewsFeedCard` from `newsfeed_screen.dart`.

When `hasImage` is true and an image URL is available, the card displays the image using `BoxFit.cover`. If the post has no image, `hasImage` remains false and the image area is not displayed. If an image is expected but its URL is missing or it fails to load, the card shows a placeholder or fallback icon instead. This allows the same newsfeed card to display both text-only posts and posts with images.
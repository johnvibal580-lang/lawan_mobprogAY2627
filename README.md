# Cyrus John V. Lawan

## INF - 246

## CTMOBPGL

## Lab Activity 1

### Laboratory Discussion: Adding Dynamic Images to the Newsfeed

In this activity, I added network images to `newsfeed_card.dart` using Flutter's `Image.network` widget. The post image is controlled by the `hasImage` and `imageUrl` values passed to each `NewsFeedCard` from `newsfeed_screen.dart`.

When `hasImage` is true and an image URL is available, the card displays the image using `BoxFit.cover`. If the post has no image, `hasImage` remains false and the image area is not displayed. If an image is expected but its URL is missing or it fails to load, the card shows a placeholder or fallback icon instead. This allows the same newsfeed card to display both text-only posts and posts with images.

## Lab Activity 2

### Lab Activity 2A: List Widgets

Nagawa ko nang maayos ang 10 posts at 20 notifications gamit ang Flutter widgets. Inayos ko ang bawat post at notification upang maging organisado at madaling makita ng users. Naipatupad ko rin ang mga enhancements tulad ng dynamic AppBar title, dagdag na BottomNavigationBar items, bagong app name, at color palette.

Ang naging challenges ko ay ang pag-aayos ng layout, paglalagay ng tamang impormasyon, at pag-aayos ng errors sa code. Nalutas ko ang mga ito sa pamamagitan ng pag-check at pag-test ng bawat bahagi ng application. Sa activity na ito, mas natuto akong gumamit ng Flutter widgets at gumawa ng mas maayos at user-friendly na application.
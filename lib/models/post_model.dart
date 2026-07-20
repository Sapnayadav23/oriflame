/// Simple data model for a single "Smart Post" card.
/// All values are hardcoded/demo data as suggested by the assignment brief
/// ("minimum time on backend/API — hardcoded values are fine").
class PostModel {
  final String id;
  final String authorAvatarUrl;
  final String communityLabel; // e.g. "High-converting in Oriflame Community"
  final String badgeText; // "Ready to share" or "Trending right now on sale"
  final String imageUrl;
  final String productImageUrl;
  final String productName;
  final String productPrice;
  final String discountLabel; // "30% off"
  final String songRecommendation; // "Bad Habits by Ed Sheeran"
  final String caption;
  final String referralCode;
  final String referralLink;

  const PostModel({
    required this.id,
    required this.authorAvatarUrl,
    required this.communityLabel,
    required this.badgeText,
    required this.imageUrl,
    required this.productImageUrl,
    required this.productName,
    required this.productPrice,
    required this.discountLabel,
    required this.songRecommendation,
    required this.caption,
    required this.referralCode,
    required this.referralLink,
  });
}

/// Local path to the real product photo supplied for the demo.
/// Registered as a Flutter asset in pubspec.yaml (assets/images/).
const String _eclatPhoto = 'assets/images/1.jpg';
const String _eclatPhoto2 = 'assets/images/eclat_perfume.jpg';
const String _eclatPhoto3 = 'assets/images/3.jpg';

/// Local path to the profile/author avatar. Was previously a
/// `https://i.pravatar.cc/...` network URL — that only shows a photo when
/// the device/preview has internet access, and silently falls back to the
/// grey "image not supported" icon otherwise (which is what was showing).
/// Bundled as an asset instead so the avatar always renders.
const String _authorAvatar = 'assets/images/profile.png';

/// Hardcoded demo posts (mirrors "Content 10 / 11 / 21" from the Figma file).
final List<PostModel> demoPosts = [
  const PostModel(
    id: 'content_10',
    authorAvatarUrl: _authorAvatar,
    communityLabel: 'High-converting in Oriflame Community',
    badgeText: 'Ready to share',
    imageUrl: _eclatPhoto,
    productImageUrl: _eclatPhoto,
    productName: 'Eclat Femme Eau de Parfum',
    productPrice: '\$24.99',
    discountLabel: '30% off',
    songRecommendation: 'Bad Habits by Ed Sheeran',
    caption:
        'Elevate your beauty with the **Giordani Gold - Eternal Glow '
        'Lipstick SPF 25**! This luxurious creamy lipstick doesn\'t just '
        'promise rich pigments but brings you the benefits of hyaluronic '
        'acid and collagen-boosting peptides too. Pamper your lips with '
        'care while enjoying a long-lasting, luminous colour.\n\n'
        '💄✨ #Oriflame #GiordaniGold #LipCareGoals',
    referralCode: 'UK-AMANDA3012',
    referralLink: 'www.oriflame.com/giordani/amada3012',
  ),
  const PostModel(
    id: 'content_11',
    authorAvatarUrl: _authorAvatar,
    communityLabel: 'High-converting in Oriflame Community',
    badgeText: 'Ready to share',
    imageUrl: _eclatPhoto2,
    productImageUrl: _eclatPhoto2,
    productName: 'Eclat Amour Eau de Parfum',
    productPrice: '\$22.99',
    discountLabel: '30% off',
    songRecommendation: 'Unstoppable by Sia',
    caption:
        '✨ Experience the elegance of Eclat Amour—a fragrance that '
        'captures the essence of romance and sophistication. Let it wrap '
        'you in timeless charm and effortless allure. 💕\n\n'
        '#EclatAmour #TimelessElegance',
    referralCode: 'UK-AMANDA3012',
    referralLink: 'www.oriflame.com/giordani/amada3012',
  ),
  const PostModel(
    id: 'content_21',
    authorAvatarUrl: _authorAvatar,
    communityLabel: 'High-converting in Oriflame Community',
    badgeText: 'Trending right now on sale',
    imageUrl: _eclatPhoto3,
    productImageUrl: _eclatPhoto3,
    productName: 'Eclat Femme Eau de Parfum',
    productPrice: '\$24.99',
    discountLabel: '30% off',
    songRecommendation: 'Bad Habits by Ed Sheeran',
    caption:
        'Elevate your beauty with the **Giordani Gold - Eternal Glow '
        'Lipstick SPF 25**! Trending right now with 30% off — this is '
        'the perfect moment to stock up and share the glow.\n\n'
        '💄✨ #Oriflame #GiordaniGold #TrendingNow',
    referralCode: 'UK-AMANDA3012',
    referralLink: 'www.oriflame.com/giordani/amada3012',
  ),
];

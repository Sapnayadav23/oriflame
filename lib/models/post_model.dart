
class PostModel {
  final String id;
  final String authorAvatarUrl;
  final String communityLabel; 
  final String badgeText; 
  final String imageUrl;
  final String productImageUrl;
  final String productName;
  final String productPrice;
  final String discountLabel;
  final String songRecommendation; 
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

const String _eclatPhoto = 'assets/images/1.jpg';
const String _eclatPhoto2 = 'assets/images/eclat_perfume.jpg';
const String _eclatPhoto3 = 'assets/images/3.jpg';


const String _authorAvatar = 'assets/images/profile.png';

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

import 'package:url_launcher/url_launcher.dart';

class AppLauncher {
  static Future<void> openApp(String platform) async {
    late Uri appUri;
    late Uri storeUri;

    switch (platform) {
      case 'instagram_post':
      case 'instagram_story':
        appUri = Uri.parse('instagram://app');
        storeUri = Uri.parse(
            'https://play.google.com/store/apps/details?id=com.instagram.android');
        break;
      case 'facebook_post':
      case 'facebook_page':
        appUri = Uri.parse('fb://page');
        storeUri = Uri.parse(
            'https://play.google.com/store/apps/details?id=com.facebook.katana');
        break;
      case 'messenger':
        appUri = Uri.parse('fb-messenger://');
        storeUri = Uri.parse(
            'https://play.google.com/store/apps/details?id=com.facebook.orca');
        break;
      case 'tiktok':
        appUri = Uri.parse('tiktok://');
        storeUri = Uri.parse(
            'https://play.google.com/store/apps/details?id=com.zhiliaoapp.musically');
        break;
      default:
        return;
    }

    if (await canLaunchUrl(appUri)) {
      await launchUrl(appUri);
    } else {
      await launchUrl(storeUri, mode: LaunchMode.externalApplication);
    }
  }
}
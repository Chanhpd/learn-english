import 'package:url_launcher/url_launcher.dart';

class UrlLauncherHelper {
  static Future<bool> launchURL(String urlString) async {
    try {
      final Uri url = Uri.parse(urlString);
      
      // Check if the URL can be launched first
      if (!await canLaunchUrl(url)) {
        return false;
      }
      
      // Use platformDefault mode for better compatibility
      // This will open web URLs in browser and other URLs appropriately
      return await launchUrl(
        url,
        mode: LaunchMode.platformDefault,
      );
    } catch (e) {
      return false;
    }
  }
}


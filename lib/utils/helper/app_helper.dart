import 'package:url_launcher/url_launcher.dart';

class AppHelper {
  static void callPhone(String phoneNumber) async {
    final Uri url = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      print("Can't make a call.");
    }
  }

  static void openWhatsApp(String phoneNumber) async {
    // Clean the phone number: remove spaces, dashes, etc.
    String cleanPhone = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');
    // Try WhatsApp app first
    Uri whatsappUri = Uri(
      scheme: 'whatsapp',
      host: 'send',
      queryParameters: {'phone': cleanPhone},
    );
    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
      return;
    }
    // Fallback to web WhatsApp
    Uri webUri = Uri.parse("https://wa.me/$cleanPhone");
    if (await canLaunchUrl(webUri)) {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
    } else {
      print("Can't open WhatsApp.");
    }
  }
}

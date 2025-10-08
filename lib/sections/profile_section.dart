import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileSection extends StatelessWidget {
  const ProfileSection({super.key});

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final titleColor = isDark
        ? const Color.fromARGB(255, 20, 20, 20)
        : const Color.fromARGB(255, 246, 243, 243);
    final descColor = isDark
        ? const Color.fromARGB(255, 254, 255, 255)
        : const Color.fromARGB(255, 255, 255, 255).withOpacity(0.95);
    return SizedBox(
      height: 520,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('lib/assets/me1.jpg', fit: BoxFit.cover),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.9)],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(top: 200),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Mark Anthon R. Talan',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: titleColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 0),
                Container(
                  width: 60,
                  height: 3,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isDark
                          ? [
                              const Color.fromARGB(255, 242, 243, 242),
                              const Color.fromARGB(255, 25, 25, 25),
                            ]
                          : [
                              const Color.fromARGB(255, 237, 238, 237),
                              const Color.fromARGB(255, 6, 6, 6),
                            ],
                    ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isDark
                          ? [
                              const Color.fromARGB(255, 248, 247, 247),
                              const Color.fromARGB(255, 14, 14, 14),
                            ]
                          : [
                              const Color.fromARGB(255, 251, 250, 251),
                              const Color.fromARGB(255, 28, 27, 28),
                            ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'BSIT - 3RD YEAR SECTION A',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? const Color.fromARGB(207, 250, 250, 254)
                          : const Color.fromARGB(255, 18, 18, 18),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'FISHISDABEST',
                    style: TextStyle(
                      fontSize: 15,
                      fontStyle: FontStyle.italic,
                      color: descColor,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SocialIconButton(
                      assetPath: 'lib/assets/tiktok1.png',
                      url: 'https://www.tiktok.com/@talan.markanthon',
                      onPressed: _launchUrl,
                    ),
                    const SizedBox(width: 16),
                    SocialIconButton(
                      assetPath: 'lib/assets/newfb.png',
                      url: 'https://www.facebook.com/Monabean2004',
                      onPressed: _launchUrl,
                    ),
                    const SizedBox(width: 16),
                    SocialIconButton(
                      assetPath: 'lib/assets/insta.png',
                      url: 'https://www.instagram.com/monabean2004/',
                      onPressed: _launchUrl,
                    ),
                  ],
                ),
                const SizedBox(height: 15),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SocialIconButton extends StatelessWidget {
  final String assetPath;
  final String url;
  final Future<void> Function(String) onPressed;

  const SocialIconButton({
    super.key,
    required this.assetPath,
    required this.url,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onPressed(url),
      borderRadius: BorderRadius.circular(30),
      child: Image.asset(assetPath, width: 40, height: 40, fit: BoxFit.contain),
    );
  }
}

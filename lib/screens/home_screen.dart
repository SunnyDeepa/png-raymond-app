import 'package:flutter/material.dart';
import 'package:png_raymond_app/screens/webview_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _pngUrl = 'https://bizzspace.in/PNG_CRM_Dev/Login';
  static const _raymondUrl = 'https://bizzspace.in/Raymond_HRIMS_Live/Login';

  void _openWebView(
    BuildContext context, {
    required String title,
    required String url,
    required IconData icon,
    required Color color,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => WebViewScreen(
          title: title,
          url: url,
          accentColor: color,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bizzspace Apps'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              Text(
                'Choose an application',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 32),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _AppLaunchCard(
                      label: 'Go to PNG',
                      subtitle: 'PNG CRM Dev Login',
                      icon: Icons.business_center_rounded,
                      color: const Color(0xFF1565C0),
                      onTap: () => _openWebView(
                        context,
                        title: 'PNG CRM',
                        url: _pngUrl,
                        icon: Icons.business_center_rounded,
                        color: const Color(0xFF1565C0),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _AppLaunchCard(
                      label: 'Go to Raymond',
                      subtitle: 'Raymond HRIMS Live Login',
                      icon: Icons.groups_rounded,
                      color: const Color(0xFF6A1B9A),
                      onTap: () => _openWebView(
                        context,
                        title: 'Raymond HRIMS',
                        url: _raymondUrl,
                        icon: Icons.groups_rounded,
                        color: const Color(0xFF6A1B9A),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AppLaunchCard extends StatelessWidget {
  const _AppLaunchCard({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String label;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color.withValues(alpha: 0.35)),
            color: color.withValues(alpha: 0.08),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: Row(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(icon, size: 36, color: color),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: color,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        subtitle,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withValues(alpha: 0.7),
                            ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios_rounded, color: color, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

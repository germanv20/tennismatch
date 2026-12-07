import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:tennismatch/gen_l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/app_update_service.dart';
import '../utils/store_links.dart';

/// Wraps the whole app (MaterialApp.builder). Checks for a forced update at
/// start and whenever the app comes back to the foreground; while one is
/// pending it covers everything with a full-screen "Update required" page
/// that can't be dismissed. See [AppUpdateService] for how each platform works.
class AppUpdateGate extends StatefulWidget {
  final Widget child;
  const AppUpdateGate({super.key, required this.child});

  @override
  State<AppUpdateGate> createState() => _AppUpdateGateState();
}

class _AppUpdateGateState extends State<AppUpdateGate>
    with WidgetsBindingObserver {
  bool _blocked = false;
  bool _checking = false;
  DateTime? _lastCheck;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _check();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    // iOS asks the network: at most hourly, unless we're already blocked
    // (then the user may have just updated and come back).
    final recent = _lastCheck != null &&
        DateTime.now().difference(_lastCheck!) < const Duration(hours: 1);
    if (!_blocked &&
        recent &&
        defaultTargetPlatform == TargetPlatform.iOS) {
      return;
    }
    _check();
  }

  Future<void> _check() async {
    if (_checking) return;
    _checking = true;
    final required = await AppUpdateService.check();
    _lastCheck = DateTime.now();
    _checking = false;
    if (mounted && required != _blocked) setState(() => _blocked = required);
  }

  Future<void> _onUpdatePressed() async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      final still = await AppUpdateService.retryAndroid();
      if (mounted && still != _blocked) setState(() => _blocked = still);
      if (still) {
        // Play's flow isn't available: send them to the listing instead.
        await launchUrl(Uri.parse(StoreLinks.playStore),
            mode: LaunchMode.externalApplication);
      }
    } else {
      await launchUrl(Uri.parse(StoreLinks.appStore),
          mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (_blocked)
          Positioned.fill(child: _UpdateRequiredPage(onUpdate: _onUpdatePressed)),
      ],
    );
  }
}

class _UpdateRequiredPage extends StatelessWidget {
  final VoidCallback onUpdate;
  const _UpdateRequiredPage({required this.onUpdate});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.system_update,
                  size: 72, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 24),
              Text(
                loc?.updateRequiredTitle ?? 'Update required',
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                loc?.updateRequiredBody ??
                    'A new version of Tennis Match is available. '
                        'Please update to keep using the app.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 15),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onUpdate,
                  style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14)),
                  child: Text(loc?.updateNow ?? 'Update now'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

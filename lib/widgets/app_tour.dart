import 'package:flutter/material.dart';
import 'package:tennismatch/gen_l10n/app_localizations.dart';

/// One step of the spotlight tour. A step with no [targetKey] is shown as a
/// centered card (welcome / final steps).
class AppTourStep {
  /// Widget to spotlight (also the one scrolled into view).
  final GlobalKey? targetKey;

  /// Extra widgets highlighted together with [targetKey] (e.g. the bell).
  final List<GlobalKey> extraKeys;
  final IconData icon;
  final String title;
  final String body;

  /// Label of the primary button; null → "Next".
  final String? primaryLabel;

  const AppTourStep({
    this.targetKey,
    this.extraKeys = const [],
    required this.icon,
    required this.title,
    required this.body,
    this.primaryLabel,
  });
}

/// Inserts the tour above the whole app. [onClosed] is called once when it
/// ends: `completed` is true when the user reached the last step and pressed
/// its button (false when skipped).
OverlayEntry showAppTour(
  BuildContext context, {
  required List<AppTourStep> steps,
  required void Function(bool completed) onClosed,
}) {
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => _AppTourOverlay(
      steps: steps,
      onClosed: (completed) {
        entry.remove();
        onClosed(completed);
      },
    ),
  );
  Overlay.of(context, rootOverlay: true).insert(entry);
  return entry;
}

class _AppTourOverlay extends StatefulWidget {
  final List<AppTourStep> steps;
  final void Function(bool completed) onClosed;
  const _AppTourOverlay({required this.steps, required this.onClosed});

  @override
  State<_AppTourOverlay> createState() => _AppTourOverlayState();
}

class _AppTourOverlayState extends State<_AppTourOverlay> {
  int _index = 0;
  List<Rect> _holes = const [];
  bool _moving = false;
  // Incremented on every navigation so a slow scroll from an older step
  // can't overwrite the highlight of the current one.
  int _token = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _goTo(0));
  }

  Rect? _rectOf(GlobalKey key) {
    final box = key.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  Future<void> _goTo(int i) async {
    final token = ++_token;
    final step = widget.steps[i];
    setState(() {
      _index = i;
      _moving = true;
      _holes = const [];
    });
    final ctx = step.targetKey?.currentContext;
    if (ctx != null) {
      try {
        await Scrollable.ensureVisible(
          ctx,
          alignment: 0.3,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
        );
      } catch (_) {}
    }
    if (!mounted || token != _token) return;
    // Let the layout settle after scrolling before measuring.
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted || token != _token) return;
    final holes = <Rect>[];
    if (step.targetKey != null) {
      final r = _rectOf(step.targetKey!);
      if (r != null) holes.add(r);
    }
    for (final k in step.extraKeys) {
      final r = _rectOf(k);
      if (r != null) holes.add(r);
    }
    setState(() {
      _holes = holes;
      _moving = false;
    });
  }

  void _next() {
    if (_moving) return;
    if (_index >= widget.steps.length - 1) {
      widget.onClosed(true);
    } else {
      _goTo(_index + 1);
    }
  }

  void _back() {
    if (_moving || _index == 0) return;
    _goTo(_index - 1);
  }

  void _skip() => widget.onClosed(false);

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final step = widget.steps[_index];
    final isLast = _index == widget.steps.length - 1;
    final media = MediaQuery.of(context);
    final size = media.size;
    final centered = step.targetKey == null;

    final card = Material(
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(step.icon, size: 20, color: Colors.green[700]),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    step.title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                        color: Colors.black87),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(step.body,
                style: TextStyle(color: Colors.grey[800], fontSize: 14.5)),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  '${_index + 1} / ${widget.steps.length}',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
                const Spacer(),
                if (!isLast)
                  TextButton(onPressed: _skip, child: Text(loc.tourSkip)),
                if (_index > 0)
                  TextButton(onPressed: _back, child: Text(loc.tourBack)),
                // A custom (long) label gets its own full-width row below.
                if (step.primaryLabel == null)
                  ElevatedButton(
                    onPressed: _moving ? null : _next,
                    child: Text(loc.tourNext),
                  ),
              ],
            ),
            if (step.primaryLabel != null) ...[
              const SizedBox(height: 4),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _moving ? null : _next,
                  child: Text(
                    step.primaryLabel!,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );

    Widget positioned;
    if (centered) {
      positioned = Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: card,
        ),
      );
    } else if (_holes.isEmpty) {
      // Still scrolling/measuring: show only the scrim.
      positioned = const SizedBox.shrink();
    } else {
      final hole = _holes.first;
      // Bubble goes below the highlight when there is room, else above.
      final spaceBelow = size.height - media.padding.bottom - hole.bottom;
      final below = spaceBelow >= 230;
      positioned = Positioned(
        left: 16,
        right: 16,
        top: below ? hole.bottom + 16 : null,
        bottom: below ? null : size.height - hole.top + 16,
        child: card,
      );
    }

    return Stack(
      children: [
        // Absorbs every tap so nothing underneath can be triggered by accident.
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {},
            child: CustomPaint(painter: _TourScrimPainter(_holes)),
          ),
        ),
        if (centered) positioned else if (_holes.isNotEmpty) positioned,
      ],
    );
  }
}

/// Dark scrim with rounded cut-outs around every highlighted rect.
class _TourScrimPainter extends CustomPainter {
  final List<Rect> holes;
  const _TourScrimPainter(this.holes);

  @override
  void paint(Canvas canvas, Size size) {
    var path = Path()..addRect(Offset.zero & size);
    for (final h in holes) {
      final cut = Path()
        ..addRRect(RRect.fromRectAndRadius(
            h.inflate(6), const Radius.circular(20)));
      path = Path.combine(PathOperation.difference, path, cut);
    }
    canvas.drawPath(
      path,
      Paint()..color = Colors.black.withValues(alpha: 0.75),
    );
  }

  @override
  bool shouldRepaint(covariant _TourScrimPainter old) => old.holes != holes;
}

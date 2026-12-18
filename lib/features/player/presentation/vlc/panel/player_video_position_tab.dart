import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../../l10n/generated/app_localizations.dart';

import '../../../../settings/presentation/player_settings_provider.dart';

/// The live settings binding passed into the player panel, which is a route
/// and deliberately does not read providers itself.
class VideoPositionBinding {
  const VideoPositionBinding({
    required this.settings,
    required this.onChanged,
    required this.onChangeEnd,
  });

  final ValueListenable<PlayerSettings> settings;
  final ValueChanged<double> onChanged;
  final ValueChanged<double> onChangeEnd;
}

/// iOS portrait picture placement. Slider changes update the player live;
/// the screen's notifier persists the selected value for the next session.
class PlayerVideoPositionTab extends StatelessWidget {
  const PlayerVideoPositionTab({required this.binding, super.key});

  final VideoPositionBinding binding;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<PlayerSettings>(
      valueListenable: binding.settings,
      builder: (context, settings, _) {
        final position = settings.portraitVideoPositionY
            .clamp(-0.45, 0.45)
            .toDouble();
        final label = '${(position * 100).round()}%';
        return ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
          children: [
            const Icon(Icons.crop_free_rounded, size: 34),
            const SizedBox(height: 12),
            const Text(
              AppLocalizations.of(context)!.verticalPosition,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              AppLocalizations.of(context)!.subtitlePosition,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 28),
            Row(
              children: [
                const Icon(Icons.arrow_upward_rounded, size: 18),
                Expanded(
                  child: Slider(
                    value: position,
                    min: -0.45,
                    max: 0.45,
                    divisions: 90,
                    label: label,
                    onChanged: binding.onChanged,
                    onChangeEnd: binding.onChangeEnd,
                  ),
                ),
                const Icon(Icons.arrow_downward_rounded, size: 18),
              ],
            ),
            Center(
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: position == 0
                  ? null
                  : () {
                      binding.onChanged(0);
                      binding.onChangeEnd(0);
                    },
              icon: const Icon(Icons.restart_alt_rounded),
              label: Text(AppLocalizations.of(context)!.resetToDefault),
            ),
          ],
        );
      },
    );
  }
}

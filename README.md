# SkyStream — Hackerixy iOS Fork

This repository is a fork of [SkyStream](https://github.com/akashdh11/skystream), originally created by **[Akashdh11](https://github.com/akashdh11)**.

This README documents only the iOS-specific additions maintained in this fork.

## iOS changes

### Subtitle positioning and sizing
- Customize subtitle placement from the iOS player subtitle settings.
- Adjust subtitle position and size with an interactive on-screen preview.
- Extend vertical subtitle positioning from 0% to 500%, with saved adjustments for embedded and sidecar subtitles.
- Keep the chosen subtitle layout between playback sessions.
- Restore subtitle layout and appearance settings to their defaults.

### Subtitle appearance
- Customize subtitle text size and colour.
- Adjust subtitle text opacity.
- Customize background colour and opacity.
- Configure outline, bold styling, and font family.
- Choose subtitle text encoding.

### External subtitles
- Apply the saved subtitle placement to external or side-loaded subtitle tracks.

### Portrait video layout and controls
- Move the native player control bar to the top in portrait orientation.
- Drag the video picture vertically in portrait mode to position it independently of the subtitle layer.
- Save the selected video position automatically between playback sessions.
- Reset the portrait video position from Player Settings.
- Keep the layout changes limited to portrait iOS playback; landscape playback is unchanged.

## iOS build

The repository includes a GitHub Actions workflow that builds an **unsigned iOS IPA**. The IPA is not App Store-signed and must be signed before normal installation.

## Attribution

- **iOS fork additions:** [Hackerixy](https://github.com/hackerixy)
- **Original project:** [Akashdh11 / SkyStream](https://github.com/akashdh11/skystream)

The original project and its contributors retain credit for their work. Existing copyright notices and license terms remain applicable.

## License

See [LICENSE](LICENSE).


### iOS portrait player positioning
- The native player control bar is placed below the title row with additional spacing for safer-area alignment.
- The player Options panel includes a Video tab on iOS, with a vertical position slider and a restore-default control.
- Video placement updates live and is saved across sessions. It is independent of subtitle placement; landscape playback is unchanged.

# SkyStream

<div align="center">

  **A cross-platform, extension-driven media client**

  [![Unsigned iOS IPA](https://github.com/hackerixy/skystream/actions/workflows/ios-unsigned.yml/badge.svg?branch=master)](https://github.com/hackerixy/skystream/actions/workflows/ios-unsigned.yml)
  [![License: GPL-3.0](https://img.shields.io/badge/License-GPL--3.0-blue.svg)](LICENSE)
  [![Flutter](https://img.shields.io/badge/Built%20with-Flutter-02569B?logo=flutter&logoColor=white)](https://flutter.dev/)

  **Maintained fork by [Hackerixy](https://github.com/hackerixy)**  
  [Source repository](https://github.com/hackerixy/skystream) · [Upstream project](https://github.com/akashdh11/skystream) · [Upstream releases](https://github.com/akashdh11/skystream/releases)

</div>

SkyStream is a modern media client inspired by CloudStream. It uses a plugin-based architecture to discover and play media from providers configured by the user. The project is built with Flutter and supports a range of desktop, mobile and TV environments.

> **Important:** SkyStream does not include or host video sources. Users add their own extensions and are responsible for ensuring that their use of those extensions complies with applicable laws and copyright requirements.

---

## About this fork

This repository is a community-maintained fork of **[akashdh11/skystream](https://github.com/akashdh11/skystream)**. The upstream project remains the foundation of the application. This fork preserves that attribution and focuses its ongoing work on player improvements, subtitle usability, reliability, and a reproducible iOS build.

### Fork improvements

- **Interactive subtitle placement** — drag subtitles to reposition them and pinch to resize the on-screen overlay.
- **Persistent subtitle layout** — save horizontal and vertical placement so the chosen layout is retained between playback sessions.
- **External subtitle positioning** — apply saved vertical placement to side-loaded subtitle tracks as well as the native player overlay.
- **Expanded subtitle appearance controls** — adjust text size and colour, background colour and opacity, vertical placement, outline, bold styling, font family, text opacity, and subtitle encoding.
- **More precise positioning** — fine-grained vertical adjustment and a wider set of useful position presets.
- **Remote and TV navigation** — subtitle settings use ordered focus traversal and explicit D-pad Up/Down navigation.
- **Subtitle settings reliability** — reset behaviour, persistence, and player subtitle presentation are covered by focused tests.
- **CI and iOS packaging** — a dedicated workflow installs dependencies, runs Dart analysis and Flutter tests, builds an unsigned iOS app, packages it as an IPA, and uploads the artifact.

These changes are maintained in this fork; they should not be interpreted as claims that every item is part of the upstream project.

## Build and CI status

The dedicated unsigned iOS workflow completed successfully on **17 December 2026**.

| Check | Result |
|:--|:--|
| Xcode and macOS runner setup | Passed |
| Flutter setup and dependency installation | Passed |
| Dart analysis | Passed |
| Flutter tests | Passed |
| Unsigned iOS app build | Passed |
| IPA packaging and artifact upload | Passed |

**Verified build:** [Unsigned iOS IPA — workflow run #27](https://github.com/hackerixy/skystream/actions/runs/50027134603)

The workflow uses the `macos-15-intel` GitHub-hosted runner. The resulting unsigned IPA is published as the `skystream-ios-unsigned-ipa` workflow artifact. Open the run above and download it from the **Artifacts** section. Workflow artifacts are temporary and have an expiry date shown by GitHub.

The IPA is **not App Store signed**. You must sign it with your own Apple developer credentials or use a compatible sideloading tool before installing it on a device.

## Features

The application builds on SkyStream's upstream feature set, including:

- Provider and extension-based media discovery.
- SkyStream JavaScript plugins and supported CloudStream, Nuvio, and Stremio integrations.
- Search and content discovery, including TMDB-powered metadata.
- Video playback, episode navigation, playback controls, and watch progress.
- External and online subtitle support, with configurable subtitle appearance.
- Optional watch-list and progress synchronisation with supported tracking services.
- Offline downloads and external-player integration.
- Localisation and configurable application settings.

Feature availability can vary by platform, provider, extension, and the capabilities of the selected media source.

## Platforms

SkyStream's cross-platform foundation comes from the upstream project. **This fork's currently maintained automated release workflow is focused on the unsigned iOS build.** The presence of platform support in the upstream application does not mean this fork currently publishes or tests a release for every platform.

| Platform | Project support | Fork CI focus |
|:--|:--:|:--:|
| Android / Android TV | Upstream-supported | Not currently packaged by this fork's release workflow |
| iOS | Supported; sideloading required | Unsigned IPA build |
| Windows | Upstream-supported | Not currently packaged by this fork's release workflow |
| macOS | Upstream-supported | Not currently packaged by this fork's release workflow |
| Linux | Upstream-supported | Not currently packaged by this fork's release workflow |

## Installing the iOS build

1. Open the [latest successful unsigned iOS workflow run](https://github.com/hackerixy/skystream/actions/runs/50027134603).
2. Download **`skystream-ios-unsigned-ipa`** from the run's Artifacts section.
3. Use a compatible sideloading tool, such as [Sideloadly](https://sideloadly.io/) or [Impactor](https://impactor.khcrysalis.dev/), to sign and install the IPA.
4. Follow the sideloading tool's instructions to trust the developer profile on your device if prompted.

A free Apple account may have signing and provisioning limitations. The IPA provided by this workflow is unsigned and does not bypass Apple's signing requirements.

## Build from source

### Requirements

- Flutter SDK (the iOS workflow currently pins Flutter **3.47.7**).
- Xcode and the iOS SDK for iOS builds.
- Git and the platform tooling required by Flutter.

### Get the source

```bash
git clone https://github.com/hackerixy/skystream.git
cd skystream
flutter pub get
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```

### Build an unsigned iOS app

On macOS with Xcode installed:

```bash
flutter build ios --release --no-codesign
```

The repository's [unsigned iOS workflow](.github/workflows/ios-unsigned.yml) contains the complete automated build and IPA packaging steps, including the configured Dart defines and artifact upload.

For architecture and platform-specific contributor guidance, see the upstream [contributor documentation](https://github.com/akashdh11/skystream/blob/main/docs/CONTRIBUTING.md).

## Contributing and support

Issues and contributions related to this fork can be opened in the [Hackerixy SkyStream repository](https://github.com/hackerixy/skystream).

For general application questions and upstream project discussions, consult the [upstream repository](https://github.com/akashdh11/skystream) and its community resources:

- [Upstream issues](https://github.com/akashdh11/skystream/issues)
- [Upstream Discord](https://discord.gg/73XGA8Mxn9)
- [Upstream Telegram](https://t.me/+Ez5Vsv2pUUFjZmNl)

## Credits and attribution

- **Original project and upstream maintainer:** [akashdh11 / SkyStream](https://github.com/akashdh11/skystream). This fork is built on the upstream project's work and retains its project identity and attribution.
- **Fork maintenance and changes documented here:** [Hackerixy](https://github.com/hackerixy).
- **Underlying technologies and integrations:** Flutter, Dart, Riverpod, VLC, CloudStream-compatible extensions, TMDB, and the other projects acknowledged in the source tree and their respective documentation.

Please refer to the upstream repository for its original contributor history. All third-party projects and integrations remain the property of their respective authors.

## License

This project is distributed under the **GNU General Public License v3.0 (GPL-3.0)**. See [LICENSE](LICENSE) for the full license text. The fork retains the upstream project's license; preserve applicable copyright and license notices when redistributing or modifying the code.

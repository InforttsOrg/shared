<p align="center">
  <img src="assets/banner.jpg" alt="Infortts Shared Core (`infortts_shared`)" width="100%" />
</p>

<h1 align="center">Infortts Shared Core (`infortts_shared`)</h1>

<p align="center"><strong>Reusable cross-platform Flutter/Dart SDK, observability tools, UI primitives, and OTA update core powering Infortts apps.</strong></p>

<!-- github-badges:start -->
[![Stars](https://img.shields.io/github/stars/InforttsOrg/shared?style=flat-square&logo=github)](https://github.com/InforttsOrg/shared/stargazers) [![Forks](https://img.shields.io/github/forks/InforttsOrg/shared?style=flat-square&logo=github)](https://github.com/InforttsOrg/shared/network/members) [![Issues](https://img.shields.io/github/issues/InforttsOrg/shared?style=flat-square)](https://github.com/InforttsOrg/shared/issues) [![PRs](https://img.shields.io/github/issues-pr/InforttsOrg/shared?style=flat-square)](https://github.com/InforttsOrg/shared/pulls) [![Contributors](https://img.shields.io/github/contributors/InforttsOrg/shared?style=flat-square)](https://github.com/InforttsOrg/shared/graphs/contributors) [![Last Commit](https://img.shields.io/github/last-commit/InforttsOrg/shared?style=flat-square)](https://github.com/InforttsOrg/shared/commits)

[![Top Language](https://img.shields.io/github/languages/top/InforttsOrg/shared?style=flat-square)](https://github.com/InforttsOrg/shared) [![Repo Size](https://img.shields.io/github/repo-size/InforttsOrg/shared?style=flat-square)](https://github.com/InforttsOrg/shared) [![License](https://img.shields.io/github/license/InforttsOrg/shared?style=flat-square)](https://github.com/InforttsOrg/shared) [![Release](https://img.shields.io/github/v/release/InforttsOrg/shared?include_prereleases&style=flat-square)](https://github.com/InforttsOrg/shared/releases) [![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=flat-square)](https://github.com/InforttsOrg/shared/pulls)

[![CI: Ci](https://github.com/InforttsOrg/shared/actions/workflows/ci.yml/badge.svg)](https://github.com/InforttsOrg/shared/actions/workflows/ci.yml) [![CI: Ota Auto Publish](https://github.com/InforttsOrg/shared/actions/workflows/ota_auto_publish.yml/badge.svg)](https://github.com/InforttsOrg/shared/actions/workflows/ota_auto_publish.yml)

[License (MIT)](LICENSE) · [Cross-Platform UI Guide](SHADCN_CROSS_PLATFORM.md)
<!-- github-badges:end -->

---

## Highlights

- **Unified Design & UI Layer** — Shared cross-platform component conventions documented in `SHADCN_CROSS_PLATFORM.md`.
- **Built-In Observability** — Structured logging (`infortts_logger.py`) and lightweight telemetry server (`infortts_observability_server.py`).
- **Real-Time App Context** — Reusable context helpers so apps and AI assistants share structured state cleanly.
- **Cross-Platform Notifications & Comms** — Consistent multi-channel notification wrappers across desktop, web, and mobile clients.
- **Secure OTA Update Pattern** — Standardized manifest checking and encrypted patch verification utilities.

## Tech Stack

| Area | Stack |
| --- | --- |
| Core SDK | Dart / Flutter |
| Utilities | Python logging & observability helpers |
| Automation | Fastlane, GitHub Actions |

## Quick Start

```bash
flutter pub get
flutter test
```

## Contributing

Keep changes backwards-compatible across downstream apps and include tests for new shared helpers. Released under the **MIT License**.

<!-- github-insights:start -->

---

## Star History

<a href="https://star-history.com/#InforttsOrg/shared&Date">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=inforttsorg/shared&type=Date&theme=dark" />
    <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=inforttsorg/shared&type=Date" />
    <img alt="Star History" src="https://api.star-history.com/svg?repos=inforttsorg/shared&type=Date" />
  </picture>
</a>

## Contributors & Activity

<a href="https://github.com/InforttsOrg/shared/graphs/contributors">
  <img alt="Contributors" src="https://contrib.rocks/image?repo=InforttsOrg/shared" />
</a>

[Pulse](https://github.com/InforttsOrg/shared/pulse) · [Commit Activity](https://github.com/InforttsOrg/shared/graphs/commit-activity) · [Contributors](https://github.com/InforttsOrg/shared/graphs/contributors) · [Network](https://github.com/InforttsOrg/shared/network) · [Issues](https://github.com/InforttsOrg/shared/issues) · [Pull Requests](https://github.com/InforttsOrg/shared/pulls)

<!-- github-insights:end -->

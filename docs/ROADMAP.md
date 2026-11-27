# MajoGram roadmap

Source base: Telegram Android 13.2.2 (7303), 21f7d109da6ab3506c9e9577f98c6a38771ab335. Preserve GPL and file-level attribution; GPLv2-only / GPLv3 combinations require review. Do not import proprietary source, secrets, telemetry or brand assets.

## Foundation v0.1 (current)
| ID | Task | State |
| --- | --- | --- |
| MG-000 | Initial audit | Complete |
| MG-001 | Toolchain | Complete |
| MG-002 | Clone/submodules | Complete |
| MG-003 | Baseline build and smoke | Complete |
| MG-004 | Identity, environments, pt-BR | Implementation in progress |
| MG-005 | Own Telegram API credentials | Pending |
| MG-006 | Independent signing | Pending (Dev debug signing only) |
| MG-007 | Central MajoGram settings | Pending |
| MG-008 | CI | Pending |
| MG-009 | ChatGPT feasibility | Pending |
| MG-010 | Documentation | Ongoing |
| MG-011 | Independent APK validation | Pending |

## Later releases
- v0.2 organization and UI: Plus Messenger, Cherrygram, Nekogram; tabs/folders, menus, gestures, accessibility, streamer mode.
- v0.3 productivity: notes, bookmarks, quick replies, reminders, timeline.
- v0.4 media: CameraX, downloads, audio and editing.
- v0.5 communities and infrastructure: moderation, proxies, FOSS practices (Mercurygram).
- v0.6 user-authorized ChatGPT feasibility: verify official integration eligibility and Telegram content terms; no automatic ingestion or sending.
- v1.0 release tests, security, license/provenance, reproducible builds, release documentation.

Reference repos: arsLan4k1390/Cherrygram, nicegram/Nicegram-Android, Mercurygram/Mercurygram, NextAlone/Nagram, Nekogram/Nekogram, rafalense/Plus-Messenger, imemessenger/iMe-Android, AyuGram/AyuGram4A, TDesktop-x64/tdesktop, exteraSquad/exteraGram. Graph Messenger: behavior-only reference. File-specific licenses and dependencies must be verified before reuse. No ghost/anti-recall/secret chat protections bypasses. Keep a provenance ledger before importing third-party code.

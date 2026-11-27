# MajoGram — current handoff

Last updated: 2026-11-27. Read AGENTS.md before taking action. Branch: foundation/v0.1; repo https://github.com/MajoLabs/MajoGram. Local checkout: F:\Projetos\MajoGram on Majoz (Windows). Master remains upstream commit 21f7d109da6ab3506c9e9577f98c6a38771ab335. Do not infer state from old messages; check git and logs.

## Confirmed results
- 21 root submodules, 22/23 recursive synced; QuickJS test262 explicitly update=none upstream.
- SDK 36, NDK 27.2.12479018, CMake 3.22.1, Build Tools 36.0.0, Gradle 8.13, AGP 8.13.2, Microsoft OpenJDK 21.0.12.1. Android Studio JBR had jvm.cfg issue; system Java worked.
- Original standalone debug build: BUILD SUCCESSFUL in 41m 21s, 307 tasks, APK 127878034 bytes, SHA256 11EDED50B9C42F2DD4445480538E1899AB301E3119AA3446C05B6C79F7B42EE4. Preserved at .gradle/baseline/telegram-13.2.2.apk.
- AVD MajoGram_API36, Pixel 8, API36 x86_64, 4 cores/3GB/8GB, WHPX, adb emulator-5554; show graphical window during tests.
- Baseline install and launch succeeded, launch time 2977ms on second run, crash buffer zero. Evidence .gradle/smoke-tests/20261127-162129 (local, not Git). No successful login validated by agent.
- User reports logging in to official Telegram separately. Never touch that session or use their real number/OTP.
- Upstream checkbox Test Backend could be activated. Test number reached code entry and PHONE_MIGRATE_2; native log showed DC2 test endpoint 149.154.167.40. Expected test code rejected PHONE_CODE_INVALID. No proof of returned config.test_mode yet. Do not retry repeatedly; investigate on fresh isolated Dev install, use official test documentation and own API credentials. Test accounts not private.
- Earlier commits 75e1770 localization policy; 83a9a9e smoke script; 363e17d empty crash log fix.

## Current work MG-004
Dev isolation and first-run pt-BR patch implemented locally; production gate intentional until credentials and signing. See ENVIRONMENTS.md. Build launched using documented Dev command, log .gradle/majogram-dev-build.log; result not yet verified. The first Dev build scheduled native ARM64 despite x86_64 APK filtering; optimize the shared library ABI selection after this build, without interrupting it. Existing original APK and its session are not to be removed. No own API credentials yet. Do not distribute inherited identity/assets/credentials.

## Resume checklist
1. Check `git log -5 --oneline`, `git --no-optional-locks status --short --branch -uno`, remote branch, and `Get-Content .gradle\majogram-dev-build.log -Tail 40`. Check actual Gradle result and APK metadata; no duplicate build while one runs.
2. If failure, inspect first actual error, patch narrowly, rerun same command, update this file.
3. If success, validate APK package com.majolabs.majogram.dev, x86_64, label and version; run smoke script on the dedicated visible emulator and inspect screenshot/Logcat. Confirm baseline still installed; no reset/uninstall.
4. Verify default pt-BR, change language manually and restart (only Dev); inspect test endpoint/config.test_mode without exposing credentials or session contents. Do not attempt real login with inherited credentials.
5. Implement own API configuration, independent signing, visual TEST SERVER indicator, app assets, release guard and full production variant. Validate production and Dev in parallel only once authorized/configured.
6. Update HANDOFF with actual result, commit and push reviewed source/docs, preserve master. Do not claim success before evidence.
### Build checkpoint — 2026-11-27 17:26 BRT
Commit 14ee5b9 published. First Dev build stopped at 17:02:26 during compileDebugJavaWithJavac, not a Gradle BUILD FAILED: PowerShell ErrorActionPreference=Stop converted a native Java 8 deprecation warning on stderr into NativeCommandError (exit 1). Daemon exited; no new APK. Original APK intact. Retry started with cmd.exe /d /c and native stdout/stderr redirection, preserving attempt 1 at .gradle/majogram-dev-build-attempt1.log. Active log .gradle/majogram-dev-build.log; Remote Desktop process PID 15716. Check actual result before installation. Emulator emulator-5554 remains online with GUI visible. No source changes or account/session changes in this checkpoint.
### Build checkpoint — 2026-11-27 (Dev smoke test)
Retry BUILD SUCCESSFUL in 9m 24s at 17:36:10; 306 tasks, 32 executed, 274 up-to-date. APK 71373566 bytes; SHA256 31809BC32E9165B6255E3DB9AC51C9A379316734542427E4C000E48FF79D3D17; package com.majolabs.majogram.dev, label MajoGram Dev, versionName 0.1.0-dev, inherited versionCode 73039, ABI x86_64. Smoke script initially rejected .dev because allowlist omitted dev; corrected, syntax checked and rerun successfully (exit 0). Dev launch 5909ms, PID 6580; zero crash buffer lines. Evidence .gradle/smoke-tests/20261127-175803 (local only). Screenshot inspected: first-run welcome in Brazilian Portuguese, still upstream Telegram logo/name inside app. Both installed packages preserved: Dev UID 10217 and baseline org.telegram.messenger.web UID 10216. Dev-only Logcat contained test DC addresses 149.154.175.40 (4 mentions), 149.154.167.40 (12), 149.154.175.117 (8); zero mentions of the five checked production seed IPs. This is not proof of server config.test_mode or full login. No authentication attempted. Next: verify login UI backend control hidden and language persistence; own API credentials and signing, explicit test mode marker, branding, native ABI optimization, production variant and CI. No user sessions cleared; emulator visible and Dev left open.

# MajoGram — environments (MG-004)

Decision approved 2026-11-27: isolate test and production by Android application ID and native network selection, not a mutable login checkbox.

| Target | Package | Backend | Build |
| --- | --- | --- | --- |
| Reference | org.telegram.messenger.web | Upstream selectable | baseline (default), local reference only |
| MajoGram Dev | com.majolabs.majogram.dev | Test DC, locked | -PmajogramEnvironment=dev, AfatDebug, x86_64 |
| MajoGram production | com.majolabs.majogram | Production DC, locked in native policy | -PmajogramEnvironment=production intentionally blocked until MG-005/MG-006 |

Production is not yet a usable APK. The remaining identity, logo, internal strings, versioning policy, native upstream features and full variant migration require review. Dev uses Android debug signing, app label MajoGram Dev, versionName 0.1.0-dev; legacy versionCode and library version remain for now. The APK packaging is restricted to x86_64; the shared native library still scheduled ARM64 during the first Dev build, so ABI build-time optimization is not yet verified. Dev builds omit upstream Google Services generated configuration, and Google push is disabled when Firebase is not configured. Existing upstream credentials in the original source have not yet been replaced; no real login, distribution or production tests with Dev. Own API registration and configuration are required. Do not reuse upstream Firebase/Google credentials for distribution.

## Implementation
- TMessagesProj_AppStandalone/build.gradle: explicit environment property, app ID, debug signing, ABI filter and production gate.
- TMessagesProj/config/release/AndroidManifest_standalone.xml: label and backup placeholders; Dev backup disabled. Other upstream consumers retain baseline defaults.
- TMessagesProj/jni/tgnet/ConnectionsManager.cpp: selects backend by runtime package before loadConfig, ignores saved config for the opposite backend, refuses switchBackend for locked packages. Baseline unchanged. This must be verified with runtime connection diagnostics; do not import a session across environments.
- LoginActivity.java hides the mutable Test Backend option for locked packages and uses the package-defined environment.
- LocaleController.java preserves saved language, otherwise selects and persists pt_br for MajoGram packages.
- PushListenerController.java and library Gradle: Dev does not use upstream Firebase configuration.

## Build (Windows PowerShell)
From F:\Projetos\MajoGram:
```powershell
$env:ANDROID_HOME = "$env:LOCALAPPDATA\Android\Sdk"
$env:ANDROID_SDK_ROOT = $env:ANDROID_HOME
java -classpath gradle/wrapper/gradle-wrapper.jar org.gradle.wrapper.GradleWrapperMain :TMessagesProj_AppStandalone:assembleAfatDebug -PmajogramEnvironment=dev --console=plain --stacktrace
```
Do not run overlapping builds writing the same APK output. Baseline APK preserved separately at .gradle/baseline/telegram-13.2.2.apk. Verify package and ABI before installing. Run scripts/smoke-emulator.ps1 only after BUILD SUCCESSFUL. Baseline and Dev should coexist, with no data clearing. Native test DC endpoints: 149.154.175.40, 149.154.167.40, 149.154.175.117; production seed endpoints differ. Confirm actual test_mode in server response if available, not just endpoint or checkbox. Avoid logging auth payloads.

## Acceptance criteria still to run
Dev builds/installs/opens, baseline remains installed, package/label/version correct, no crash, pt-BR initial UI and manual language persists across restart, test-only connection and no backend switching. Distinct visual TEST SERVER marker, safe diagnostics, own API/push/signing, production builds and full end-to-end auth are future work. Test DC numbers are public and resettable, never store confidential data.

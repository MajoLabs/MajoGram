# Testes no emulador MajoGram

## Ambiente de referência
- AVD: MajoGram_API36 (Pixel 8, Android 16/API 36, Google APIs, x86_64).
- 4 vCPU, 3072 MiB RAM, 8 GB de armazenamento interno; WHPX.
- Manter a janela do emulador visível ao testar a interface.
- Não usar dispositivos físicos ou outros AVDs sem autorização.

## Build original
Executar na raiz, com SDK 36, NDK 27.2.12479018, CMake 3.22.1 e Build Tools 36.0.0:

```powershell
java -classpath gradle/wrapper/gradle-wrapper.jar org.gradle.wrapper.GradleWrapperMain :TMessagesProj_AppStandalone:assembleAfatDebug --console=plain --stacktrace
```

Aguardar BUILD SUCCESSFUL antes de instalar. O APK original possui identidade Telegram e serve exclusivamente como referência local; não distribuir nem autenticar contas reais com credenciais de exemplo.

## Smoke test
```powershell
.\scripts\smoke-emulator.ps1 -Apk '<caminho do APK>'
```

O script verifica o AVD, a conclusão do boot, o pacote e a activity, instala sem apagar dados, abre a interface, verifica o processo e registra uma captura de tela e o buffer de crashes em .gradle/smoke-tests (fora do Git). Revisar os registros e a tela antes de declarar o teste aprovado. O teste de login e mensagens depende das credenciais próprias e de uma conta autorizada.

## Critérios
Build bem-sucedido, instalação bem-sucedida, activity aberta, processo ativo, interface sem crash visível e ausência de novas falhas relevantes no Logcat. Registrar resultados reais; não confundir script preparado com teste executado.

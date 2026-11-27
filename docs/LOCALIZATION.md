# MajoGram — Política de localização

Status: decisão de produto aprovada em 27/11/2026.

## Requisitos

- Preservar o suporte multilíngue do Telegram Android, incluindo os pacotes de idiomas remotos e locais.
- Selecionar Português (Brasil), locale interno `pt_br` (BCP 47: `pt-BR`), na primeira execução de uma instalação nova.
- Não sobrescrever uma escolha de idioma válida persistida pelo usuário, inclusive após atualização ou reinicialização.
- Manter o seletor de idiomas do Telegram e a compatibilidade com todos os idiomas existentes, RTL e pluralização.
- Para novas strings MajoGram, manter valores padrão em inglês e tradução em `values-pt-rBR`; demais traduções podem usar fallback até serem disponibilizadas.
- Não fixar globalmente a linguagem do Android nem remover recursos traduzidos.

## Implementação planejada

Ponto de integração: `TMessagesProj/src/main/java/org/telegram/messenger/LocaleController.java`.
A base 13.2.2 já registra `pt_br` e dispõe de `res/values-pt-rBR`.
Preservar a leitura da preferência global `language`. Quando não existir escolha persistida, selecionar o locale brasileiro e persistir por meio do mecanismo oficial de `applyLanguage`. Preservar o fallback original se o locale não estiver disponível. Validar também a seleção inicial no fluxo de login e eventuais sugestões automáticas de idioma.

A alteração de comportamento será implementada depois da compilação original de referência.

## Critérios de aceitação

| Cenário | Resultado esperado |
| --- | --- |
| Nova instalação com sistema em inglês | Interface inicial em português brasileiro |
| Nova instalação com sistema em português de Portugal | Interface inicial em português brasileiro |
| Usuário escolhe inglês, espanhol ou outro idioma | Preferência aplicada e persistida |
| Reinício e atualização após escolha manual | Idioma selecionado preservado |
| Idiomas RTL e pacotes remotos | Continuam funcionando |
| String nova sem tradução específica | Fallback consistente, sem erro de recursos |

## Base técnica

Upstream: Telegram Android 13.2.2 (7303), commit 21f7d109da6ab3506c9e9577f98c6a38771ab335.

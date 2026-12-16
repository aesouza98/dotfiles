# omniwm

Config do OmniWM (window manager do macOS). O OmniWM recarrega os arquivos ao salvar.

## Arquivos

- `settings.luau` - config principal (layouts, workspaces, atalhos, regras de app), compartilhada com a janela de Settings
- `init.luau` - atalhos e eventos com codigo (workspace para o outro monitor, janela para fora do stack, esconder o scratchpad ao trocar de workspace)
- `shell/shell.luau` - perfil do OmniShell (tema e widgets da barra)
- `shell/.luaurc` - config do linter Luau para o shell
- `shell/themes/flexoki.luau` - paleta Flexoki (claro e escuro) para a barra; ativa com `theme = "flexoki"` no `shell.luau`
- `shell/widgets/clock/` - copia editada do widget do relogio (largura reservada para formato 24h)
- `shell/widgets/omniwm/` - copia editada do widget do OmniWM (icone centralizado)
- `omniwm-config.d.luau` - tipos Luau para o editor (gerado pelo app, fora do git)
- `shell/omniwm.d.luau` - tipos Luau do OmniShell (gerado pelo app, fora do git)
- `shell/default/` - widgets e temas padrao (gerenciado pelo app, fora do git)

## Atalhos

### Workspaces

| Atalho | Acao |
|---|---|
| `Option+1..9` / `Option+0` | foca workspace 1..9 / 10 (`init.luau`) |
| `Option+Shift+1..9` / `Option+Shift+0` | move a janela para o workspace 1..9 / 10 |
| `Option+Tab` | volta ao workspace anterior (`init.luau`) |
| `Option+Shift+Tab` | move o workspace para o outro monitor (`init.luau`) |

### Janelas

| Atalho | Acao |
|---|---|
| `Option+H/J/K/L` | foco |
| `Option+Shift+H/J/K/L` | move a janela (H/L entra ou sai de um stack) |
| `Control+Option+Shift+Esquerda/Direita` | move a coluna |
| `Option+W` | fecha a janela |
| `Option+V` | alterna floating |
| `Option+Shift+V` | traz as janelas floating para frente |
| `Option+F` | maximiza a coluna, com gaps e borda |
| `Option+Shift+F` | fullscreen do OmniWM |
| `Option+R` | alterna a largura da coluna (1/3, 1/2, 2/3) |
| `Left Option+C` | centraliza a coluna em foco |
| `Option+Minus` / `Option+Equal` | diminui / aumenta a largura da coluna |
| `Option+Shift+Minus` / `Option+Shift+Equal` | diminui / aumenta a altura da janela |
| `Option+Shift+scroll` | rola o foco pelas colunas (`gestures.scrollModifierKey`) |

### Stacks (grupos do Hyprland)

| Atalho | Acao | Hyprland |
|---|---|---|
| `Option+G` | alterna a coluna entre stack e abas | `SUPER+G` togglegroup |
| `Control+Option+G` | tira a janela do stack, para a direita (`init.luau`) | `SUPER+ALT+G` moveoutofgroup |
| `Control+Option+Tab` | proxima janela do stack | `SUPER+TAB` changegroupactive |
| `Control+Option+1..5` | foca a janela N do stack | `SUPER+ALT+1..5` |

### Scratchpad, palette e apps

| Atalho | Acao |
|---|---|
| `Option+Shift+Grave` | envia a janela para o scratchpad 1, ou tira |
| `Left Option+Grave` | mostra / esconde o scratchpad 1 |
| `Option+Space` | command palette (busca unificada) |
| `Control+Shift+C` | historico do clipboard |
| `Control+Option+M` | menu anywhere |

## Notas

- IDs de workspace nos atalhos comecam em zero: `switchWorkspace.0` e o workspace 1.
- Um ID invalido ou duplicado em `hotkeys` rejeita o arquivo inteiro.
- `windowSwitcher.optionTab` fica `disabled` para liberar o `Option+Tab`.
- O Quake Terminal fica sem atalho: `Left Option+Grave` e do scratchpad.
- `gestures.fingerCount = 4` libera o toque de 3 dedos para o middle click do Vorssaint. `scrollEnabled` controla o trackpad e o scroll com modificador juntos.
- `gestures.mouseResizeModifier = "off"`: mover e redimensionar com Option+arrastar ficam com o Vorssaint.
- `niri.showSharedEdgePreviews = true` mostra a parte da janela na borda entre os dois monitores. Exige a permissao de Screen Recording.
- Todos os workspaces usam `layoutType = "default"`. `general.defaultLayoutType` define o layout.
- `general.ipcEnabled = true` habilita o `omniwmctl`.
- `niri.centerFocusedColumn = "never"`: a coluna em foco nao vai para o centro. `Left Option+C` centraliza.
- `focus.followsMouseOnlyFullyVisible = true`: o foco pelo mouse ignora janelas parcialmente visiveis.
- `general.systemHyperTrigger = "None"`: o Hyper (Caps Lock) fica com o Super key do Vorssaint.
- `Option+1..0` e `Option+Tab` ficam em `init.luau`: eles escondem o scratchpad aberto antes de trocar de workspace. Em `settings.luau` esses IDs ficam `Unassigned`. Troca pela barra ou pela palette nao esconde o scratchpad.
- `Option+N` no workspace atual volta ao anterior (feito em `init.luau`).
- `Option+Setas` fica livre para navegar por palavras no texto. `Right Option+C` digita a cedilha: o atalho de centralizar usa so o Option esquerdo.
- Gaps iguais ao Niri: `gaps.size = 5`, `gaps.outer` = 5 nos quatro lados, `niri.edgeGaps = false`, `gaps.fullscreenUsesOuterGaps = true`. Com `edgeGaps = true` a borda soma o gap externo e o interno.
- Widgets em `shell/widgets/` substituem os de `shell/default/` e nao recebem as atualizacoes do app.
- Depois de um restart, o OmniWM pode contar a barra de menus do macOS (30 px) no gap de cima. `omniwmctl command toggle-workspace-bar` duas vezes atualiza a medida.

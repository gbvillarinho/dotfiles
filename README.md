# dotfiles

Neovim, Ghostty e tmux, com o tema gruber-darker e a fonte Iosevka (os mesmos do [Tsoding](https://github.com/rexim/dotfiles)).

## Requisitos

- Neovim 0.12 ou mais novo (o `apt` de várias distros entrega uma versão antiga)
- git, tmux, ripgrep, fd, um compilador C e o `tree-sitter` CLI
- Go, para o `gopls`
- Fonte [Iosevka](https://github.com/be5invis/Iosevka/releases)
- Ghostty (opcional) e fish (opcional)
- No Linux: `wl-clipboard` (Wayland) ou `xclip` (X11), e `unzip` para o Mason

No macOS:

```sh
brew install neovim git tmux ripgrep fd tree-sitter-cli go fish
brew install --cask ghostty font-iosevka
```

No Linux, instale os mesmos itens pelo gerenciador de pacotes da sua distro.

## Instalação

```sh
git clone https://github.com/gbvillarinho/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
nvim
```

O `install.sh` troca `~/.config/nvim`, `ghostty` e `tmux` por links para este repositório, e guarda o que existia como `.bak-<data>`. Para o tmux ler `~/.config/tmux/tmux.conf`, use a versão 3.1 ou mais nova e não tenha um `~/.tmux.conf`.

Na primeira abertura o nvim baixa os plugins, parsers e servidores. Espere terminar e reabra.

## Atalhos

No nvim, `<leader>` é a barra de espaço.

| Atalho | Ação |
|---|---|
| `espaço ff` / `fg` / `fb` | arquivos / buscar texto / buffers |
| `espaço e` | árvore de arquivos |
| `gd` / `K` | definição / documentação |
| `espaço r` | substituir a palavra ou seleção no arquivo (pede confirmação) |
| `espaço gr` / `gt` / `gb` | `go run` / `go test` / `go build` |
| `cmd+d` / `cmd+shift+d` | dividir o terminal ao lado / embaixo |
| `ctrl+b` e seta | trocar de painel |

No Linux, `cmd` é a tecla Super. Se o seu ambiente gráfico já usa esses atalhos, use os do tmux: `ctrl+b %` e `ctrl+b "`.

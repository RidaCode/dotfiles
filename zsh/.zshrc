# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY
setopt AUTO_CD

# Completion
autoload -Uz compinit
compinit
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# Better command-line editing
bindkey -e

# Navigate between words with Ctrl + Left/Right
bindkey '^[[1;5D' backward-word
bindkey '^[[1;5C' forward-word

# Useful aliases
# alias ll='ls -lah'
# alias la='ls -A'
# alias l='ls -CF'
alias ll='eza -lah --group-directories-first --icons=auto'
alias la='eza -a --group-directories-first --icons=auto'
alias l='eza --group-directories-first --icons=auto'
alias gs='git status'
alias cat="bat --paging=never"

#Searching in dotfiles command-line
dotfiles() {
  local file

  file=$(
    fd \
      --type f \
      --hidden \
      --exclude .git \
      . "$HOME/dotfiles" |
    fzf \
      --prompt="DOTFILES > " \
      --border \
      --reverse
  )

  [[ -n "$file" ]] && nvim "$file"
}

# Search man pages interactively
mans() {
  local selection name section

  selection=$(
    apropos . 2>/dev/null |
      fzf \
        --prompt="MAN > " \
        --border \
        --reverse \
        --query="$*"
  ) || return

  name="${selection%% *}"
  section=$(printf '%s\n' "$selection" | sed -n 's/.*(\([^)]*\)) *-.*/\1/p')

  man "$section" "$name"
}

# fzf
[ -f /usr/share/fzf/shell/key-bindings.zsh ] && source /usr/share/fzf/shell/key-bindings.zsh
[ -f /usr/share/fzf/shell/completion.zsh ] && source /usr/share/fzf/shell/completion.zsh

# terminal commands flags fzf tab
[[ -f "$HOME/.local/share/zsh/plugins/fzf-tab/fzf-tab.plugin.zsh" ]] &&
  source "$HOME/.local/share/zsh/plugins/fzf-tab/fzf-tab.plugin.zsh"

zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':completion:*' menu no

# zoxide
eval "$(zoxide init zsh)"
eval "$(starship init zsh)"

[[ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
  source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh

autoload -Uz colors
colors

# obs scenes commands
brb() {
  local reason="${*:-be right back}"

  python3 -c '
import json, sys

reason = sys.argv[1]

with open("/home/rida/.config/obs/brb/reason.js", "w") as f:
    f.write("window.BRB_REASON = " + json.dumps(reason) + ";\n")
' "$reason"

  obsws-cli scene switch BRB >/dev/null
}

back() {
  obsws-cli scene switch MAIN >/dev/null
}

# Make CMake always generate clangd's database
export CMAKE_EXPORT_COMPILE_COMMANDS=ON

# Open man pages in Neovim
export MANPAGER='nvim +Man!'

# command to compile and run temporarly for LearnCpp.com excersices later we will use cmake
compile() {
  local src="$1"
  local out="${src%.cpp}"

  g++ \
    -std=c++23 \
    -ggdb \
    -pedantic-errors \
    -Wall \
    -Weffc++ \
    -Wextra \
    -Wconversion \
    -Wsign-conversion \
    -Werror \
    "$src" \
    -o "$out" &&
  "./$out"
}

# PROMPT='%F{cyan}%~%f
# %F{green}❯%f '
export PATH="$HOME/.local/bin:$HOME/.dotnet/tools:$PATH"

# Keep syntax highlighting last
[[ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] &&
  source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Allow comments in interactive commands.
setopt interactivecomments

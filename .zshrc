export EDITOR="code --wait"

############################################
########## PATH

export PATH="/opt/homebrew/opt/ruby@3.1/bin:$PATH"
export PATH="/usr/local/opt/ruby/bin:/usr/local/lib:$PATH"
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"
export PATH="$HOME/.rvm/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/go/bin:$PATH"

############################################
########## TOOLS

# NVM
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# envman
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"

############################################
########## COMPLETIONS

fpath=(~/.stripe $fpath)
autoload -Uz compinit && compinit -i
zmodload zsh/complist

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' list-prompt ''
zstyle ':completion:*' menu select
zstyle ':completion:*:directories' sort true
zstyle ':completion:*' history-completion yes

# vim-style navigation inside the completion menu
bindkey -M menuselect '^k' up-line-or-history
bindkey -M menuselect '^j' down-line-or-history
bindkey -M menuselect '^h' backward-char
bindkey -M menuselect '^l' forward-char

############################################
########## PLUGINS

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=240'
[ -f /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ] && \
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# Tab: accept autosuggestion if one is showing, else normal completion menu
function _smart_tab() {
if [[ -n "$POSTDISPLAY" ]]; then
zle autosuggest-accept
else
zle expand-or-complete
fi
}
zle -N _smart_tab
bindkey '^I' _smart_tab

############################################
########## ALIASES

alias lsd="lsd -a"
alias information="system_profiler SPSoftwareDataType SPHardwareDataType SPStorageDataType"
alias nvcon="nvim ~/.config/nvim/init.lua"
alias news="news-cli -t general-news,software,infosec -l 100"
alias gen-secret="openssl rand -base64 64"

function ask() {
local model="qwen2.5-coder:7b"
if [[ "$1" == "-m" ]]; then
model="qwen2.5-coder:14b"
shift
fi
if (( $# == 0 )); then
ollama run "$model"
else
ollama run "$model" "$*"
fi
}

function agentsinit() {
touch AGENTS.md && ln -s AGENTS.md CLAUDE.md && ls -l AGENTS.md CLAUDE.md
}

to64() {
pbpaste | base64 | tr -d '\n' | pbcopy
echo "Encoded to base64."
}

from64() {
pbpaste | base64 -d | pbcopy
echo "Decoded base64"
}

############################################
########## PROMPT

function parse_git_branch() {
git branch 2>/dev/null | sed -n -e 's/^\* \(.*\)/[\1]/p'
}

if [ "$COLORTERM" = "truecolor" ] || [ "$TERM_PROGRAM" = "iTerm.app" ]; then
COLOR_DEF=$'%f'
COLOR_USR=$'%F{#97CCF1}'
COLOR_DIR=$'%F{#FCB650}'
COLOR_GIT=$'%F{#E15A60}'
else
COLOR_DEF=$'%f'
COLOR_USR=$'%F{75}'
COLOR_DIR=$'%F{222}'
COLOR_GIT=$'%F{124}'
fi

setopt PROMPT_SUBST
export PROMPT='${COLOR_USR}%n%f ${COLOR_DIR}%2~%f ${COLOR_GIT}$(parse_git_branch)${COLOR_DEF}: '

############################################
# Homebrew libarchive is keg-only; vips.pc requires it (govips cgo build)
export PKG_CONFIG_PATH="/opt/homebrew/opt/libarchive/lib/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"

########## SYNTAX HIGHLIGHTING (must be last)

[ -f /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ] && \
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh


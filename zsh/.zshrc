USER=$(whoami)

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
    aliases
    git
    archlinux
    autojump
    fast-syntax-highlighting
    zsh-autosuggestions
    python
    docker
    docker-compose
    tmux
)

source $ZSH/oh-my-zsh.sh

[[ -s "$HOME/.autojump/etc/profile.d/autojump.sh" ]] && source "$HOME/.autojump/etc/profile.d/autojump.sh"
autoload -U compinit && compinit -u

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# pnpm
export PNPM_HOME="/home/$USER/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# bun completions
[ -s "/home/$USER/.bun/bin/bun" ] && . "/home/$USER/.bun/bin/bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# uv
if command -v uv >/dev/null 2>&1; then
  eval "$(uv generate-shell-completion zsh)"
  eval "$(uvx --generate-shell-completion zsh)"
fi


# lazy
alias lzd="lazydocker"
alias lzg="lazygit"

# pacman
alias update="sudo pacman -Syu --noconfirm && flatpak update -y"

# tmux
alias t="tmux"

# lsd
alias ls="lsd"

# bat
alias cat="bat"

# python
alias venv="source .venv/bin/activate"

# herdr
alias er="herdr"

ts() {
    tmux new-session -s $1
}

ta() {
    if [ "$#" -eq 0 ]; then
        tmux attach
    else
        tmux attach -t $1
    fi
}

tk() {
    tmux kill-session -t $1
}

tst() {
    tmux switch-client -t $1
}

export SUDO_EDITOR=nvim

# opencode
export PATH=/home/$USER/.local/bin:$PATH

export PATH=$PATH:$(go env GOPATH)/bin
export PATH="$HOME/.config/composer/vendor/bin:$PATH"

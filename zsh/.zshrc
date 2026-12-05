export PATH=/snap/bin:$PATH 
export EDITOR=/usr/bin/nvim
export PATH=$PATH:$HOME/Public/scripts
export PATH=$PATH:$HOME/.cargo/bin
export PATH=$PATH:$HOME/go/bin/sql-migrate
export JAVA_HOME=/opt/java/jdk-21.0.11+10
export PATH=$JAVA_HOME/bin:$PATH
export FFF_OPENER=xdg-open

# echo "git username: $(git config user.name)"
# echo "git email: $(git config user.email)"


if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

#cursor config
plugins=(git vi-mode)
VI_MODE_SET_CURSOR=false

# _fix_cursor() {
#    echo -ne '\e[3 q'
# }
#
# precmd_functions+=(_fix_cursor)

#ZSH config 
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
source $ZSH/oh-my-zsh.sh

#ALIAS
alias cls='clear'
alias python='python3' 
alias ctoggle='swaymsg output eDP-1 toggle'
alias cman='bat ~/Documents/commands.md'
alias cbash='bat ~/Documents/bash.md'
alias cos='bat ~/Documents/os.md'
alias cn='bat ~/Documents/networking.md'
alias cca='bat ~/Documents/architecture.md'
alias jctl='journalctl'
alias ddocs='nvim ~/Desktop/ddocs'
alias dc='docker compose'
alias rf='rainfrog'
alias twui='taskwarrior-tui'

#Git specific alias 
alias lg='lazygit'
alias gs='git status'

#Docker 
alias ld='lazydocker'


# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
export PATH=$PATH:$HOME/go/bin


export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet

. "$HOME/.local/bin/env"

# opencode
export PATH=$HOME/.opencode/bin:$PATH
export PATH="/usr/local/go/bin:$PATH"
#export DOCKER_HOST="unix://$XDG_RUNTIME_DIR/podman/podman.sock"
#

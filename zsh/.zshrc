export PATH=/snap/bin:$PATH 

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

#cursor config
plugins=(git vi-mode)
VI_MODE_SET_CURSOR=false

_fix_cursor() {
   echo -ne '\e[3 q'
}

precmd_functions+=(_fix_cursor)

#ZSH config 
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
source $ZSH/oh-my-zsh.sh

#ALIAS
alias cls='clear'
alias python='python3' 
alias cman='cat /path/to/file/linux-commands.md | less'

#Git specific alias 
alias lg='lazygit'

#Docker 
alias ld='lazydocker'
alias focker='docker'


# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
export PATH=$PATH:$HOME/go/bin


export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

. "$HOME/.local/bin/env"

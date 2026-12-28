eval "$(starship init zsh)"
fastfetch

case $OSTYPE in
  darwin*)
    source $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh
    source $HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
    ;;
  linux*)
    source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
    source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
    ;;
esac
bindkey '^f' forward-word
ZSH_HIGHLIGHT_STYLES[path]=none
ZSH_HIGHLIGHT_STYLES[path_prefix]=none

simple_ai(){
  ollama run gpt-oss:20b-cloud --hidethinking
}
alias "??"=simple_ai
export SSH_AUTH_SOCK=/Users/szymon/.ssh/proton-pass-ssh-agent.sock

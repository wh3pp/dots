# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.config/zsh/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

fpath=("$HOME/.config/zsh/completions/" $fpath)

autoload -Uz compinit promptinit
compinit
promptinit

# Autocompletion options

zstyle ':completion:*' menu select

bindkey '^I' menu-complete
bindkey '^[[Z' reverse-menu-complete

# On-demand rehash (https://wiki.archlinux.org/title/Zsh#On-demand_rehash)
zshcache_time="$(date +%s%N)"
autoload -Uz add-zsh-hook
rehash_precmd() {
  if [[ -a /var/cache/zsh/pacman ]]; then
    local paccache_time="$(date -r /var/cache/zsh/pacman +%s%N)"
    if (( zshcache_time < paccache_time )); then
      rehash
      zshcache_time="$paccache_time"
    fi
  fi
}
add-zsh-hook -Uz precmd rehash_precmd

# Exit shell on partial command line
exit_zsh() { exit }
zle -N exit_zsh
bindkey '^D' exit_zsh

eval "$(sheldon source)"

# Exports
export LS_COLORS="$(vivid generate zenburn)"

# Aliases

alias ls="eza --icons=always --group-directories-first"
alias la="eza -a --icons=always --group-directories-first"
alias ll="eza -la --icons=always --group-directories-first"
alias lt="eza -T --icons=always --group-directories-first"
alias title="wezterm cli set-tab-title"
alias grep="grep --colour=always"
alias mvr='rsync -a --remove-source-files --info=stats1,progress2 --human-readable'

# Custom Settings
[[ ! -f ~/.zcustom.zsh ]] || source ~/.zcustom.zsh

# To customize prompt, run `p10k configure` or edit ~/.config/zsh/.p10k.zsh.
[[ ! -f ~/.config/zsh/.p10k.zsh ]] || source ~/.config/zsh/.p10k.zsh

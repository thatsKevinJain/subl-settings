# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(git)

source $ZSH/oh-my-zsh.sh

########################
# User specific config #
########################
alias ls="lsd -lah"
alias gs="git status"
alias gpo="git pull origin"
alias gc="git commit"
alias gch="git checkout"
alias gcb="git checkout -b"
alias gd="git diff --name-only --relative --diff-filter=d -z | xargs -0 bat --diff"
alias gfp="git fetch -p"
alias k="kubectl"
alias kb="kubie"
alias o="caffeinate opencode"
alias ra="clickhouse-cli -h ready-analytics.ch.cfdata.org -d default"
alias whobuiltthis="git shortlog -sn --no-merges"
alias mostchanges="git log --format=format: --name-only --since="1 year ago" | sort | uniq -c | sort -nr | head -20"
alias mostbugs="git log -i -E --grep='fix|bug|broken' --name-only --format='' | sort | uniq -c | sort -nr | head -20"
alias mostreverts="git log --oneline --since="1 year ago" | grep -iE 'revert|hotfix|emergency|rollback'"

source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

. "$HOME/.atuin/bin/env"

# ATUIN -- fuzzy search bash history
eval "$(atuin init zsh --disable-up-arrow)"

# fomo script
# this script will rebase your current branch with the latest staging/main branch
function fomo() {
    if [ $# -eq 0 ]; then
        echo "Usage: fomo <branch-to-pull>"
        return 1
    fi

    argument="$1"
    path_to_hello_script="/Users/kevinvikas/fomo.sh"
    if [ ! -x "$path_to_hello_script" ]; then
        echo "fomo.sh script not found or not executable"
        return 1
    fi

    "$path_to_hello_script" "$argument"
}

# MR Review
export PATH="$HOME/.local/bin:$PATH"
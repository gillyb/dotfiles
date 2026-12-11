# Uncomment this (and the line at the end of this file) to profile
# zmodload zsh/zprof

autoload -Uz compinit
compinit


# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

PATH="/opt/homebrew/opt/openjdk/bin:$PATH"

# Sets color variable such as $fg, $bg, $color and $reset_color
autoload colors; colors;

# Expand variables and commands in PROMPT variables
setopt prompt_subst
# Automatically push previous cd into the stack
setopt autopushd

# Configure history file - and append to file after each command
HISTFILE=~/.zsh_history
HISTSIZE=4000
SAVEHIST=4000
export PROMPT_COMMAND="history -a; history -n"

# Share history across all active sessions
setopt share_history



#         #
# Aliases #
#         #

alias ..="cd .."
alias ...="cd ../.."

alias vim="nvim"
alias v="vim ."
alias lg="lazygit"

alias tn="tmux new -t" # Create a new tmux session easily

alias dotfiles="cd ~/dotfiles/"
alias dotsave="cd ~/dotfiles/ && git add . && git commit -m \"HYCYBH\" && git push && cd -"

alias edit_profile="nvim ~/.zshrc"
alias reload_profile="source ~/.zshrc"

alias vimrc="nvim ~/.config/nvim/init.lua"
alias zshrc="nvim ~/.zshrc"
alias gitconfig="nvim ~/.gitconfig"

alias ls="ls --color=always"
alias ll="ls -la --color=always"
alias la="ls -la --color=always"

alias du='ncdu --color dark -rr -x'
alias wtf='tldr'
alias diff-so-fancy="~/.dotfiles/diff-so-fancy"

alias sb='switch_branch'
alias st='switch_tmux_env'

alias nr='npm_run'
alias yr='yarn_run'
alias yb='yarn build'

alias tsnode='npx ts-node'
alias chrome='/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome'

alias py='python3'

# Format json that's in my clipboard
alias format_json='pbpaste | jq . | pbcopy'
alias format_json_sq='pbpaste | sed "s/'"'"'/\"/g" | jq . | pbcopy'

# Print my public IP and copy it to the clipboard
myip() {
  local ip
  ip=$(curl -s ifconfig.me) || { echo "Failed to fetch IP" >&2; return 1; }
  echo "$ip"
  printf '%s' "$ip" | pbcopy
}

# jc = "just commit" - for super fast commits
alias jc='git c -am "HYCYBH"'
alias empty_commit='git c -m "empty" --allow-empty && git push'

# eslint - fix staged git files
alias fix-staged='eslint $(git diff --name-only --cached) --fix'

# When i have no patience and I just want a super fast commit!
alias fp='git add . && git c -am "Fast commit baby" --no-verify && git push'
# For a quick 'wip' commit
alias wip='git add . && git c -m "wip" --no-verify && git push --no-verify'

# Close tmux or terminal split/tab
alias xx='exit'

# function for convenient branch names
cb() {
  local branch_name="$1"
  # git checkout -b gilly/${branch_name}
  git checkout -b ${branch_name}
}


# FZF settings

# use 'fd' output for 'fzf' command (fd: https://github.com/sharkdp/fd  fzf: https://github.com/junegunn/fzf)
export FZF_DEFAULT_COMMAND='fd --type f'
# Default options for 'fzf' command: show 20% of height, show border, show below cursor
export FZF_DEFAULT_OPTS='--height 20 --reverse --border --color dark,hl:33,hl+:37,fg+:235,bg+:136,fg+:254 --color info:254,prompt:37,spinner:108,pointer:235,marker:235'


# utility functions
mkdircd() {
  mkdir -p $1 && cd $1
}

dev() {
  DIR=`fd . ~/dev -d 1 | fzf` && cd $DIR
}

switch_tmux_env() {
  SELECTED_ENV=`tmux ls | awk -F ":" '{print $1}' | fzf` && tmux a -t $SELECTED_ENV
}

switch_branch() {
  SELECTED_BRANCH=`git branch | fzf | xargs` && git checkout $SELECTED_BRANCH
}

npm_run() {
  CHOSEN_SCRIPT=`cat package.json | jq '.scripts | keys | .[]' | grep -v '\[' | grep -v '\]' | fzf`
  npm run ${CHOSEN_SCRIPT:1:-1}
}

yarn_run() {
  CHOSEN_SCRIPT=`cat package.json | jq '.scripts | keys | .[]' | grep -v '\[' | grep -v '\]' | fzf`
  yarn ${CHOSEN_SCRIPT:1:-1}
}

gp() {
  git add . && git commit -m "$1" && git push
}

install_language_servers() {
  sudo npm i -g typescript typescript-language-server
  sudo npm i -g bash-language-server
  sudo npm i -g @angular/language-server
  sudo npm i -g vscode-langservers-extracted
  sudo npm i -g pyright
  sudo npm i -g vim-language-server
  sudo npm i -g yaml-language-server
}
update_language_servers() {
  sudo npm update -g typescript typescript-language-server
  sudo npm update -g bash-language-server
  sudo npm update -g @angular/language-server
  sudo npm update -g vscode-langservers-extracted
  sudo npm update -g pyright
  sudo npm update -g vim-language-server
  sudo npm update -g yaml-language-server
}
alias ilangservers='install_language_servers'
alias ulangservers='update_language_servers'

spinner() {
  while
  do
    for i in "-" "\\" "|" "/"
    do
      echo -n " $i \r\r"
      sleep .1
    done
  done
}


# load fzf configuration file
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Import local configurations if they exist (mostly for work-related stuff)
[ -f ~/.local.config.sh ] && source ~/.local.config.sh

export PATH=~/.npm-global/bin:$PATH:/usr/local/bin/
export PATH=~/.npm-global/bin:$PATH:~/.local/bin/
# export PATH=$PATH:~/Library/Python/3.8/bin
# export PATH="/usr/local/opt/python@3.8/bin:$PATH"

export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/platform-tools

export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8

# The next line updates PATH for the Google Cloud SDK.
# if [ -f '/Users/gbarr/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/gbarr/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
# if [ -f '/Users/gbarr/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/gbarr/google-cloud-sdk/completion.zsh.inc'; fi


# Load Angular CLI autocompletion.
# source <(ng completion script)

# # pnpm
export PNPM_HOME="/Users/gilly/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end


# Fix completions for uv run.
_uv_run_mod() {
  if [[ "$words[2]" == "run" && "$words[CURRENT]" != -* ]]; then
    _arguments '*:filename:_files'
  else
    _uv "$@"
  fi
}
compdef _uv_run_mod uv

# Lint format for uv python repos
alias uvlint="uv run -m ruff format"
alias uvclean="uv cache clean && rm -rf .venv && uv sync --all-packages"



# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/gilly/dev/tempo-detections/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/gilly/dev/tempo-detections/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/gilly/dev/tempo-detections/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/gilly/dev/tempo-detections/google-cloud-sdk/completion.zsh.inc'; fi


# Configure powerlevel10k zsh theme
source ~/powerlevel10k/powerlevel10k.zsh-theme

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion


# >>> grok installer >>>
export PATH="$HOME/.grok/bin:$PATH"
fpath=(~/.grok/completions/zsh $fpath)
autoload -Uz compinit && compinit -C
# <<< grok installer <<<


alias claude-personal='CLAUDE_CONFIG_DIR=~/.claude-personal claude'


# This needs to be at the end of the file to measure the time it takes to load
# zprof

# Unity CLI
if [ -f "/Users/gilly/.unity/env" ]; then . "/Users/gilly/.unity/env"; fi

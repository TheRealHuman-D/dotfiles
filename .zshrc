
# If you come from bash you might have to change your $PATH. export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will load a random theme each time Oh My Zsh is loaded, in which case, to know 
# which specific one was loaded, run: echo $RANDOM_THEME See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random Setting this variable when ZSH_THEME=random will cause zsh to load a theme from 
# this variable instead of looking in $ZSH/themes/ If set to an empty array, this variable will have no effect. 
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion. CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion. Case-sensitive completion must be off. _ and - will be 
# interchangeable. HYPHEN_INSENSITIVE="true"


# Uncomment the following line to change how often to auto-update (in days). zstyle ':omz:update' frequency 13
zstyle ':omz:update' frequency 1
# Uncomment the following line if pasting URLs and other text is messed up. DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls. DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title. DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction. ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion. You can also set it to another string to have that shown 
# instead of the default red dots. e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f" Caution: this setting can cause issues with 
# multiline prompts in zsh < 5.7.1 (see #5765)
#COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files under VCS as dirty. This makes repository status check for 
# large repositories much, much faster. DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time stamp shown in the history command output. You can set one 
# of the optional three formats: "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd" or set a custom format using the strftime function format 
# specifications, see 'man strftime' for details.
HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom? ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load? Standard plugins can be found in $ZSH/plugins/ Custom plugins may be added to $ZSH_CUSTOM/plugins/ 
# Example format: plugins=(rails git textmate ruby lighthouse) Add wisely, as too many plugins slow down shell startup.
plugins=(
    git
    zsh-autosuggestions
    zsh-syntax-highlighting
    zsh-completions
    docker
    mvn
    npm
    man
    sudo
)
source $ZSH/oh-my-zsh.sh

# User configuration
set -o vi 
# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else export EDITOR='nvim'
# fi

# Compilation flags export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs, plugins, and themes. Aliases can be placed here, though Oh My Zsh 
# users are encouraged to define aliases within a top-level file in the $ZSH_CUSTOM folder, with .zsh extension. Examples: - 
# $ZSH_CUSTOM/aliases.zsh - $ZSH_CUSTOM/macos.zsh For a full list of active aliases, run `alias`.
#
# Example aliases alias zshconfig="mate ~/.zshrc" alias ohmyzsh="mate ~/.oh-my-zsh"
export MSSQL_TOOLS="/opt/mssql-tools18/bin"
export SCENE_BUILDER="/opt/scenebuilder/bin"
export TMUX_CONF="$HOME/.config/tmux/tmux.conf" 
export NVIM_CONF="$HOME/.config/nvim" 
export STARSHIP_CONF="$HOME/.config/starship.toml"
export KITTY_CONF="$HOME/.config/kitty/kitty.conf"
export GHOSTTY_CONF="$HOME/.config/ghostty/config.ghostty"
export GOPATH="$HOME/go"
export GOBIN="$GOPATH/bin"
export PNPM_HOME="$HOME/.local/share/pnpm"
export TERMINAL="ghostty"
export CONSOLE_LOG_PATTERN="%green(%d{HH:mm:ss.SSS}) %blue(%-5level) %red([%thread]) %yellow(%logger{15})-%cyan(%msg%n)"
export BROWSER=brave
export PATH="$PATH:$MSSQL_TOOLS" 
export PATH="$PATH:$SCENE_BUILDER"
export PATH="$PATH:$GOBIN"
export PATH="$PATH:$HOME/.cargo/bin"
export PATH="$PATH:$HOME/.local/bin"
export PATH="$PATH:$HOME/.grok/bin:"

#SDK Man
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# Nvim
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# New tmux session when bash start up 
if command -v tmux &> /dev/null && [ -z "$TMUX" ]; then
  tmux attach -t Dev || tmux new -s Dev
fi

# if [[ -n $GHOSTTY_RESOURCES_DIR ]]; then
#   source "$GHOSTTY_RESOURCES_DIR"/shell-integration/zsh/ghostty-integration
# fi

# Alias
alias c="clear"
alias e="exit"
alias a="attach"
alias tmuxcf="nvim $TMUX_CONF"
alias ghosttycf="nvim $GHOSTTY_CONF"
alias kittycf="nvim $KITTY_CONF"
alias zshcf="nvim ~/.zshrc"
alias niricf="nvim ~/.config/niri/config.kdl"
alias nvimcf="cd ~/.config/nvim && nvim $NVIM_CONF"
alias bashcf="nvim ~/.bashrc"
alias ls="eza --icons --group-directories-first"
alias ll="eza -la --icons --group-directories-first"
alias la="eza -lha --icons --group-directories-first"
alias tree="eza --tree --icons always"
alias cat="bat"
alias prime-run="__NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia"
alias snvim="sudo -E nvim"
alias cc="gcc"
alias cdb="gcc -g -O0"
alias jc="java"
alias gc="git commit"
alias gcl="git clone"
alias gco="git checkout"
alias grm="git remote add origin"
alias gp="git push"
alias gA="git add ."
alias ga="git add"
alias gl="git log"
alias glg="git log --graph"
alias gs="git status"
alias gi="git init"

# Eval
eval "$(zoxide init zsh)"

#eval "$(starship init zsh)"
source <(fzf --zsh)

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"

# pnpm
export PNPM_HOME='/home/TheContributorVN/.local/share/pnpm'
case ":$PATH:" in
  ":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end


# Unity CLI
case ":${PATH}:" in *:"$HOME/.local/bin":*) ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac

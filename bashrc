# If not running interactively, don't do anything (leave this at the top of this file)
[[ $- != *i* ]] && return

# Load ble.sh early so it can provide autosuggestions and richer completion UI.
source -- ~/.local/share/blesh/out/ble.sh --attach=none

# Keep ble.sh closer to plain Bash/Readline to reduce completion noise.
bleopt complete_menu_complete=
bleopt complete_menu_filter=
bleopt complete_auto_complete=
bleopt complete_auto_history=
bleopt highlight_filename=
bleopt highlight_variable=

# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
source ~/.local/share/omarchy/default/bash/rc

# Add your own exports, aliases, and functions here.
#
# Make an alias for invoking commands you use constantly
# Aliases
alias back='cd ..'
alias p3='python'
alias arduino-ide='arduino-ide --ozone-platform=x11'
alias sps='sudo pacman -S'
alias sourcev='source venv/bin/activate'
alias nnvim='cd ~/notes/ && NVIM_APPNAME=nvim_notes nvim'
alias configvim='cd ~/.config/nvim/lua/'
alias calc="mathypad"
alias bashrc="source .bashrc"
alias nv="nvim"
alias nvrc="cd ~ && nvim .bashrc && cd .."
alias home="cd ~"

#homebrew stuff
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv bash)"
set -o vi
set editing-mode vi
set show-mode-in-prompt on
bind -m vi-insert '"jk":vi-movement-mode'

# Enable Vi mode globally for all Readline programs

[[ ! ${BLE_VERSION-} ]] || ble-attach

# Rust cargo binaries
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$PATH:~/bin"

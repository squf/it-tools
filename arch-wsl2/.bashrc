#
# ~/.bashrc
#

# ============================================================
# ble.sh (must be near the top)
# ============================================================
[[ $- == *i* ]] && source ~/.local/share/blesh/ble.sh --attach=none

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# ============================================================
# History
# ============================================================
export HISTSIZE=50000
export HISTFILESIZE=100000
export HISTCONTROL=ignoreboth:erasedups   # ignore dups + commands starting with space
export HISTTIMEFORMAT="%F %T "           # timestamps
shopt -s histappend                      # append instead of overwrite
shopt -s cmdhist                         # multi-line commands as one entry

# Write history immediately (so multiple terminals share it)
PROMPT_COMMAND="history -a; history -n; ${PROMPT_COMMAND}"

# ============================================================
# Aliases
# ============================================================
alias ..='cd ..'
alias ...='cd ../..'
alias grep='grep --color=auto'
alias df='df -h'
alias free='free -h'
alias c='clear'

# eza (modern ls)
alias ls='eza --group-directories-first --icons=auto'
alias ll='eza -l --git --group-directories-first --icons=auto'
alias la='eza -la --group-directories-first --icons=auto'
alias tree='eza --tree --icons=auto'

# bat (modern cat)
alias cat='bat --paging=never'
alias batp='bat'   # with paging when you want it

# ============================================================
# Environment / Tools
# ============================================================

# nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
export NO_BROWSER=true

# pyenv
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"
eval "$(pyenv virtualenv-init -)"

# grok
export PATH="$HOME/.grok/bin:$PATH"
[[ -r "$HOME/.grok/completions/bash/grok.bash" ]] && source "$HOME/.grok/completions/bash/grok.bash"

# ============================================================
# Custom functions
# ============================================================

# yt-dlp helper – download YouTube videos (best 1080p mp4) to ~/downloads
yt() {
  if [ -z "$1" ]; then
    echo "Usage: yt <url>"
    return 1
  fi

  yt-dlp -f "bestvideo[height<=1080][ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best" \
    --merge-output-format mp4 \
    -P ~/downloads \
    -o "%(title)s.%(ext)s" \
    "$1"
}

# Extract audio to wav
extaudio() {
  ffmpeg -i "$1" -vn -acodec pcm_s16le -ar 44100 "${1%.*}.wav"
}

# ============================================================
# WSL-specific
# ============================================================

# Start in /mnt/c when launching into home
if [[ -n "$WSL_DISTRO_NAME" && "$PWD" == "$HOME" && -d /mnt/d ]]; then
  cd /mnt/c
fi

# ============================================================
# Final initializations (keep near the end)
# ============================================================

# ble.sh attach
[[ ${BLE_VERSION-} ]] && ble-attach

# zoxide
eval "$(zoxide init bash)"

# starship
eval "$(starship init bash)"

# fastfetch on shell start
fastfetch

alias grep='grep --color=auto'
alias ls='ls -A -l --color=auto --group-directories-first'

alias install='sudo pacman -Syu'
alias remove='sudo pacman -Rsn'
alias update='sudo pacman -Syu'

alias bun='bun --bun'
alias bunx='bunx --bun'
alias snvim='sudo nvim --clean'

alias gemma4='llama-server --threads 6 --ctx-size 16384 --flash-attn on --load-mode mlock --model ~/documents/gemma4-31b-it-qat-unsloth.gguf --temp 1.0 --top-k 64 --top-p 0.95 --parallel 1 --ctx-checkpoints 0 --cache-ram 0 --no-cache-idle-slots --no-mmproj --cors-origins localhost --spec-draft-model ~/documents/gemma4-31b-it-mtp-q4_0-qat-unsloth.gguf --spec-type draft-mtp --spec-draft-n-max 2'

alias qmlformat='/usr/lib/qt6/bin/qmlformat -n -S --objects-spacing --functions-spacing'

alias steamvrdisablepreload='sed -ri "s|(\"preload\".*)true|\1false|g" ~/.steam/steam/steamapps/common/SteamVR/drivers/lighthouse/resources/webhelperoverlays.json ~/.steam/steam/steamapps/common/SteamVR/resources/webhelperoverlays.json'

restart() { pkill "$1"; "$@" & disown; }

PS1='\[\e[1;35m\][\u@\h \W]\$\[\e[m\] '

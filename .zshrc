# 0. Locale UTF-8 (arriba del todo)
# --------------------------------------------------------------------
# Fuerza UTF-8 en todo. Sin esto, macOS Terminal reenvia por ssh un LC_CTYPE
# roto -> el server cae a locale C y git/less/vim muestran <XX> o mojibake en
# acentos y caracteres multibyte. Ambos hosts (mac + homelab/vps) tienen
# en_US.UTF-8. LESSCHARSET arregla el pager de git.
export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"
export LESSCHARSET="utf-8"

# 1. Rutas del Sistema (Siempre arriba del todo)
# --------------------------------------------------------------------
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
export NVM_DIR="$HOME/.nvm"

# GPG: en qué terminal pedir la contraseña de la clave. Sin esto, al firmar un commit
# por ssh falla con "Inappropriate ioctl for device".
export GPG_TTY=$(tty)

# 2. Cargar NVM de forma perezosa (Evita que la terminal se quede colgada)
# --------------------------------------------------------------------
if [ -s "/opt/homebrew/opt/nvm/nvm.sh" ]; then
  alias node='unalias node npm nvm; source /opt/homebrew/opt/nvm/nvm.sh; node'
  alias npm='unalias node npm nvm; source /opt/homebrew/opt/nvm/nvm.sh; npm'
  alias nvm='unalias node npm nvm; source /opt/homebrew/opt/nvm/nvm.sh; nvm'
fi

# 3. Aliases
# --------------------------------------------------------------------
alias ..='cd ..'
alias ll='ls -lathr'
alias la='ls -A'
alias l='ls -CF'
alias gitv='git log --graph --format="%C(auto)%h%d %s %C(black)%C(bold)%cr"'
alias home='cd ~'
alias root='cd /'
alias myip="curl https://icanhazip.com"
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

# 4. Historial
# --------------------------------------------------------------------
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt APPEND_HISTORY          # Anexar en vez de sobrescribir
setopt INC_APPEND_HISTORY      # Escribir cada comando al instante
setopt SHARE_HISTORY           # Compartir historial entre sesiones
setopt HIST_IGNORE_DUPS        # No guardar duplicados consecutivos
setopt HIST_IGNORE_ALL_DUPS    # Borrar duplicados antiguos
setopt HIST_REDUCE_BLANKS      # Quitar espacios sobrantes
setopt HIST_IGNORE_SPACE       # No guardar comandos con espacio inicial

bindkey "\e[A" history-beginning-search-backward
bindkey "\e[B" history-beginning-search-forward

# 5. Plugins de Zsh optimizados (Sin atascos)
# --------------------------------------------------------------------
# Cargamos las funciones del sistema base de Zsh primero
fpath=(/opt/homebrew/share/zsh/site-functions $fpath)

# Cargamos compinit saltándonos la comprobación pesada de seguridad
autoload -U compinit && compinit -C -u

# Cargar los plugins directamente si existen
if [ -f "/opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]; then
  source "/opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi

if [ -f "/opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
  source "/opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

# 6. Inicializar el Prompt (Starship)
# --------------------------------------------------------------------
eval "$(starship init zsh)"

# 7. Completado de NVM
# --------------------------------------------------------------------
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
export PATH="$HOME/.local/bin:$PATH"

#
# ~/.bashrc
#

# PATH exports (available to both interactive and non-interactive shells)
export PATH="/home/sweet/.local/bin:$PATH"
export PATH="/home/sweet/.opencode/bin:$PATH"
export PATH="$PATH:/home/sweet/.lmstudio/bin"
export PATH="$HOME/bin:$PATH"

# fnm (Node version manager)
FNM_PATH="/home/sweet/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
  export PATH="$FNM_PATH:$PATH"
  eval "$(fnm env --shell bash)"
fi

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias lmstudio='/home/sweet/LMStudio.AppImage &'
PS1='[\u@\h \W]\$ '

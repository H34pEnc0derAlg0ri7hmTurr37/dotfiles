#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='\[\e[37m\][\A] \[\e[35m\]\u\[\e[0m\]@\[\e[36m\]\h \[\e[34m\]\w \[\e[35m\]\$\[\e[0m\] '

fastfetch
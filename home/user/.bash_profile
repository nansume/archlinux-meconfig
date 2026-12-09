#
# ~/.bash_profile
#

[[ -f ~/.bashrc ]] && . ~/.bashrc

if [ -z "${DISPLAY}" ] && [ "$(tty)" = '/dev/tty6' ]; then
  startx
fi

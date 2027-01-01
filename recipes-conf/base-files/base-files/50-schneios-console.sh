# Keep non-interactive shells and plain terminals free of escape sequences.
case $- in
    *i*) ;;
    *) return ;;
esac
[ -t 1 ] && [ -z "${NO_COLOR:-}" ] || return
case ${TERM:-} in
    ''|dumb) return ;;
esac

if [ -n "${BASH_VERSION:-}" ]; then
    PS1='\[\e[1;36m\]\u@\h\[\e[0m\]:\[\e[1;32m\]\w\[\e[0m\]\$ '
fi

if ls --color=auto -d / >/dev/null 2>&1; then
    alias ls='ls --color=auto'
fi
if grep --color=auto --version >/dev/null 2>&1; then
    alias grep='grep --color=auto'
fi

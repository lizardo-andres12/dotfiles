# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

# Run the git prompt script that comes with git version <= 1.7.12
git_br_script=$(find / -name 'git-prompt.sh' -type f -print -quit 2>/dev/null)
if [ -n "$git_br_script" ]; then
    source $git_br_script
else
    echo '[WARN] Script `git-prompt.sh` not found, git branch will not be displayed on prompt. Install or upgrade git version <= 1.7.12'
fi
unset git_br_script

PS1='\[\e[1;32m\]\u\[\e[0m\]@\[\e[94m\]fedora-wsl \[\e[33m\]\W\[\e[0m\]\[\e[31m\]$(__git_ps1 " (%s)")\[\e[0m\] $ '

# PATH vars
export PATH=$PATH:/usr/local/go/bin

# ~/.zshrc

{
  # oh-my-zsh
  {
    setopt AUTOCD             # type the name of a directory to switch
    setopt AUTO_CD            # auto directory switch
    setopt AUTO_NAME_DIRS     # use named dirs when possible
    setopt CDABLEVARS         # cd valid directory switch
    setopt MULTIOS            # pipe to multiple outputs
    setopt NO_BEEP            # no beep
    setopt NO_CASE_GLOB       # case insensitive globbing
    setopt NUMERIC_GLOB_SORT  # numeric sort the globs
    setopt RCQUOTES           # elegant nested quotations
    setopt globdots           # match dots *.*
    setopt ignoreeof          # need this (explicit 'exit' or 'logout')

    export DISABLE_AUTO_UPDATE=true
    export DISABLE_MAGIC_FUNCTIONS=true
    export DISABLE_UPDATE_PROMPT=true

    export _ZSH_OH_MY_ZSH="${HOME}/.zsh.d/oh-my-zsh"
    export _ZSH_PLUGINS="${HOME}/.zsh.d/plugins"
    export ZSH="${_ZSH_OH_MY_ZSH}"
    export ZSH_THEME=gentoo

    export PATH="${HOME}/.local/bin:${PATH}"
    export PATH="/opt/homebrew/opt/coreutils/libexec/gnubin:${PATH}"
    export MANPATH="/opt/homebrew/opt/coreutils/libexec/gnuman:${MANPATH}"

    . "${_ZSH_OH_MY_ZSH}/oh-my-zsh.sh"
    . "${_ZSH_PLUGINS}/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh"
    . "${_ZSH_PLUGINS}/zsh-completions/zsh-completions.plugin.zsh"
    . "${_ZSH_PLUGINS}/zsh-syntax-highlighting/zsh-syntax-highlighting.plugin.zsh"
  }

  [ -f "/etc/zsh_command_not_found" ] && {
    . "/etc/zsh_command_not_found"
  }

  # Docker completions
  {
    fpath=(/Users/herbert/.docker/completions $fpath)
    autoload -Uz compinit
    compinit
  }

  [ -f "${HOME}/.bash_functions" ] && {
    . "${HOME}/.bash_functions"
  }

  [ -f "${HOME}/.bash_aliases" ] && {
    . "${HOME}/.bash_aliases"
  }

  {
    export GREP_COLORS="mt=97;45"
    export LANG="C.UTF-8"
    export LANGUAGE="C.UTF-8"
    export LC_ALL="C.UTF-8"
    export LC_CTYPE="C.UTF-8"
    export LESS_TERMCAP_mb=$(printf '\e[01;31m')
    export LESS_TERMCAP_md=$(printf '\e[01;35m')
    export LESS_TERMCAP_me=$(printf '\e[0m')
    export LESS_TERMCAP_se=$(printf '\e[0m')
    export LESS_TERMCAP_so=$(printf '\e[01;33m')
    export LESS_TERMCAP_ue=$(printf '\e[0m')
    export LESS_TERMCAP_us=$(printf '\e[04;36m')
    export LS_COLORS="${LS_COLORS}:di=1;91:"
    export TERM="xterm-256color"

    # Claude CLI
    export CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY=1
    export CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1
    export DISABLE_ERROR_REPORTING=1
    export DISABLE_FEEDBACK_COMMAND=1
    export DISABLE_TELEMETRY=1

    # Git
    export EDITOR=nano
    export GIT_LFS_SKIP_SMUDGE=1
    export GIT_TERMINAL_PROMPT=1

    # GPG
    export GPG_AGENT_INFO=
    export GPG_TTY=$(tty)

    # Go
    [ -d "${HOME}/.google/go" ] && {
      export GOROOT="${HOME}/.google/go"
      export GOPATH="${GOROOT}/pkg"
      export GOBIN="${GOROOT}/bin"
      export PATH="${PATH}:${GOROOT}:${GOPATH}:${GOBIN}"
    }

    # Python
    [ -d "${HOME}/.lib/pyradox3" ] && {
      . "${HOME}/.lib/pyradox3/bin/activate"
    }

    # Autocomplete
    fpath=(~/.lib/internal/cli/zsh/completions $fpath)
    autoload -Uz compinit
    compinit

    # Wine
    export WINEPREFIX="/tmp/wine"
  }

  # tmux
  # if command -v tmux >/dev/null 2>&1; then
  #   if [ -z "$TMUX" ]; then
  #     tmux attach -t main || tmux new -s main
  #   fi
  # fi

  # /cache
  [[ -d /cache && -z "$(ls -A /cache)" ]] && (
    cd /cache
    mkdir -p \
          .trash \
          firefox-crash \
          firefox-pings \
          google-chrome \
          protonvpn \
          simple-scan \
          thumbnails
    chmod 700 /cache/*
  )

  # Clean up Google Drive symlink
  test -L ~/Google\ Drive && {
    unlink ~/Google\ Drive
  }
}

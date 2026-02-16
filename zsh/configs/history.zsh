HISTFILE=~/.zhistory
HISTSIZE=50000
SAVEHIST=50000

setopt hist_ignore_all_dups  # remove older duplicate entries from history
setopt hist_reduce_blanks    # remove superfluous blanks from history items
setopt inc_append_history    # save history entries as soon as they are entered
setopt share_history         # share history between different instances of the shell
setopt hist_expire_dups_first # expire duplicate entries first when trimming
setopt hist_verify           # don't execute immediately upon history expansion
setopt hist_ignore_space     # don't record entries starting with a space
setopt extended_history      # record timestamp with history entries

export ERL_AFLAGS="-kernel shell_history enabled"

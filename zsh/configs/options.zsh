# awesome cd movements from zshkit
setopt autocd autopushd pushdminus pushdsilent pushdtohome cdablevars
DIRSTACKSIZE=10

# Enable extended globbing
setopt extendedglob

# Allow [ or ] wherever you want
unsetopt nomatch

# Allow comments in interactive shells
setopt interactive_comments

# Show long format for jobs
setopt long_list_jobs

# Report background job status immediately
setopt notify

# Don't beep
setopt no_beep

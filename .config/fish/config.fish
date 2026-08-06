if status is-interactive
    # Commands to run in interactive sessions can go here
end

set brewcmd (path filter /opt/homebrew/bin/brew /usr/local/bin/brew)[1]
and $brewcmd shellenv | source

source ($brewcmd --prefix asdf)/libexec/asdf.fish

fish_add_path ~/.local/bin

# launch
export LAUNCH_HOME="$HOME/.launch"
export PATH="$LAUNCH_HOME/bin:$PATH"
# launch completions
[ -s "$LAUNCH_HOME/complete/launch.fish" ] && source "$LAUNCH_HOME/complete/launch.fish"

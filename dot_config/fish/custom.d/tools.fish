# Colored man pages and --help through bat.
set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"
set -gx MANROFFOPT -c

# Searchable shell history (Ctrl-R).
if status is-interactive; and type -q atuin
    atuin init fish --disable-up-arrow | source
end

abbr -a -- gdf 'git diff'
abbr -a -- gst 'git status -sb'
abbr -a -- glg 'git log --oneline --graph --decorate -20'
abbr -a -- du dust
abbr -a -- df duf
abbr -a -- top btop

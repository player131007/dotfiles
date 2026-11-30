complete-command man shell-script-candidates %{
    find -L $(manpath | tr ':' ' ') -type f -printf '%f\n' |
        sort -u |
        sed 's/^\(.*\)\.\(.*\)\..*$/\1(\2)/'
}

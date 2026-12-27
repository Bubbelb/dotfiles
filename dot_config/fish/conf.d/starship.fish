if test \( -x /usr/bin/starship \) -a status-is-login
    source (/usr/bin/starship init fish --print-full-init | psub)
end

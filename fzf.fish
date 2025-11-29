set -l color00 '#232529'
set -l color01 '#b18786'
set -l color02 '#98b398'
set -l color03 '#bab292'
set -l color04 '#9e9eb8'
set -l color05 '#bea7b7'
set -l color06 '#95a8b0'
set -l color07 '#d6d8dc'
set -l color08 '#787c87'
set -l color09 '#bb9391'
set -l color0A '#b39898'
set -l color0B '#bcb48f'
set -l color0C '#d2d2df'
set -l color0D '#e5dbe2'
set -l color0E '#98acb3'
set -l color0F '#dcd6d6'

set -l FZF_NON_COLOR_OPTS

for arg in (echo $FZF_DEFAULT_OPTS | tr " " "\n")
    if not string match -q -- "--color*" $arg
        set -a FZF_NON_COLOR_OPTS $arg
    end
end

set -Ux FZF_DEFAULT_OPTS "$FZF_NON_COLOR_OPTS"" --color=bg+:$color00,bg:$color00,spinner:$color0E,hl:$color0D"" --color=fg:$color07,header:$color0D,info:$color0A,pointer:$color0E"" --color=marker:$color0E,fg+:$color06,prompt:$color0A,hl+:$color0D"

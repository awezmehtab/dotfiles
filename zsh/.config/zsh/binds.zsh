clear_screen() {
    [[ -n $NVIM ]] && printf '\e]7777;clear\e\\'
    zle clear-screen
    printf '\e]133;A\e\\'
}
zle -N clear_screen
bindkey '^@' clear_screen

toggle_prompt() {
    if [ "$PROMPT" = "$PROMPT1" ]; then
        PROMPT="$PROMPT2";
    elif [ "$PROMPT" = "$PROMPT2" ]; then
        PROMPT="$PROMPT3";
    else
        PROMPT="$PROMPT1";
    fi
    zle reset-prompt
}
zle -N toggle_prompt
bindkey '^P' toggle_prompt
bindkey -s '^o' 'lf\n'

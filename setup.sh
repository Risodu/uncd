UNCD_PATH="/home/risodu/projects/active/uncd"

if [[ $- == *i* && -z ${UNCD_INITIALIZED:-} ]]; then
    export UNCD_INITIALIZED=1
    export UNCD_HISTORY_FILE="$(mktemp)"
    export UNCD_HISTORY_BUFFER="$(mktemp)"
    touch "$UNCD_HISTORY_FILE"
    touch "$UNCD_HISTORY_BUFFER"


    cleanup_uncd_tmp() {
        rm "$UNCD_HISTORY_FILE"
        rm "$UNCD_HISTORY_BUFFER"
    }

    trap cleanup_uncd_tmp EXIT

    alias cd=". \"$UNCD_PATH/memcd.sh\""
    alias uncd=". \"$UNCD_PATH/uncd.sh\""
fi


#!bin/bash

check_3_parameter() {
    local parameter_3="$1"

       if [[ ! "$parameter_3" =~ ^[0-9]+(\.[0-9]+)?Mb$ ]]; then
        return 1
    fi

    local num_part="${parameter_3%Mb}"

      if awk "BEGIN {exit !($num_part >= 0 && $num_part <= 100)}"; then
        num_3_parameter="$num_part"
        return 0
    else
        return 1
    fi
}
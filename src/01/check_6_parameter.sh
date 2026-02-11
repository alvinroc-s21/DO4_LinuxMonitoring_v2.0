#!bin/bash

check_6_parameter()
{
    local parameter_6="$1"
    if ! [[ "$parameter_6" =~ ^[0-9]+(\.[0-9]*)?(kb)$ ]]; then
        return 1
    fi
    local num_part="${parameter_6%kb}"
  
    if (( $(awk 'BEGIN{print ('"$num_part"' < 0 || '"$num_part"' > 100)}') )); then
    return 1
    fi
    num_6_parameter="${parameter_6%kb}"
    return 0
}

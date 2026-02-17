#!/bin/bash

source check.sh
source delete_mode_1.sh
source delete_mode_2.sh
source delete_mode_3.sh

main() {
   check "$@" || exit 1
   
    case "$1" in
        1) delete_mode_1 ;;
        2) delete_mode_2 ;;
        3) delete_mode_3 ;;
    esac
}

main "$@"

#!/bin/bash

source validate_parameters.sh
source create.sh

SECONDS=0
start_time=$(date +%T)


trap 'end_time=$(date +%T); duration=$SECONDS; { echo "Script started: $start_time"; echo "Script finished: $end_time"; echo "Total duration: $duration seconds"; } | tee -a log.log' EXIT

validate "$@" || exit 1
create "$1" "$2" "$3" || exit 1

exit 0
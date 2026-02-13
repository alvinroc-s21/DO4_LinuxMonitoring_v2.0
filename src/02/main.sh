#!/bin/bash

source validate_parameters.sh
source create.sh

SECONDS=0
start_time="$(date +%T)"

echo "Script started: $start_time" | tee -a log.log

trap 'end_time=$(date +%T); echo "Script finished: $end_time" | tee -a log.log; echo "Total duration: $SECONDS seconds" | tee -a log.log' EXIT

validate "$@" || exit 1

create "$1" "$2" "$3" || exit 1


exit 0


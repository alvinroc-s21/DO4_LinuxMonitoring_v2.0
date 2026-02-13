#!/bin/bash

source validate_parameters.sh
source create.sh

SECONDS=0
time="$(date | awk '{print $5}')"

validate "$@" || exit 1

create "$1" "$2" "$3" || exit 1


echo "Script started: $time" >> "log.log"
echo "Script started: $time"
time="$(date | awk '{print $5}')"
echo "Script finished: $time" >> "log.log"
echo "Script finished: $time"
echo "Total duration: $SECONDS seconds" >> "log.log"
echo "Total duration: $SECONDS seconds"

exit 0
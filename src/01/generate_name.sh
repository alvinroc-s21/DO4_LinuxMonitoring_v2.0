#!/bin/bash

  
generate_name() {

local letters="$1"
local number="$2"
local min_length=4
local date_format
local name=""
local last_char
local length

name+="$letters"
length="${#name}"
last_char="${letters: -1}"
date_format="$(date +%d%m%y)"

while (( length < min_length )); do
name+="$last_char"
length="${#name}"
done

for (( i=0; i < number; i++ )); do
name+="$last_char"
done

name+='_'
name+="$date_format"
echo "$name"
}







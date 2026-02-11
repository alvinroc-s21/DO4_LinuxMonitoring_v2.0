#!/bin/bash

create_with_size_in_kb()
{
local name="$1"
local size="$2"
dd if=/dev/zero of="$name" bs=1K count="$size"
}

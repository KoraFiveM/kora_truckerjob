#!/usr/bin/env sh
set -eu

resource_root=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)
luac -p "$resource_root/config.lua" "$resource_root/server/server.lua" "$resource_root/client/client.lua" "$resource_root/fxmanifest.lua"
lua "$resource_root/.workspace/test/server.lua" "$resource_root"
lua "$resource_root/.workspace/test/client.lua" "$resource_root"
(cd "$resource_root" && lua .workspace/test/no_raw_print.lua)

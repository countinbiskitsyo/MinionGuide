local SCRIPT=...
package.cpath="/home/claude/?.so;"..package.cpath
package.path="../runtime/lua/?.lua;../runtime/lua/?/init.lua;"..package.path
dofile("HeadlessWrapper.lua")
dofile(SCRIPT)

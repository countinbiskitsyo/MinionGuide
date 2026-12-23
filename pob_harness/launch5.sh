cd /home/claude/pob2/src
C="PROFILE='ES' dofile('/home/claude/work/gear.lua') MAXPASS=5 MAXPATH=8 WMIN=1.5 MK=5000 EXCLUDE={['Gigantic Following']=true}"
/home/claude/lj -e "$C START='' LOG='/home/claude/work/s5_g'..os.time()..'.log' IDS='/home/claude/work/ids_g.txt' CKPT='/home/claude/work/ck_ES.txt'" /home/claude/work/run.lua /home/claude/work/treeswap4.lua >> /home/claude/work/s5_g.out 2>&1 &
if [ -f /home/claude/work/ck_ESa.txt ]; then S=''; else S='/home/claude/work/orderA2.log'; fi
/home/claude/lj -e "$C START='$S' LOG='/home/claude/work/s5_a'..os.time()..'.log' IDS='/home/claude/work/ids_a.txt' CKPT='/home/claude/work/ck_ESa.txt'" /home/claude/work/run.lua /home/claude/work/treeswap4.lua >> /home/claude/work/s5_a.out 2>&1 &
wait

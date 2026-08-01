#!/usr/bin/env rc

creds=$HOME/Projects/writeups/keys/otw/bandit.txt
pw=`{tail -n 1 $creds}
num=`{readcons 'Num'}

host='bandit.labs.overthewire.org'
userhost=bandit^$num^'@'^$host
port=2220

echo $pw | wl-copy
ssh $userhost -p $port

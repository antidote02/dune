echo "& 'c:\program files\rime\weasel-0.18.0\weaseldeployer' /sync"
& 'c:\program files\rime\weasel-0.18.0\weaseldeployer' /sync
pause
echo @'
& 'c:\program files\git\bin\bash' -c "sed -Ei '/c=-/d;s/([cdt])=[0-9.]+/\1=1/g;s/^#@\/tick\t[0-9]+/#@\/tick\t1/' rime_frost.userdb.txt"
'@
& 'c:\program files\git\bin\bash' -c "sed -Ei '/c=-/d;s/([cdt])=[0-9.]+/\1=1/g;s/^#@\/tick\t[0-9]+/#@\/tick\t1/' rime_frost.userdb.txt"
pause
echo 'winmergeu rime_frost.userdb.winmerge'
winmergeu rime_frost.userdb.winmerge
pause
echo "& 'c:\program files\rime\weasel-0.18.0\weaseldeployer' /deploy"
& 'c:\program files\rime\weasel-0.18.0\weaseldeployer' /deploy
pause
echo 'gci sync\*|? lastwritetime -lt(date).adddays(-7)|ri'
gci sync\*|? lastwritetime -lt(date).adddays(-7)|ri
echo 'cp rime_frost.userdb.txt sync\rime_frost.userdb.txt'
cp rime_frost.userdb.txt sync\rime_frost.userdb.txt
echo 'cp rime_frost.userdb.txt sync\rime_frost.userdb.txt.$(date -f yyyyMMddHHmmss)'
cp rime_frost.userdb.txt sync\rime_frost.userdb.txt.$(date -f yyyyMMddHHmmss)
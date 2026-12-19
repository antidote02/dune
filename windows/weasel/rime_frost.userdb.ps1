$rimesync=gl
$rime='c:\users\a1729\appdata\roaming\rime'
$weasel='c:\program files\rime\weasel-0.18.0'
cd $rime
try{rm -r -fo build,rime_frost.userdb -ea stop}catch{&"c:\program files\rime\weasel-0.18.0\weaselserver.exe" /q}
cd -
& 'c:\program files\git\bin\bash' -c "sed -Ei '/c=-/d;s/([cdt])=[0-9.]+/\1=1/g;s/^#@\/tick\t[0-9]+/#@\/tick\t1/' rime_frost.userdb.txt"
cp rime_frost.userdb.txt sync/rime_frost.userdb.txt.$(get-date -f yyyyMMddHHmmss)
pause
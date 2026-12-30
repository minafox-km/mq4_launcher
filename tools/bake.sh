# bake.sh <classes dir> <out smali dir>
J=$(mktemp -d); (cd $1 && jar cf $J/a.jar .) 2>/dev/null
dalvik-exchange --dex --min-sdk-version=19 --output=$J/a.dex $J/a.jar 2>&1 | grep -v Picked | head
baksmali d -a 19 -o $2 $J/a.dex 2>&1 | grep -v Picked | head

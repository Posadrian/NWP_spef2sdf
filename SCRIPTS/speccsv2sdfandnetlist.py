#!/usr/intel/bin/bash
a=""
args=("$@") 
# get number of elements 
ELEMENTS=${#args[@]} 
 
# echo each element in array  
# for loop 
for (( i=0;i<$ELEMENTS;i++)); do 
    a="$a ${args[${i}]}" 
        done
echo "parameters get passed into script: $a"

SOURCE=${BASH_SOURCE[0]}
while [ -L "$SOURCE" ]; do # resolve $SOURCE until the file is no longer a symlink
  DIR=$( cd -P "$( dirname "$SOURCE" )" >/dev/null 2>&1 && pwd )
  SOURCE=$(readlink "$SOURCE")
  [[ $SOURCE != /* ]] && SOURCE=$DIR/$SOURCE # if $SOURCE was a relative symlink, we need to resolve it relative to the path where the symlink file was located
done
DIR=$( cd -P "$( dirname "$SOURCE" )" >/dev/null 2>&1 && pwd )
echo "dir of script is $DIR"
#/usr/intel/bin/python3.7.4 $DIR/speccsv2sdfandnetlist.cpython-37.pyc $a
/usr/intel/bin/python3.6.3a $DIR/speccsv2sdfandnetlist.cpython-36.pyc $a

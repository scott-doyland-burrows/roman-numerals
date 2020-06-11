function set_vars {
  numeralsfile=numerals.out
  linenumber=1
}

function check_error {
  test $? -gt 0 && exit 10
}

function read_numerals {
  echo "Enter numerals";read numeralslist
}

function write_numerals {
>$numeralsfile
echo "$numeralslist" | fold -w1 |
while read numeral 
do
  case $numeral in
    I) echo 1 >> $numeralsfile ;; V) echo 5 >> $numeralsfile ;;
    X) echo 10 >> $numeralsfile ;; L) echo 50 >> $numeralsfile ;;
    C) echo 100 >> $numeralsfile ;; D) echo 500 >> $numeralsfile ;;
    M) echo 1000 >> $numeralsfile ;; *) echo "Not a Roman Numeral";return 10;exit ;;
  esac
done
}

function add_numerals {
totallines=`cat $numeralsfile | wc -l`
cat $numeralsfile | 
while read line
do
  one=`sed -n "$((linenumber))p" < $numeralsfile`
  two=`sed -n "$((linenumber + 1))p" < $numeralsfile`
  if [[ $one -lt $two ]]
  then
    total=$((total - one + two))
    linenumber=$(($linenumber +2))
  else
    total=$((total + one))
    linenumber=$(($linenumber + 1))
  fi
  if [[ $linenumber -gt $totallines ]]
  then
    echo "Decimal $total";exit
  fi
done
}

set_vars
read_numerals
write_numerals
check_error
add_numerals


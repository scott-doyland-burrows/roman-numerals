function read_numerals {
  echo "Enter numerals";read -r numeralslistread
  numeralslist=`echo $numeralslistread | sed 's/\\\/ /g' | tr [a-z] [A-Z]`
}

function write_numerals {
while read numeral 
do
  case $numeral in
    I) numeralsarray+=("1") ;; V) numeralsarray+=("5") ;; X) numeralsarray+=("10") ;;
    L) numeralsarray+=("50") ;; C) numeralsarray+=("100") ;; D) numeralsarray+=("500") ;;
    M) numeralsarray+=("1000") ;; *) rc=10 ;;
  esac
[[ $rc -gt 0 ]] && { echo "Not a Roman Numeral" ; exit 10 ; }
done <<<$(echo "$numeralslist" | fold -w 1)
}

function add_numerals {
while true 
do
  [[ ${numeralsarray[$i]} -lt ${numeralsarray[$i+1]} ]] && { total=$(($total - ${numeralsarray[$i]} + ${numeralsarray[$i+1]})) ; i=$((i+2)) ; } || \
  { total=$(($total + ${numeralsarray[$i]})) ; i=$((i+1)) ; } && [[ $i -eq ${#numeralsarray[@]} ]] && { echo "Decimal $total" ; exit ; }
done
}

read_numerals
write_numerals
add_numerals

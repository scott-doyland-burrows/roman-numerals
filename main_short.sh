function check_error {
  test $? -gt 0 && exit 10
}

function read_numerals {
  echo ; echo "Enter numerals";read -r numeralslistread
  numeralslist=`echo $numeralslistread | sed 's/\\\/ /g' | tr [a-z] [A-Z]`
}

function write_numerals {
unset numeralsarray
while read numeral 
do
  case $numeral in
    I) numeralsarray+=("1") ;; V) numeralsarray+=("5") ;; X) numeralsarray+=("10") ;;
    L) numeralsarray+=("50") ;; C) numeralsarray+=("100") ;; D) numeralsarray+=("500") ;;
    M) numeralsarray+=("1000") ;; *) echo "Not a Roman numeral" ; return 10 ;;
  esac
done <<<$(echo "$numeralslist" | fold -w 1)
}

function add_numerals {
i=0;total=0
while true 
do
  [[ ${numeralsarray[$i]} -lt ${numeralsarray[$i+1]} ]] && { total=$(($total - ${numeralsarray[$i]} + ${numeralsarray[$i+1]})) ; i=$((i+2)) ; } || \
  { total=$(($total + ${numeralsarray[$i]})) ; i=$((i+1)) ; } && [[ $i -eq ${#numeralsarray[@]} ]] && return 
done
}

function display_decimal {
  echo "Decimal $total"
}

#start of tests
function test_numerals {
  cat test_numeral_list | 
  while read numeral decimal
  do
    numeralslist=$numeral
    write_numerals
    add_numerals
    echo "Expected $decimal - Received $total"
    [[ $total -eq $decimal ]] && echo "Test passed" || { echo "Test failed" ; return 10 ; }
  done
}

test_numerals
check_error
#end of tests

read_numerals
write_numerals
check_error
add_numerals
display_decimal

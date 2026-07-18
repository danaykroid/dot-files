#/bin/bash 
#/usr/bin/env bash 
set -euo pipefail 

echo "Hello freecs"

#status codes 
0 - stdin 
1 - stdout
2 - stderr

read -r name #user input
sleep 30 #sleep for some seconds
name="Don freecs"
name=$(nproc) #actual value
name=$(#nproc:-"0") #length of the value with default value

(cd ..; pwd) #running commnad in sub-shell

diff <(cd ..; ls) <(cd ../../; ls) #process substitution

sum=$((3 + 4)) #arithmetic expansion

#User input 
video_input="$1"
audio_input="$2"
output_input="$3"

#Conditionals
if [[ some_condition ]]; then 
	echo "ans"
elif [[ some_other_condition ]]; then 
	echo "another answer"
else
	echo "no answer"
fi 

[["$name" -eq "freecs"]] #equal to
[["$name" -ne "freecs"]] #not equal to 
[["$name" -gt "freecs"]] #greater than
[["$name" -lt "freecs"]] #less than 
[["$name" -ge "freecs"]] #greater than equal to
[["$name" -le "freecs"]] #less than equal to
[["$name" == "freecs"]] #equal s string comparison 
[["$name" != "freecs"]] #not equal string comparison 
[[ -z "$name" ]] #is null
[[-n "$name"]] #is not null
[[ -f "$name"]] #not equal string comparison 
[[ -d "$name"]] #not equal string comparison 
[[ -e "$name"]] #not equal string comparison 
-a (&&) logical AND -o (||) logical OR 

## Arrays 
my_arr=(1 2 4 5 6 7)
echo "${my_arr[0]}" specific index
echo "${my_arr[@]}" all elements
echo "${#my_arr[@]}" lenght of array

# for loops 
for item in "${my_arr[@]}"; do 
	echo "test"
done

for ((i=0; i<10; i++)); do 
 echo "$i" 	
done


for item in {1..10}; do 
	echo "test"
done

counter=0
while [[ $counter -lt 5 ]]; do 
	#do somethign 
done

#function 
function test() {
	local name=$1 #parameter
	local surname=$2 #parameter
	echo "$name"
	echo "$surname"
}

test "don" "freecs" #function call

tempfile=$(mktemp) #automatically cleaned up file
trap "rm -f $tempfile" EXIT

tempdir=$(mktemp -d)  #automatically cleaned up dir
trap "rm -rf $tempdir" EXIT

$PATH # set this when you want to make a shell script as a command

export PATH=$PATH:/your/path

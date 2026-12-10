#/bin/bash
count_files() {
find . -maxdepth 1 -type f |wc -1
}
actuel=$(count_files)
echo "welcome to the guessing game!"
echo "how many files are in the current directory?"
guess=0
while ["$guess" -ne "$actuel"]
do
echo "entre your guess"
read guess
if![["$guess" =~^[0-9]+$]];then
echo  "please entre a valid number"
guess=0
elif["$guess " -lt "$actual"]; then 
echo "your guess is too high. try again!"
elif["$guess" -gt "$actual"];then
echo "your guess is too high. try again!"
fi
done
echo "congratulations!you guessed correctly"
echo"the number of files is $actual."

